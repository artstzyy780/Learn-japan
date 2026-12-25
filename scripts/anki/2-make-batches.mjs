// Tahap 2: Pecah data/vocab-clean.json menjadi batch kecil untuk diterjemahkan ke Bahasa Indonesia.
// Output: data/translate/input/batch-XXX.json
// Hasil terjemahan diharapkan di: data/translate/output/batch-XXX.json
//   format: { "<id>": { "m": "arti singkat Indonesia", "ex": "terjemahan contoh kalimat" }, ... }
//
// Pemakaian: node scripts/anki/2-make-batches.mjs [ukuranBatch=150]
import fs from 'node:fs';
import path from 'node:path';
import { DATA, readJson, writeJson } from './lib.mjs';

const size = Number(process.argv[2]) || 150;
const vocab = readJson(path.join(DATA, 'vocab-clean.json'));
const dir = path.join(DATA, 'translate', 'input');
fs.rmSync(dir, { recursive: true, force: true });
fs.mkdirSync(path.join(DATA, 'translate', 'output'), { recursive: true });

let n = 0;
for (let i = 0; i < vocab.length; i += size) {
  n++;
  const batch = vocab.slice(i, i + size).map((v) => ({
    id: v.note_id,
    term: v.term,
    reading: v.reading,
    pos: v.pos,
    zh: v.def_zh,
    en: v.gloss_en,
    ...(v.origin ? { origin: v.origin } : {}),
    ex: v.example_jp,
    ex_zh: v.example_zh,
  }));
  writeJson(path.join(dir, `batch-${String(n).padStart(3, '0')}.json`), batch);
}
console.log(`${n} batch dibuat di ${dir}`);
