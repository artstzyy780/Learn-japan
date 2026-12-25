// Tahap 1 Kanji: Ekstrak 979 Kanji JLPT N5–N2 dari data/source/kanji-jouyou.json
// + cocokkan contoh kata dari data kosakata yang sudah diterjemahkan.
// Output: data/kanji-clean.json dan data/kanji-translate/input/batch-XXX.json
//
// Pemakaian: node scripts/kanji/1-extract-kanji.mjs
import fs from 'node:fs';
import path from 'node:path';
import { DATA, LEVELS, readJson, writeJson } from '../anki/lib.mjs';

const raw = readJson(path.join(DATA, 'source', 'kanji-jouyou.json'));
const vocab = readJson(path.join(DATA, 'vocab-clean.json'));
const tr = {};
const trDir = path.join(DATA, 'translate', 'output');
for (const f of fs.readdirSync(trDir).filter((f) => f.endsWith('.json'))) {
  Object.assign(tr, readJson(path.join(trDir, f)));
}

const JLPT_MAP = { 5: 'N5', 4: 'N4', 3: 'N3', 2: 'N2' };

// Indeks kosakata per kanji untuk contoh penggunaan
const vocabByKanji = new Map();
for (const v of vocab) {
  const meaning = tr[v.note_id]?.m;
  if (!meaning) continue;
  for (const ch of v.term) {
    if (/[\u4e00-\u9fff]/.test(ch)) {
      if (!vocabByKanji.has(ch)) vocabByKanji.set(ch, []);
      vocabByKanji.get(ch).push({ ...v, meaning_id: meaning });
    }
  }
}

function pickExamples(kanji, level) {
  const list = vocabByKanji.get(kanji) || [];
  if (!list.length) return { sentence: '', reading: '', translation: '' };
  const lvlIdx = LEVELS.indexOf(level);
  // Prioritaskan kosakata dari level yang sama atau lebih mudah, lalu urutan terkecil
  const sorted = [...list].sort((a, b) => {
    const da = Math.abs(LEVELS.indexOf(a.level) - lvlIdx);
    const db = Math.abs(LEVELS.indexOf(b.level) - lvlIdx);
    if (da !== db) return da - db;
    return a.order - b.order;
  });
  const picked = sorted.slice(0, 2);
  return {
    sentence: picked.map((w) => w.term).join('・'),
    reading: picked.map((w) => `${w.term}（${w.reading}）`).join('・'),
    translation: picked.map((w) => `${w.term} = ${w.meaning_id}`).join(' | '),
  };
}

const out = [];
for (const [kanji, info] of Object.entries(raw)) {
  const level = JLPT_MAP[info.jlpt_new];
  if (!level) continue;
  const ex = pickExamples(kanji, level);
  out.push({
    kanji,
    level,
    strokes: info.strokes || 0,
    grade: info.grade || 99,
    freq: info.freq || 9999,
    readings_on: info.readings_on || [],
    readings_kun: info.readings_kun || [],
    meanings_en: info.meanings || [],
    example_sentence: ex.sentence,
    example_reading: ex.reading,
    example_translation: ex.translation,
  });
}

// Urutkan per level (N5 -> N2), lalu grade sekolah, lalu frekuensi
out.sort((a, b) =>
  LEVELS.indexOf(a.level) - LEVELS.indexOf(b.level) ||
  a.grade - b.grade ||
  a.freq - b.freq ||
  a.strokes - b.strokes
);

writeJson(path.join(DATA, 'kanji-clean.json'), out);

// Buat batch untuk terjemahan arti Kanji ke Bahasa Indonesia
const inDir = path.join(DATA, 'kanji-translate', 'input');
const outDir = path.join(DATA, 'kanji-translate', 'output');
fs.rmSync(inDir, { recursive: true, force: true });
fs.mkdirSync(inDir, { recursive: true });
fs.mkdirSync(outDir, { recursive: true });

const BATCH_SIZE = 100;
let n = 0;
for (let i = 0; i < out.length; i += BATCH_SIZE) {
  n++;
  const batch = out.slice(i, i + BATCH_SIZE).map((k) => ({
    kanji: k.kanji,
    level: k.level,
    en: k.meanings_en.slice(0, 5).join(', '),
    on: k.readings_on.slice(0, 3).join('・'),
    kun: k.readings_kun.slice(0, 3).join('・'),
    ex: k.example_translation,
  }));
  writeJson(path.join(inDir, `batch-${String(n).padStart(2, '0')}.json`), batch);
}

const perLevel = Object.fromEntries(LEVELS.map((l) => [l, out.filter((k) => k.level === l).length]));
console.log('Kanji diekstrak:', { total: out.length, perLevel, batches: n });
