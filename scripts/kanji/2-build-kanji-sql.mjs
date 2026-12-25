// Tahap 2 Kanji: Gabungkan data/kanji-clean.json + terjemahan Indonesia -> file SQL Supabase.
// Output: data/sql/import-kanji-N5.sql .. import-kanji-N2.sql
//
// Pemakaian: node scripts/kanji/2-build-kanji-sql.mjs
import fs from 'node:fs';
import path from 'node:path';
import { DATA, LEVELS, readJson, stableUuid } from '../anki/lib.mjs';

const KANJI_PER_LESSON = 10;
const LESSONS_PER_UNIT = 8;
const LESSON_TYPE = 'kanji';
const ITEM_TYPE = 'kanji';
const QUIZ_TYPE = 'multiple_choice';
const QUIZ_PROMPT = 'Apa arti Kanji ini?';
const XP_PER_LESSON = 25;
const MINUTES_PER_LESSON = 7;

// Mulai tepat setelah unit Kosakata di tiap level
const START_UNIT_ORDER = { N5: 8, N4: 8, N3: 17, N2: 28 };
const THEME = { N5: '#059669', N4: '#0284C7', N3: '#7C3AED', N2: '#E11D48' };
const STAGE_NAME = {
  N5: 'Tahap 1 - Kanji JLPT N5',
  N4: 'Tahap 2 - Kanji JLPT N4',
  N3: 'Tahap 3 - Kanji JLPT N3',
  N2: 'Tahap 4 - Kanji JLPT N2',
};

const kanjis = readJson(path.join(DATA, 'kanji-clean.json'));
const tr = {};
const trDir = path.join(DATA, 'kanji-translate', 'output');
for (const f of fs.readdirSync(trDir).filter((f) => f.endsWith('.json'))) {
  Object.assign(tr, readJson(path.join(trDir, f)));
}

const missing = kanjis.filter((k) => !tr[k.kanji]?.trim());
if (missing.length) {
  console.warn(`PERINGATAN: ${missing.length} kanji belum diterjemahkan:`, missing.slice(0, 10).map((k) => k.kanji).join(', '));
}

function seeded(seed) {
  let h = 2166136261;
  for (const c of seed) h = Math.imul(h ^ c.charCodeAt(0), 16777619);
  return () => {
    h = Math.imul(h ^ (h >>> 15), 2246822507);
    h = Math.imul(h ^ (h >>> 13), 3266489909);
    return ((h ^= h >>> 16) >>> 0) / 4294967296;
  };
}

function pickDistractors(item, pool) {
  const rnd = seeded('kanji:' + item.kanji);
  const bad = new Set([item.meaning, ...item.meaning.split('; ')]);
  const chosen = [];
  for (let guard = 0; chosen.length < 3 && guard < 500; guard++) {
    const c = pool[Math.floor(rnd() * pool.length)];
    if (!c || c === item || bad.has(c.meaning) || c.meaning.split('; ').some((x) => bad.has(x))) continue;
    chosen.push(c.meaning);
    bad.add(c.meaning);
  }
  return chosen;
}

const q = (v) => (v === null || v === undefined || v === '' ? 'null' : `'${String(v).replace(/'/g, "''")}'`);
const arr = (a) => `${q(JSON.stringify(a))}::jsonb`;

fs.mkdirSync(path.join(DATA, 'sql'), { recursive: true });
const summary = {};

