# Panduan Terjemahan Kosakata JLPT → Bahasa Indonesia

Setiap file input `data/translate/input/batch-XXX.json` berisi array item:
`{ id, term, reading, pos, zh, en, origin?, ex, ex_zh }`
- `term`/`reading`: kata Jepang dan cara bacanya
- `pos`: jenis kata (名=nomina, 動=verba, イ形=adj-i, ナ形=adj-na, 副=adverbia, dst.)
- `zh`: arti Mandarin (sumber utama, paling sesuai dengan maksud deck)
- `en`: gloss Inggris dari JMdict (pembantu, kadang lebih luas/kurang tepat; bisa kosong)
- `origin`: kata asal untuk kata serapan katakana
- `ex`: contoh kalimat Jepang, `ex_zh`: terjemahan Mandarinnya

Tulis output ke `data/translate/output/batch-XXX.json` (nama sama) berupa OBJEK JSON:
```json
{ "<id>": { "m": "arti singkat", "ex": "terjemahan contoh kalimat" } }
```

## Aturan `m` (arti)
- Bahasa Indonesia baku yang natural. Ikuti makna `zh` (makna yang dimaksud deck); pakai `en` untuk konfirmasi.
- Singkat: maksimal ±40 karakter. 1–3 arti utama dipisah "; " (contoh: `tinggi; mahal`).
- Huruf kecil di awal (kecuali nama diri). Tanpa titik di akhir.
- Verba: bentuk dasar (mis. `makan`, `bisa; selesai`). Bedakan transitif/intransitif bila jelas (mis. 開く→`terbuka`, 開ける→`membuka`).
- Adj-na/adj-i: kata sifat (`tenang`, `mahal`).
- Sufiks/prefiks (〜): jelaskan fungsinya singkat, mis. `〜回` → `(sufiks) ... kali`.
- Interjeksi/salam: padanan natural (`terima kasih`, `permisi`).
- Hindari arti yang identik untuk sinonim jika ada nuansa; tambahkan nuansa singkat dalam kurung bila perlu, mis. `(formal)`, `(lisan)`.

## Aturan `ex` (contoh kalimat)
- Terjemahkan kalimat Jepang `ex` langsung ke Indonesia natural (gunakan `ex_zh` sebagai pembanding).
- Jika `ex` hanya frasa, terjemahkan sebagai frasa.

## Wajib
- Setiap `id` di input HARUS ada di output, tanpa tambahan id lain.
- File harus JSON valid (UTF-8). Validasi dengan:
  `node -e "const i=require('./data/translate/input/batch-XXX.json'),o=require('./data/translate/output/batch-XXX.json');const miss=i.filter(x=>!o[x.id]||!o[x.id].m||(x.ex&&!o[x.id].ex));console.log('missing',miss.length)"`
