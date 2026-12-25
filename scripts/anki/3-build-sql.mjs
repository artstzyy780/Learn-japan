// Tahap 3: Gabungkan kosakata + terjemahan Indonesia -> file SQL untuk Supabase.
// Membuat units, lessons, dan study_items (dengan distractor otomatis) per level N5–N2.
// Output: data/sql/import-N5.sql, import-N4.sql, import-N3.sql, import-N2-*.sql
//
// Pemakaian: node scripts/anki/3-build-sql.mjs
// Lalu jalankan file SQL di Supabase Dashboard > SQL Editor (urut N5 -> N2).
// Aman diulang: semua id deterministik dan memakai ON CONFLICT (id) DO UPDATE.
import fs from 'node:fs';
import path from 'node:path';
import { DATA, LEVELS, readJson, stableUuid } from './lib.mjs';

// ---- Konfigurasi (sesuaikan bila constraint tabel berbeda) ----
const WORDS_PER_LESSON = 12;
const LESSONS_PER_UNIT = 10;
const ITEMS_PER_SQL_FILE = 1500;
const LESSON_TYPE = 'vocab';
const ITEM_TYPE = 'vocab';
const QUIZ_TYPE = 'multiple_choice';
const QUIZ_PROMPT = 'Apa arti kata ini?';
const XP_PER_LESSON = 20;
const MINUTES_PER_LESSON = 6;
const THEME = { N5: '#10B981', N4: '#0EA5E9', N3: '#8B5CF6', N2: '#F43F5E' };
const STAGE_NAME = { N5: 'Tahap 1 - JLPT N5', N4: 'Tahap 2 - JLPT N4', N3: 'Tahap 3 - JLPT N3', N2: 'Tahap 4 - JLPT N2' };

// ---- Data ----
const vocab = readJson(path.join(DATA, 'vocab-clean.json'));
const tr = {};
const outDir = path.join(DATA, 'translate', 'output');
for (const f of fs.readdirSync(outDir).filter((f) => f.endsWith('.json'))) Object.assign(tr, readJson(path.join(outDir, f)));

const missing = vocab.filter((v) => !tr[v.note_id]?.m);
if (missing.length) {
  console.warn(`PERINGATAN: ${missing.length} kata belum diterjemahkan dan akan DILEWATI. Contoh:`,
    missing.slice(0, 5).map((v) => v.term).join(', '));
}

// ---- Jenis kata -> Bahasa Indonesia ----
const POS_MAP = [
  [/^自他動(\d)/, (m) => `verba (in)transitif gol. ${m[1]}`],
  [/^自動(\d)/, (m) => `verba intransitif gol. ${m[1]}`],
  [/^他動(\d)/, (m) => `verba transitif gol. ${m[1]}`],
  [/^動(\d)/, (m) => `verba gol. ${m[1]}`],
  [/^補動/, () => 'verba bantu'],
  [/^補形/, () => 'adjektiva bantu'],
  [/^イ形/, () => 'adjektiva-i'],
  [/^ナ形/, () => 'adjektiva-na'],
  [/^形動トタル/, () => 'adjektiva-taru'],
  [/^名/, () => 'nomina'],
  [/^副助/, () => 'partikel adverbial'],
  [/^格助/, () => 'partikel kasus'],
  [/^接助/, () => 'partikel konjungtif'],
  [/^終助/, () => 'partikel akhir'],
  [/^副/, () => 'adverbia'],
  [/^代/, () => 'pronomina'],
  [/^連体/, () => 'prenomina'],
  [/^連語/, () => 'frasa'],
  [/^成句/, () => 'ungkapan'],
  [/^接頭/, () => 'prefiks'],
  [/^接尾/, () => 'sufiks'],
  [/^接/, () => 'konjungsi'],
  [/^感/, () => 'interjeksi'],
  [/^造/, () => 'unsur pembentuk kata'],
];
const posId = (pos) => pos.split('・').map((p) => {
  for (const [re, fn] of POS_MAP) { const m = p.match(re); if (m) return fn(m); }
  return p;
}).join(', ');
const posGroup = (pos) => (/動/.test(pos) ? 'verb' : /形/.test(pos) ? 'adj' : /^名|代/.test(pos) ? 'noun' : /副/.test(pos) ? 'adv' : 'other');

