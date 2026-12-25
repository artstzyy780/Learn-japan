// Ambil daftar lesson Kana (Tahap 0) dan Grammar (N5–N2) beserta study_items dari Supabase
// Output: data/guides/input/{kana,grammar-N5,grammar-N4,grammar-N3,grammar-N2}.json
import fs from 'node:fs';
import path from 'node:path';
import { DATA, ROOT, writeJson } from '../anki/lib.mjs';

const env = Object.fromEntries(
  fs.readFileSync(path.join(ROOT, '.env.local'), 'utf8')
    .split(/\r?\n/)
    .filter((l) => l.includes('='))
    .map((l) => [l.slice(0, l.indexOf('=')).trim(), l.slice(l.indexOf('=') + 1).trim()])
);
const url = env.NEXT_PUBLIC_SUPABASE_URL;
const key = env.NEXT_PUBLIC_SUPABASE_ANON_KEY;
const headers = { apikey: key, Authorization: `Bearer ${key}` };

async function getJson(p) {
  const r = await fetch(`${url}/rest/v1/${p}`, { headers });
  if (!r.ok) throw new Error(`HTTP ${r.status}: ${await r.text()}`);
  return r.json();
}

const lessons = await getJson(
  'lessons?select=id,order_index,title,lesson_type,units(stage_code,order_index,title)&lesson_type=in.(kana,grammar)&limit=200'
);

const items = await getJson(
  'study_items?select=lesson_id,order_index,term,reading,meaning,grammar_notes,example_sentence,example_reading,example_translation&item_type=in.(kana,grammar)&order=order_index.asc&limit=2000'
);

const itemsByLesson = new Map();
for (const it of items) {
  if (!itemsByLesson.has(it.lesson_id)) itemsByLesson.set(it.lesson_id, []);
  itemsByLesson.get(it.lesson_id).push(it);
}

const groups = {
  kana: [],
  'grammar-N5': [],
  'grammar-N4': [],
  'grammar-N3': [],
  'grammar-N2': [],
};

for (const l of lessons) {
  const stage = l.units?.stage_code || '0';
  const groupKey = l.lesson_type === 'kana' ? 'kana' : `grammar-${stage}`;
  if (!groups[groupKey]) continue;
  groups[groupKey].push({
    lesson_id: l.id,
    stage_code: stage,
    lesson_type: l.lesson_type,
    unit_order: l.units?.order_index || 0,
    unit_title: l.units?.title || '',
    lesson_order: l.order_index,
    title: l.title,
    items: (itemsByLesson.get(l.id) || []).map((x) => ({
      term: x.term,
      reading: x.reading,
      meaning: x.meaning,
      notes: x.grammar_notes || '',
      ex: x.example_sentence || '',
      ex_id: x.example_translation || '',
    })),
  });
}

const inDir = path.join(DATA, 'guides', 'input');
const outDir = path.join(DATA, 'guides', 'output');
fs.mkdirSync(inDir, { recursive: true });
fs.mkdirSync(outDir, { recursive: true });

for (const [k, list] of Object.entries(groups)) {
  list.sort((a, b) => a.unit_order - b.unit_order || a.lesson_order - b.lesson_order);
  writeJson(path.join(inDir, `${k}.json`), list);
  console.log(k.padEnd(12), 'lessons:', list.length);
}