for (const level of LEVELS) {
  const pool = kanjis
    .filter((k) => k.level === level && tr[k.kanji]?.trim())
    .map((k) => ({ ...k, meaning: tr[k.kanji].trim() }));

  const units = [];
  const lessons = [];
  const items = [];
  const baseOrder = START_UNIT_ORDER[level];

  pool.forEach((k, i) => {
    const lessonNo = Math.floor(i / KANJI_PER_LESSON) + 1;
    const unitIdx = Math.floor((lessonNo - 1) / LESSONS_PER_UNIT); // 0-based
    const unitNo = unitIdx + 1;
    const unitOrder = baseOrder + unitIdx;
    const unitId = stableUuid(`${level}-kanji-unit-${unitNo}`);
    const lessonId = stableUuid(`${level}-kanji-lesson-${lessonNo}`);

    if (!units.find((u) => u.id === unitId)) {
      const firstK = i + 1;
      const lastK = Math.min(pool.length, firstK + KANJI_PER_LESSON * LESSONS_PER_UNIT - 1);
      units.push({
        id: unitId,
        order: unitOrder,
        title: `Kanji ${level} — Unit ${unitNo}`,
        subtitle: STAGE_NAME[level],
        description: `Kanji ke-${firstK} sampai ${lastK} dari ${pool.length} huruf Kanji ${level}.`,
      });
    }

    if (!lessons.find((l) => l.id === lessonId)) {
      const slice = pool.slice((lessonNo - 1) * KANJI_PER_LESSON, lessonNo * KANJI_PER_LESSON);
      lessons.push({
        id: lessonId,
        unit_id: unitId,
        order: ((lessonNo - 1) % LESSONS_PER_UNIT) + 1,
        title: `Kanji ${lessonNo}: ${slice.slice(0, 5).map((x) => x.kanji).join(' ')}`,
      });
    }

    const onStr = k.readings_on.length ? `On: ${k.readings_on.slice(0, 3).join('・')}` : '';
    const kunStr = k.readings_kun.length ? `Kun: ${k.readings_kun.slice(0, 3).join('・')}` : '';
    const reading = [onStr, kunStr].filter(Boolean).join(' | ') || '-';
    const notes = [`${k.strokes} goresan`, k.grade <= 6 ? `SD kelas ${k.grade}` : k.grade === 8 ? 'SMP/SMA' : ''].filter(Boolean).join(' · ');

    items.push({
      id: stableUuid(`kanji-item-${level}-${k.kanji}`),
      lesson_id: lessonId,
      order: (i % KANJI_PER_LESSON) + 1,
      term: k.kanji,
      reading,
      meaning: k.meaning,
      grammar_notes: notes,
      example_sentence: k.example_sentence,
      example_reading: k.example_reading,
      example_translation: k.example_translation,
      distractors: pickDistractors(k, pool),
    });
  });

  const header = `-- Impor Kanji ${level} (sumber: kanji-jouyou.json, arti Indonesia)\n-- Dibuat otomatis oleh scripts/kanji/2-build-kanji-sql.mjs\n`;
  const unitSql = `insert into units (id, stage_code, order_index, title, subtitle, description, theme_color, is_published) values\n` +
    units.map((u) => `(${q(u.id)}, ${q(level)}, ${u.order}, ${q(u.title)}, ${q(u.subtitle)}, ${q(u.description)}, ${q(THEME[level])}, true)`).join(',\n') +
    `\non conflict (id) do update set order_index = excluded.order_index, title = excluded.title, subtitle = excluded.subtitle, description = excluded.description, theme_color = excluded.theme_color;\n\n`;
  const lessonSql = `insert into lessons (id, unit_id, order_index, title, lesson_type, xp_reward, estimated_minutes) values\n` +
    lessons.map((l) => `(${q(l.id)}, ${q(l.unit_id)}, ${l.order}, ${q(l.title)}, ${q(LESSON_TYPE)}, ${XP_PER_LESSON}, ${MINUTES_PER_LESSON})`).join(',\n') +
    `\non conflict (id) do update set unit_id = excluded.unit_id, order_index = excluded.order_index, title = excluded.title;\n\n`;
  const itemSql = `insert into study_items (id, lesson_id, jlpt_level, item_type, term, reading, meaning, grammar_notes, example_sentence, example_reading, example_translation, quiz_type, quiz_prompt, correct_answer, distractors, order_index) values\n` +
    items.map((it) => `(${q(it.id)}, ${q(it.lesson_id)}, ${q(level)}, ${q(ITEM_TYPE)}, ${q(it.term)}, ${q(it.reading)}, ${q(it.meaning)}, ${q(it.grammar_notes)}, ${q(it.example_sentence)}, ${q(it.example_reading)}, ${q(it.example_translation)}, ${q(QUIZ_TYPE)}, ${q(QUIZ_PROMPT)}, ${q(it.meaning)}, ${arr(it.distractors)}, ${it.order})`).join(',\n') +
    `\non conflict (id) do update set lesson_id = excluded.lesson_id, term = excluded.term, reading = excluded.reading, meaning = excluded.meaning, grammar_notes = excluded.grammar_notes, example_sentence = excluded.example_sentence, example_reading = excluded.example_reading, example_translation = excluded.example_translation, correct_answer = excluded.correct_answer, distractors = excluded.distractors, order_index = excluded.order_index;\n\n`;

  const file = path.join(DATA, 'sql', `import-kanji-${level}.sql`);
  fs.writeFileSync(file, header + 'begin;\n\n' + unitSql + lessonSql + itemSql + 'commit;\n');
  summary[level] = { kanji: items.length, units: units.length, unitOrderRange: `${baseOrder}..${baseOrder + units.length - 1}`, lessons: lessons.length };
}

console.log(summary);
