// Generator SQL untuk tabel lesson_guides (Materi Buku Pelajaran Tahap 0 Kana & Grammar N5–N2)
// Membaca data/guides/output/*.json
// Output: data/sql/import-lesson-guides.sql
//
// Pemakaian: node scripts/guides/2-build-guides-sql.mjs
import fs from 'node:fs';
import path from 'node:path';
import { DATA, readJson, stableUuid } from '../anki/lib.mjs';

const outDir = path.join(DATA, 'guides', 'output');
const files = fs.readdirSync(outDir).filter((f) => f.endsWith('.json')).sort();

const q = (v) => (v === null || v === undefined || v === '' ? 'null' : `'${String(v).replace(/'/g, "''")}'`);
const jsonb = (v) => `${q(JSON.stringify(v || []))}::jsonb`;

const rows = [];
const seen = new Set();

for (const f of files) {
  const list = readJson(path.join(outDir, f));
  for (const g of list) {
    if (!g.lesson_id || seen.has(g.lesson_id)) continue;
    seen.add(g.lesson_id);
    rows.push({
      id: stableUuid(`lesson-guide-${g.lesson_id}`),
      lesson_id: g.lesson_id,
      summary: String(g.summary || '').trim(),
      content_md: String(g.content_md || '').trim(),
      tips: String(g.tips || '').trim(),
      mini_dialogue: Array.isArray(g.mini_dialogue) ? g.mini_dialogue : [],
      youtube_query: String(g.youtube_query || '').trim(),
    });
  }
}

const header = `-- Impor Materi Buku Pelajaran (lesson_guides) untuk Tahap 0 Kana & Grammar N5–N2\n-- Jalankan SETELAH migration-textbook-youtube.sql di Supabase SQL Editor.\n`;
const sql =
  header +
  'begin;\n\n' +
  'insert into lesson_guides (id, lesson_id, summary, content_md, tips, mini_dialogue, youtube_query) values\n' +
  rows
    .map(
      (r) =>
        `(${q(r.id)}, ${q(r.lesson_id)}, ${q(r.summary)}, ${q(r.content_md)}, ${q(r.tips)}, ${jsonb(r.mini_dialogue)}, ${q(r.youtube_query)})`
    )
    .join(',\n') +
  '\non conflict (lesson_id) do update set summary = excluded.summary, content_md = excluded.content_md, tips = excluded.tips, mini_dialogue = excluded.mini_dialogue, youtube_query = excluded.youtube_query, updated_at = now();\n\n' +
  'commit;\n';

const outPath = path.join(DATA, 'sql', 'import-lesson-guides.sql');
fs.writeFileSync(outPath, sql);
console.log('Berhasil membuat', outPath, '— total guides:', rows.length, 'ukuran:', sql.length, 'bytes');