// ---- Distractor: arti lain dari level & kelompok jenis kata yang sama, posisi berdekatan ----
function seeded(seed) {
  let h = 2166136261;
  for (const c of seed) h = Math.imul(h ^ c.charCodeAt(0), 16777619);
  return () => { h = Math.imul(h ^ (h >>> 15), 2246822507); h = Math.imul(h ^ (h >>> 13), 3266489909); return ((h ^= h >>> 16) >>> 0) / 4294967296; };
}
function pickDistractors(item, pool) {
  const rnd = seeded(item.note_id);
  const idx = pool.indexOf(item);
  const sameGroup = pool.filter((p) => p !== item && posGroup(p.pos) === posGroup(item.pos));
  const near = sameGroup.filter((p) => Math.abs(pool.indexOf(p) - idx) <= 150);
  const cands = near.length >= 10 ? near : sameGroup.length >= 3 ? sameGroup : pool.filter((p) => p !== item);
  const bad = new Set([item.meaning, ...item.meaning.split('; ')]);
  const chosen = [];
  for (let guard = 0; chosen.length < 3 && guard < 500; guard++) {
    const c = cands[Math.floor(rnd() * cands.length)];
    if (!c || bad.has(c.meaning) || c.meaning.split('; ').some((x) => bad.has(x))) continue;
    chosen.push(c.meaning);
    bad.add(c.meaning);
  }
  return chosen;
}

// ---- SQL helpers ----
const q = (v) => (v === null || v === undefined || v === '' ? 'null' : `'${String(v).replace(/'/g, "''")}'`);
const arr = (a) => `${q(JSON.stringify(a))}::jsonb`;

fs.mkdirSync(path.join(DATA, 'sql'), { recursive: true });
for (const f of fs.readdirSync(path.join(DATA, 'sql'))) fs.rmSync(path.join(DATA, 'sql', f));

