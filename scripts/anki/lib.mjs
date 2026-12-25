// Utilitas bersama untuk pipeline impor Anki -> Supabase.
import fs from 'node:fs';
import zlib from 'node:zlib';
import path from 'node:path';
import crypto from 'node:crypto';

export const ROOT = path.resolve(import.meta.dirname, '..', '..');
export const DATA = path.join(ROOT, 'data');
export const LEVELS = ['N5', 'N4', 'N3', 'N2'];

/** Baca satu entry dari file zip (tanpa library). */
export function readZipEntry(zipPath, entryName) {
  const buf = fs.readFileSync(zipPath);
  // Cari End Of Central Directory
  let eocd = -1;
  for (let i = buf.length - 22; i >= Math.max(0, buf.length - 70000); i--) {
    if (buf.readUInt32LE(i) === 0x06054b50) { eocd = i; break; }
  }
  if (eocd < 0) throw new Error('Bukan file zip yang valid');
  const count = buf.readUInt16LE(eocd + 10);
  let p = buf.readUInt32LE(eocd + 16);
  for (let n = 0; n < count; n++) {
    const method = buf.readUInt16LE(p + 10);
    const compSize = buf.readUInt32LE(p + 20);
    const nameLen = buf.readUInt16LE(p + 28);
    const extraLen = buf.readUInt16LE(p + 30);
    const commentLen = buf.readUInt16LE(p + 32);
    const localOff = buf.readUInt32LE(p + 42);
    const name = buf.toString('utf8', p + 46, p + 46 + nameLen);
    if (name === entryName) {
      const lNameLen = buf.readUInt16LE(localOff + 26);
      const lExtraLen = buf.readUInt16LE(localOff + 28);
      const start = localOff + 30 + lNameLen + lExtraLen;
      const data = buf.subarray(start, start + compSize);
      if (method === 0) return Buffer.from(data);
      if (method === 8) return zlib.inflateRawSync(data);
      throw new Error(`Metode kompresi ${method} tidak didukung`);
    }
    p += 46 + nameLen + extraLen + commentLen;
  }
  return null;
}

export const stripHtml = (s = '') =>
  s.replace(/<br\s*\/?>/gi, ' ').replace(/<[^>]+>/g, '').replace(/&nbsp;/g, ' ')
    .replace(/&amp;/g, '&').replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/\s+/g, ' ').trim();

/** "彼女[かのじょ]は 全部[ぜんぶ]" -> "かのじょはぜんぶ" */
export const furiganaToKana = (s = '') =>
  stripHtml(s).replace(/\s?([^\s\[\]]+)\[([^\]]+)\]/g, '$2').replace(/\s+/g, '');

/** Normalisasi format furigana Anki: buang HTML, rapikan spasi. */
export const cleanFurigana = (s = '') => stripHtml(s).replace(/\s+/g, ' ').trim();

export const isKanaOnly = (s) => /^[\u3040-\u30ff\u30fc・ー〜～]+$/.test(s);

/** UUID deterministik (format v5-like) agar impor bisa diulang (upsert). */
export function stableUuid(key) {
  const h = crypto.createHash('sha1').update('learn-japan:' + key).digest();
  h[6] = (h[6] & 0x0f) | 0x50;
  h[8] = (h[8] & 0x3f) | 0x80;
  const x = h.subarray(0, 16).toString('hex');
  return `${x.slice(0, 8)}-${x.slice(8, 12)}-${x.slice(12, 16)}-${x.slice(16, 20)}-${x.slice(20)}`;
}

export const readJson = (p) => JSON.parse(fs.readFileSync(p, 'utf8'));
export const writeJson = (p, v) => {
  fs.mkdirSync(path.dirname(p), { recursive: true });
  fs.writeFileSync(p, JSON.stringify(v, null, 1));
};
