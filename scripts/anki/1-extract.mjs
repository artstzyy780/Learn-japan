// Tahap 1: Ekstrak kosakata N5–N2 dari deck Anki + cocokkan gloss Inggris dari JMdict.
// Output: data/vocab-clean.json
//
// Pemakaian: node scripts/anki/1-extract.mjs [path/ke/deck.apkg]
import fs from 'node:fs';
import path from 'node:path';
import { DatabaseSync } from 'node:sqlite';
import {
  ROOT, DATA, LEVELS, readZipEntry, stripHtml, cleanFurigana, isKanaOnly, writeJson,
} from './lib.mjs';

const apkg = process.argv[2] || path.join(ROOT, 'egg_rollsJLPT_N1N5__v35NO_ENGLISH.apkg');
const dbPath = path.join(DATA, 'source', 'collection.anki21');
fs.mkdirSync(path.dirname(dbPath), { recursive: true });

console.log('Membaca', apkg);
const dbBuf = readZipEntry(apkg, 'collection.anki21') || readZipEntry(apkg, 'collection.anki2');
if (!dbBuf) throw new Error('collection.anki21 tidak ditemukan di dalam apkg');
fs.writeFileSync(dbPath, dbBuf);

const db = new DatabaseSync(dbPath, { readOnly: true });
const col = db.prepare('select models, decks from col').get();
const model = Object.values(JSON.parse(col.models)).find((m) => m.name.startsWith('eggrolls'));
const decks = JSON.parse(col.decks);
const F = model.flds.map((f) => f.name);

// ---------- JMdict ----------
const jmFile = fs.readdirSync(path.join(DATA, 'source')).find((f) => /^jmdict-eng.*\.json$/.test(f));
if (!jmFile) throw new Error('JMdict belum diunduh ke data/source (lihat scripts/anki/README.md)');
console.log('Memuat', jmFile);
const jm = JSON.parse(fs.readFileSync(path.join(DATA, 'source', jmFile), 'utf8'));
const toHira = (s) => s.replace(/[\u30a1-\u30f6]/g, (c) => String.fromCharCode(c.charCodeAt(0) - 0x60));
const byKanji = new Map();
const byKana = new Map();
const push = (m, k, v) => { if (!m.has(k)) m.set(k, []); m.get(k).push(v); };
for (const w of jm.words) {
  for (const k of w.kanji) push(byKanji, k.text, w);
  for (const k of w.kana) push(byKana, toHira(k.text), w);
}

function lookup(term, reading, plus) {
  const r = toHira(reading);
  const altForms = (plus || '').split(/[・、,，\s]/).filter((s) => s && !/[「」（）()]/.test(s));
  let cands = [];
  let matchedKanji = null;
  if (!isKanaOnly(term)) {
    cands = (byKanji.get(term) || []).filter((w) => w.kana.some((k) => toHira(k.text) === r));
    matchedKanji = term;
  }
  if (!cands.length) {
    for (const alt of altForms) {
      cands = (byKanji.get(alt) || []).filter((w) => w.kana.some((k) => toHira(k.text) === r));
      if (cands.length) { matchedKanji = alt; break; }
    }
  }
  if (!cands.length) {
    cands = byKana.get(toHira(isKanaOnly(term) ? term : reading)) || [];
    matchedKanji = null;
  }
  if (!cands.length) return { gloss: '', confidence: 'none' };
  const score = (w) =>
    (w.kanji.some((k) => k.common) || w.kana.some((k) => k.common) ? 2 : 0) +
    (isKanaOnly(term) && w.sense.some((s) => s.misc?.includes('uk')) ? 1 : 0) +
    (isKanaOnly(term) && !w.kanji.length ? 1 : 0);
  const best = [...cands].sort((a, b) => score(b) - score(a))[0];
  const senses = best.sense.filter((s) =>
    (!matchedKanji || s.appliesToKanji.includes('*') || s.appliesToKanji.includes(matchedKanji)));
  const gloss = senses.slice(0, 3)
    .map((s) => s.gloss.filter((g) => g.lang === 'eng').slice(0, 3).map((g) => g.text).join(', '))
    .filter(Boolean).join('; ');
  return { gloss, confidence: cands.length === 1 ? 'high' : 'medium' };
}

// ---------- Ekstrak ----------
const rows = db.prepare('select n.flds, n.tags, c.did from notes n join cards c on c.nid = n.id').all();
const seen = new Set();
const out = [];
const stats = { total: 0, dup: 0, noGloss: 0 };
for (const row of rows) {
  const level = (decks[row.did]?.name.match(/\b(N\d)\b/) || [])[1];
  if (!LEVELS.includes(level)) continue;
  const f = Object.fromEntries(F.map((n, i) => [n, row.flds.split('\x1f')[i] ?? '']));
  const term = stripHtml(f.VocabKanji);
  const furi = stripHtml(f.VocabFurigana);
  // Untuk kata katakana, field furigana berisi kata asal (mis. "test"), bukan bacaan.
  const isOrigin = /^[\x00-\x7f\u00c0-\u024f\s'’\-.,()/]+$/.test(furi) && !!furi;
  const reading = isOrigin || !furi ? term : furi;
  const key = `${term}|${reading}`;
  stats.total++;
  if (seen.has(key)) { stats.dup++; continue; }
  seen.add(key);

  const { gloss, confidence } = lookup(term, reading, stripHtml(f.VocabPlus));
  if (!gloss) stats.noGloss++;
  out.push({
    note_id: f.NoteID,
    level,
    order: parseFloat(f.Order) || 0,
    term,
    reading,
    origin: isOrigin ? furi : '',
    pos: stripHtml(f.VocabPoS),
    pitch: stripHtml(f.VocabPitch),
    note: stripHtml(f.VocabPlus),
    def_zh: stripHtml(f.VocabDefSC),
    gloss_en: gloss,
    gloss_confidence: confidence,
    example_jp: stripHtml(f.SentKanji1),
    example_furigana: cleanFurigana(f.SentFurigana1),
    example_zh: stripHtml(f.SentDefSC1),
    tags: row.tags.includes('カタカナ語') ? ['katakana'] : row.tags.includes('オノマトペ') ? ['onomatope'] : [],
  });
}
out.sort((a, b) => LEVELS.indexOf(a.level) - LEVELS.indexOf(b.level) || a.order - b.order);

writeJson(path.join(DATA, 'vocab-clean.json'), out);
const perLevel = Object.fromEntries(LEVELS.map((l) => [l, out.filter((v) => v.level === l).length]));
console.log('Selesai:', { ...stats, saved: out.length, perLevel });
