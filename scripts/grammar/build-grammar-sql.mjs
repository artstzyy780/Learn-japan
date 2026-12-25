// Generator SQL Tata Bahasa (Grammar) JLPT N5–N2 -> Supabase.
// Membaca data/grammar/N5.json .. N2.json
// Output: data/sql/import-grammar-N5.sql .. import-grammar-N2.sql
//
// Pemakaian: node scripts/grammar/build-grammar-sql.mjs
import fs from 'node:fs';
import path from 'node:path';
import { DATA, LEVELS, readJson, stableUuid } from '../anki/lib.mjs';

const ITEMS_PER_LESSON = 10;
const LESSONS_PER_UNIT = 8;
const LESSON_TYPE = 'grammar';
const ITEM_TYPE = 'grammar';
const QUIZ_TYPE = 'multiple_choice';
const QUIZ_PROMPT = 'Apa arti/fungsi pola tata bahasa ini?';
const XP_PER_LESSON = 30;
const MINUTES_PER_LESSON = 8;

// Mulai tepat setelah unit Kanji di tiap level
const START_UNIT_ORDER = { N5: 9, N4: 11, N3: 22, N2: 33 };
const THEME = { N5: '#0D9488', N4: '#2563EB', N3: '#9333EA', N2: '#DB2777' };
const STAGE_NAME = {
  N5: 'Tahap 1 - Tata Bahasa JLPT N5',
  N4: 'Tahap 2 - Tata Bahasa JLPT N4',
  N3: 'Tahap 3 - Tata Bahasa JLPT N3',
  N2: 'Tahap 4 - Tata Bahasa JLPT N2',
};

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
  const rnd = seeded('grammar:' + item.term);
  const bad = new Set([item.meaning]);
  const chosen = [];
  for (let guard = 0; chosen.length < 3 && guard < 500; guard++) {
    const c = pool[Math.floor(rnd() * pool.length)];
    if (!c || c === item || bad.has(c.meaning)) continue;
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
  const srcPath = path.join(DATA, 'grammar', `${level}.json`);
  const raw = readJson(srcPath);

  // Deduplikasi berdasarkan term
  const seen = new Set();
  const pool = [];
  for (const g of raw) {
    const term = String(g.term || '').trim();
    const meaning = String(g.meaning || '').trim();
    if (!term || !meaning || seen.has(term)) continue;
    seen.add(term);
    pool.push({
      term,
      reading: String(g.reading || term).trim(),
      meaning,
      grammar_notes: String(g.grammar_notes || '').trim(),
      example_sentence: String(g.example_sentence || '').trim(),
      example_reading: String(g.example_reading || '').trim(),
      example_translation: String(g.example_translation || '').trim(),
      topic: String(g.topic || '').trim(),
    });
  }

  const units = [];
  const lessons = [];
  const items = [];
  const baseOrder = START_UNIT_ORDER[level];

  pool.forEach((g, i) => {
    const lessonNo = Math.floor(i / ITEMS_PER_LESSON) + 1;
    const unitIdx = Math.floor((lessonNo - 1) / LESSONS_PER_UNIT);
    const unitNo = unitIdx + 1;
    const unitOrder = baseOrder + unitIdx;
    const unitId = stableUuid(`${level}-grammar-unit-${unitNo}`);
    const lessonId = stableUuid(`${level}-grammar-lesson-${lessonNo}`);

    if (!units.find((u) => u.id === unitId)) {
      const firstG = i + 1;
      const lastG = Math.min(pool.length, firstG + ITEMS_PER_LESSON * LESSONS_PER_UNIT - 1);
      units.push({
        id: unitId,
        order: unitOrder,
        title: `Tata Bahasa ${level} — Unit ${unitNo}`,
        subtitle: STAGE_NAME[level],
        description: `Pola ke-${firstG} sampai ${lastG} dari ${pool.length} tata bahasa ${level}.`,
      });
    }

    if (!lessons.find((l) => l.id === lessonId)) {
      const slice = pool.slice((lessonNo - 1) * ITEMS_PER_LESSON, lessonNo * ITEMS_PER_LESSON);
      lessons.push({
        id: lessonId,
        unit_id: unitId,
        order: ((lessonNo - 1) % LESSONS_PER_UNIT) + 1,
        title: `Grammar ${lessonNo}: ${slice.slice(0, 3).map((x) => x.term).join('・')}…`,
      });
    }

    items.push({
      id: stableUuid(`grammar-item-${level}-${g.term}`),
      lesson_id: lessonId,
      order: (i % ITEMS_PER_LESSON) + 1,
      term: g.term,
      reading: g.reading,
      meaning: g.meaning,
      grammar_notes: g.grammar_notes,
      example_sentence: g.example_sentence,
      example_reading: g.example_reading,
      example_translation: g.example_translation,
      distractors: pickDistractors(g, pool),
    });
  });

  const header = `-- Impor Tata Bahasa (Grammar) ${level} (Bahasa Indonesia)\n-- Dibuat otomatis oleh scripts/grammar/build-grammar-sql.mjs\n`;
  const unitSql = `insert into units (id, stage_code, order_index, title, subtitle, description, theme_color, is_published) values\n` +
    units.map((u) => `(${q(u.id)}, ${q(level)}, ${u.order}, ${q(u.title)}, ${q(u.subtitle)}, ${q(u.description)}, ${q(THEME[level])}, true)`).join(',\n') +
    `\non conflict (id) do update set order_index = excluded.order_index, title = excluded.title, subtitle = excluded.subtitle, description = excluded.description, theme_color = excluded.theme_color;\n\n`;
  const lessonSql = `insert into lessons (id, unit_id, order_index, title, lesson_type, xp_reward, estimated_minutes) values\n` +
    lessons.map((l) => `(${q(l.id)}, ${q(l.unit_id)}, ${l.order}, ${q(l.title)}, ${q(LESSON_TYPE)}, ${XP_PER_LESSON}, ${MINUTES_PER_LESSON})`).join(',\n') +
    `\non conflict (id) do update set unit_id = excluded.unit_id, order_index = excluded.order_index, title = excluded.title;\n\n`;
  const itemSql = `insert into study_items (id, lesson_id, jlpt_level, item_type, term, reading, meaning, grammar_notes, example_sentence, example_reading, example_translation, quiz_type, quiz_prompt, correct_answer, distractors, order_index) values\n` +
    items.map((it) => `(${q(it.id)}, ${q(it.lesson_id)}, ${q(level)}, ${q(ITEM_TYPE)}, ${q(it.term)}, ${q(it.reading)}, ${q(it.meaning)}, ${q(it.grammar_notes)}, ${q(it.example_sentence)}, ${q(it.example_reading)}, ${q(it.example_translation)}, ${q(QUIZ_TYPE)}, ${q(QUIZ_PROMPT)}, ${q(it.meaning)}, ${arr(it.distractors)}, ${it.order})`).join(',\n') +
    `\non conflict (id) do update set lesson_id = excluded.lesson_id, term = excluded.term, reading = excluded.reading, meaning = excluded.meaning, grammar_notes = excluded.grammar_notes, example_sentence = excluded.example_sentence, example_reading = excluded.example_reading, example_translation = excluded.example_translation, correct_answer = excluded.correct_answer, distractors = excluded.distractors, order_index = excluded.order_index;\n\n`;

  const file = path.join(DATA, 'sql', `import-grammar-${level}.sql`);
  fs.writeFileSync(file, header + 'begin;\n\n' + unitSql + lessonSql + itemSql + 'commit;\n');
  summary[level] = { grammar: items.length, units: units.length, unitOrderRange: `${baseOrder}..${baseOrder + units.length - 1}`, lessons: lessons.length };
}

console.log(summary);