const summary = {};
for (const level of LEVELS) {
  const pool = vocab.filter((v) => v.level === level && tr[v.note_id]?.m)
    .map((v) => ({ ...v, meaning: tr[v.note_id].m.trim(), example_translation: (tr[v.note_id].ex || '').trim() }));

  const units = [], lessons = [], items = [];
  pool.forEach((v, i) => {
    const lessonNo = Math.floor(i / WORDS_PER_LESSON) + 1;
    const unitNo = Math.floor((lessonNo - 1) / LESSONS_PER_UNIT) + 1;
    const unitId = stableUuid(`${level}-unit-${unitNo}`);
    const lessonId = stableUuid(`${level}-lesson-${lessonNo}`);
    if (!units.find((u) => u.id === unitId)) {
      const firstWord = i + 1;
      const lastWord = Math.min(pool.length, firstWord + WORDS_PER_LESSON * LESSONS_PER_UNIT - 1);
      units.push({ id: unitId, order: unitNo, title: `Kosakata ${level} — Unit ${unitNo}`,
        subtitle: STAGE_NAME[level], description: `Kata ke-${firstWord} sampai ${lastWord} dari ${pool.length} kosakata ${level}.` });
    }
    if (!lessons.find((l) => l.id === lessonId)) {
      const words = pool.slice((lessonNo - 1) * WORDS_PER_LESSON, lessonNo * WORDS_PER_LESSON);
      lessons.push({ id: lessonId, unit_id: unitId, order: ((lessonNo - 1) % LESSONS_PER_UNIT) + 1,
        title: `Pelajaran ${lessonNo}: ${words.slice(0, 3).map((w) => w.term).join('・')}…` });
    }
    const notes = [posId(v.pos), v.pitch && `aksen ${v.pitch}`, v.origin && `dari: ${v.origin}`, v.note].filter(Boolean).join(' · ');
    items.push({
      id: stableUuid(`item-${v.note_id}`), lesson_id: lessonId, order: (i % WORDS_PER_LESSON) + 1,
      term: v.term, reading: v.reading, meaning: v.meaning, grammar_notes: notes,
      example_sentence: v.example_jp, example_reading: v.example_furigana, example_translation: v.example_translation,
      distractors: pickDistractors(v, pool),
    });
  });

  const header = `-- Impor kosakata ${level} (sumber: egg_rolls JLPT10k v3.5 + JMdict, arti Indonesia)\n-- Dibuat otomatis oleh scripts/anki/3-build-sql.mjs — jangan diedit manual.\n`;
  const unitSql = `insert into units (id, stage_code, order_index, title, subtitle, description, theme_color, is_published) values\n` +
    units.map((u) => `(${q(u.id)}, ${q(level)}, ${u.order}, ${q(u.title)}, ${q(u.subtitle)}, ${q(u.description)}, ${q(THEME[level])}, true)`).join(',\n') +
    `\non conflict (id) do update set order_index = excluded.order_index, title = excluded.title, subtitle = excluded.subtitle, description = excluded.description, theme_color = excluded.theme_color;\n\n`;
  const lessonSql = `insert into lessons (id, unit_id, order_index, title, lesson_type, xp_reward, estimated_minutes) values\n` +
    lessons.map((l) => `(${q(l.id)}, ${q(l.unit_id)}, ${l.order}, ${q(l.title)}, ${q(LESSON_TYPE)}, ${XP_PER_LESSON}, ${MINUTES_PER_LESSON})`).join(',\n') +
    `\non conflict (id) do update set unit_id = excluded.unit_id, order_index = excluded.order_index, title = excluded.title;\n\n`;
  const itemSql = (chunk) => `insert into study_items (id, lesson_id, jlpt_level, item_type, term, reading, meaning, grammar_notes, example_sentence, example_reading, example_translation, quiz_type, quiz_prompt, correct_answer, distractors, order_index) values\n` +
    chunk.map((it) => `(${q(it.id)}, ${q(it.lesson_id)}, ${q(level)}, ${q(ITEM_TYPE)}, ${q(it.term)}, ${q(it.reading)}, ${q(it.meaning)}, ${q(it.grammar_notes)}, ${q(it.example_sentence)}, ${q(it.example_reading)}, ${q(it.example_translation)}, ${q(QUIZ_TYPE)}, ${q(QUIZ_PROMPT)}, ${q(it.meaning)}, ${arr(it.distractors)}, ${it.order})`).join(',\n') +
    `\non conflict (id) do update set lesson_id = excluded.lesson_id, term = excluded.term, reading = excluded.reading, meaning = excluded.meaning, grammar_notes = excluded.grammar_notes, example_sentence = excluded.example_sentence, example_reading = excluded.example_reading, example_translation = excluded.example_translation, correct_answer = excluded.correct_answer, distractors = excluded.distractors, order_index = excluded.order_index;\n\n`;

  const parts = [];
  for (let i = 0; i < items.length; i += ITEMS_PER_SQL_FILE) parts.push(items.slice(i, i + ITEMS_PER_SQL_FILE));
  parts.forEach((chunk, pi) => {
    const name = parts.length > 1 ? `import-${level}-${pi + 1}.sql` : `import-${level}.sql`;
    const body = header + 'begin;\n\n' + (pi === 0 ? unitSql + lessonSql : '') + itemSql(chunk) + 'commit;\n';
    fs.writeFileSync(path.join(DATA, 'sql', name), body);
  });
  summary[level] = { words: items.length, units: units.length, lessons: lessons.length, files: parts.length };
}
console.log(summary);
