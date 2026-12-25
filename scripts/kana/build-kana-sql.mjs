import crypto from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';

// Generator UUID deterministik (aman dijalankan berulang kali / idempotent)
function stableUuid(key) {
  const hash = crypto.createHash('sha256').update(`nihongo-stage0:${key}`).digest('hex');
  return [
    hash.slice(0, 8),
    hash.slice(8, 12),
    '4' + hash.slice(13, 16),
    'a' + hash.slice(17, 20),
    hash.slice(20, 32),
  ].join('-');
}

function sqlStr(val) {
  if (val === null || val === undefined) return 'NULL';
  return `'${String(val).replace(/'/g, "''")}'`;
}

// Helper pembuat item [term, reading, panduan pelafalan]
const item = (term, reading, hint) => ({
  term,
  reading,
  meaning: `Bunyi "${reading}" (${hint})`,
});

// ============================================================================
// DEFINISI KURIKULUM TAHAP 0 (4 UNIT, 25 LESSON)
// ============================================================================
const STAGE_0_UNITS = [
  {
    order_index: 1,
    title: 'Unit 1: Hiragana Dasar (46 Huruf)',
    subtitle: 'Tahap 0 • Bagian 1',
    description: 'Menguasai 46 huruf dasar Hiragana (Gojūon) dari vokal hingga baris R.',
    theme_color: '#10B981',
    lessons: [
      {
        order_index: 1,
        title: 'Lesson 1: Vokal (あ い う え お)',
        items: [
          item('あ', 'a', 'seperti "a" pada kata "api"'),
          item('い', 'i', 'seperti "i" pada kata "ikan"'),
          item('う', 'u', 'seperti "u" pada kata "ular" tanpa memonyongkan bibir'),
          item('え', 'e', 'seperti "e" pada kata "ekor"'),
          item('お', 'o', 'seperti "o" pada kata "obat"'),
        ],
      },
      {
        order_index: 2,
        title: 'Lesson 2: Baris K (か き く け こ)',
        items: [
          item('か', 'ka', 'seperti "ka" pada kata "kaki"'),
          item('き', 'ki', 'seperti "ki" pada kata "kiri"'),
          item('く', 'ku', 'seperti "ku" pada kata "kuku"'),
          item('け', 'ke', 'seperti "ke" pada kata "keju"'),
          item('こ', 'ko', 'seperti "ko" pada kata "kopi"'),
        ],
      },
      {
        order_index: 3,
        title: 'Lesson 3: Baris S (さ し す せ そ)',
        items: [
          item('さ', 'sa', 'seperti "sa" pada kata "satu"'),
          item('し', 'shi', 'seperti "syi" lembut pada kata "syiar"'),
          item('す', 'su', 'seperti "su" pada kata "susu"'),
          item('せ', 'se', 'seperti "se" pada kata "seni"'),
          item('そ', 'so', 'seperti "so" pada kata "soto"'),
        ],
      },
      {
        order_index: 4,
        title: 'Lesson 4: Baris T (た ち つ て と)',
        items: [
          item('た', 'ta', 'seperti "ta" pada kata "tali"'),
          item('ち', 'chi', 'seperti "ci" pada kata "cinta"'),
          item('つ', 'tsu', 'gabungan cepat "ts" + "u" seperti pada kata "tsunami"'),
          item('て', 'te', 'seperti "te" pada kata "tempe"'),
          item('と', 'to', 'seperti "to" pada kata "topi"'),
        ],
      },
      {
        order_index: 5,
        title: 'Lesson 5: Baris N (な に ぬ ね の)',
        items: [
          item('な', 'na', 'seperti "na" pada kata "nasi"'),
          item('に', 'ni', 'seperti "ni" pada kata "nila"'),
          item('ぬ', 'nu', 'seperti "nu" pada kata "nuri"'),
          item('ね', 'ne', 'seperti "ne" pada kata "nenek"'),
          item('の', 'no', 'seperti "no" pada kata "nomor"'),
        ],
      },
      {
        order_index: 6,
        title: 'Lesson 6: Baris H (は ひ ふ へ ほ)',
        items: [
          item('は', 'ha', 'seperti "ha" pada kata "hari" (dibaca "wa" jika sebagai partikel)'),
          item('ひ', 'hi', 'seperti "hi" pada kata "hijau"'),
          item('ふ', 'fu', 'hembusan lembut di antara "fu" dan "hu"'),
          item('へ', 'he', 'seperti "he" pada kata "helai" (dibaca "e" jika sebagai partikel)'),
          item('ほ', 'ho', 'seperti "ho" pada kata "hotel"'),
        ],
      },
      {
        order_index: 7,
        title: 'Lesson 7: Baris M (ま み む め も)',
        items: [
          item('ま', 'ma', 'seperti "ma" pada kata "mata"'),
          item('み', 'mi', 'seperti "mi" pada kata "minum"'),
          item('む', 'mu', 'seperti "mu" pada kata "muka"'),
          item('め', 'me', 'seperti "me" pada kata "meja"'),
          item('も', 'mo', 'seperti "mo" pada kata "mobil"'),
        ],
      },
      {
        order_index: 8,
        title: 'Lesson 8: Baris Y, W & N (や ゆ よ わ を ん)',
        items: [
          item('や', 'ya', 'seperti "ya" pada kata "yakin"'),
          item('ゆ', 'yu', 'seperti "yu" pada kata "yuran"'),
          item('よ', 'yo', 'seperti "yo" pada kata "yoyo"'),
          item('わ', 'wa', 'seperti "wa" pada kata "warna"'),
          item('を', 'wo', 'dibaca "o", khusus digunakan sebagai partikel objek'),
          item('ん', 'n', 'konsonan sengau "n/m/ng" di akhir suku kata'),
        ],
      },
      {
        order_index: 9,
        title: 'Lesson 9: Baris R (ら り る れ ろ)',
        items: [
          item('ら', 'ra', 'ketukan lidah tunggal ringan antara "r" dan "l"'),
          item('り', 'ri', 'seperti "ri" ringan pada kata "rindu"'),
          item('る', 'ru', 'seperti "ru" ringan pada kata "rumah"'),
          item('れ', 're', 'seperti "re" ringan pada kata "rehat"'),
          item('ろ', 'ro', 'seperti "ro" ringan pada kata "roti"'),
        ],
      },
    ],
  },
  {
    order_index: 2,
    title: 'Unit 2: Hiragana Lanjutan — Dakuten, Handakuten & Yōon',
    subtitle: 'Tahap 0 • Bagian 2',
    description: 'Menguasai tanda kutip dua (tenten), lingkaran kecil (maru), dan gabungan bunyi Yōon.',
    theme_color: '#059669',
    lessons: [
      {
        order_index: 1,
        title: 'Lesson 1: Dakuten G & Z (が〜ご, ざ〜ぞ)',
        items: [
          item('が', 'ga', 'seperti "ga" pada kata "gajah"'),
          item('ぎ', 'gi', 'seperti "gi" pada kata "gigi"'),
          item('ぐ', 'gu', 'seperti "gu" pada kata "gula"'),
          item('げ', 'ge', 'seperti "ge" pada kata "gelas"'),
          item('ご', 'go', 'seperti "go" pada kata "gosok"'),
          item('ざ', 'za', 'seperti "za" pada kata "zaman"'),
          item('じ', 'ji', 'seperti "ji" pada kata "jika"'),
          item('ず', 'zu', 'seperti "zu" pada kata "zumba"'),
          item('ぜ', 'ze', 'seperti "ze" pada kata "zebra"'),
          item('ぞ', 'zo', 'seperti "zo" pada kata "zona"'),
        ],
      },
      {
        order_index: 2,
        title: 'Lesson 2: Dakuten D & B (だ〜ど, ば〜ぼ)',
        items: [
          item('だ', 'da', 'seperti "da" pada kata "dada"'),
          item('ぢ', 'ji (di)', 'pelafalan sama dengan "ji" (じ), jarang dipakai'),
          item('づ', 'zu (du)', 'pelafalan sama dengan "zu" (ず), untuk kata gabungan'),
          item('で', 'de', 'seperti "de" pada kata "desa"'),
          item('ど', 'do', 'seperti "do" pada kata "doa"'),
          item('ば', 'ba', 'seperti "ba" pada kata "batu"'),
          item('び', 'bi', 'seperti "bi" pada kata "biru"'),
          item('ぶ', 'bu', 'seperti "bu" pada kata "buku"'),
          item('べ', 'be', 'seperti "be" pada kata "becak"'),
          item('ぼ', 'bo', 'seperti "bo" pada kata "bola"'),
        ],
      },
      {
        order_index: 3,
        title: 'Lesson 3: Handakuten P (ぱ ぴ ぷ ぺ ぽ)',
        items: [
          item('ぱ', 'pa', 'seperti "pa" pada kata "pagi"'),
          item('ぴ', 'pi', 'seperti "pi" pada kata "pipi"'),
          item('ぷ', 'pu', 'seperti "pu" pada kata "pulau"'),
          item('ぺ', 'pe', 'seperti "pe" pada kata "peta"'),
          item('ぽ', 'po', 'seperti "po" pada kata "pohon"'),
        ],
      },
      {
        order_index: 4,
        title: 'Lesson 4: Bunyi Gabung Yōon 1 (きゃ, しゃ, ちゃ)',
        items: [
          item('きゃ', 'kya', 'gabungan1 ketuk "kya"'),
          item('きゅ', 'kyu', 'gabungan 1 ketuk "kyu"'),
          item('きょ', 'kyo', 'gabungan 1 ketuk "kyo" (seperti "Kyoto")'),
          item('しゃ', 'sha', 'seperti "sya" pada kata "syarat"'),
          item('しゅ', 'shu', 'seperti "syu" pada kata "syukur"'),
          item('しょ', 'sho', 'seperti "syo" dalam 1 ketuk'),
          item('ちゃ', 'cha', 'seperti "ca" pada kata "cari"'),
          item('ちゅ', 'chu', 'seperti "cu" pada kata "cucu"'),
          item('ちょ', 'cho', 'seperti "co" pada kata "coba"'),
        ],
      },
      {
        order_index: 5,
        title: 'Lesson 5: Bunyi Gabung Yōon 2 (にゃ, ひゃ, みゃ, りゃ)',
        items: [
          item('にゃ', 'nya', 'seperti "nya" pada kata "nyanyi"'),
          item('にゅ', 'nyu', 'seperti "nyu" pada kata "penyu"'),
          item('にょ', 'nyo', 'seperti "nyo" pada kata "nyonya"'),
          item('ひゃ', 'hya', 'gabungan 1 ketuk "hya"'),
          item('ひゅ', 'hyu', 'gabungan 1 ketuk "hyu"'),
          item('ひょ', 'hyo', 'gabungan 1 ketuk "hyo"'),
          item('みゃ', 'mya', 'gabungan 1 ketuk "mya"'),
          item('みゅ', 'myu', 'gabungan 1 ketuk "myu"'),
          item('みょ', 'myo', 'gabungan 1 ketuk "myo"'),
          item('りゃ', 'rya', 'gabungan 1 ketuk "rya"'),
          item('りゅ', 'ryu', 'gabungan 1 ketuk "ryu"'),
          item('りょ', 'ryo', 'gabungan 1 ketuk "ryo"'),
        ],
      },
    ],
  },
  {
    order_index: 3,
    title: 'Unit 3: Katakana Dasar (46 Huruf)',
    subtitle: 'Tahap 0 • Bagian 3',
    description: 'Menguasai 46 huruf Katakana untuk membaca kata serapan asing, nama negara, dan istilah modern.',
    theme_color: '#0EA5E9',
    lessons: [
      {
        order_index: 1,
        title: 'Lesson 1: Vokal Katakana (ア イ ウ エ オ)',
        items: [
          item('ア', 'a', 'Katakana "a" (seperti "アイス / aisu" = es)'),
          item('イ', 'i', 'Katakana "i" (seperti "インドネシア / Indonesia")'),
          item('ウ', 'u', 'Katakana "u"'),
          item('エ', 'e', 'Katakana "e" (seperti "エアコン / eakon" = AC)'),
          item('オ', 'o', 'Katakana "o" (seperti "オレンジ / orenji")'),
        ],
      },
      {
        order_index: 2,
        title: 'Lesson 2: Baris K (カ キ ク ケ コ)',
        items: [
          item('カ', 'ka', 'Katakana "ka" (seperti "カメラ / kamera")'),
          item('キ', 'ki', 'Katakana "ki" (seperti "キロ / kiro")'),
          item('ク', 'ku', 'Katakana "ku" (seperti "クラス / kurasu")'),
          item('ケ', 'ke', 'Katakana "ke" (seperti "ケーキ / keeki")'),
          item('コ', 'ko', 'Katakana "ko" (seperti "コーヒー / koohii")'),
        ],
      },
      {
        order_index: 3,
        title: 'Lesson 3: Baris S (サ シ ス セ ソ)',
        items: [
          item('サ', 'sa', 'Katakana "sa" (seperti "サラダ / sarada")'),
          item('シ', 'shi', 'Katakana "shi" (garis condong naik dari kiri bawah)'),
          item('ス', 'su', 'Katakana "su" (seperti "スポーツ / supootsu")'),
          item('セ', 'se', 'Katakana "se" (seperti "セーター / seetaa")'),
          item('ソ', 'so', 'Katakana "so" (garis condong turun dari atas)'),
        ],
      },
      {
        order_index: 4,
        title: 'Lesson 4: Baris T (タ チ ツ テ ト)',
        items: [
          item('タ', 'ta', 'Katakana "ta" (seperti "タクシー / takushii")'),
          item('チ', 'chi', 'Katakana "chi" (seperti "チーズ / chiizu")'),
          item('ツ', 'tsu', 'Katakana "tsu" (mirip シ tapi goresan dari atas)'),
          item('テ', 'te', 'Katakana "te" (seperti "テスト / tesuto")'),
          item('ト', 'to', 'Katakana "to" (seperti "トイレ / toire")'),
        ],
      },
      {
        order_index: 5,
        title: 'Lesson 5: Baris N (ナ ニ ヌ ネ ノ)',
        items: [
          item('ナ', 'na', 'Katakana "na" (seperti "ナイフ / naifu")'),
          item('ニ', 'ni', 'Katakana "ni" (seperti "ニュース / nyuusu")'),
          item('ヌ', 'nu', 'Katakana "nu" (seperti "ヌードル / nuudoru")'),
          item('ネ', 'ne', 'Katakana "ne" (seperti "ネクタイ / nekutai")'),
          item('ノ', 'no', 'Katakana "no" (seperti "ノート / nooto")'),
        ],
      },
      {
        order_index: 6,
        title: 'Lesson 6: Baris H (ハ ヒ フ ヘ ホ)',
        items: [
          item('ハ', 'ha', 'Katakana "ha" (seperti "ハンバーガー / hanbaagaa")'),
          item('ヒ', 'hi', 'Katakana "hi" (seperti "ヒント / hinto")'),
          item('フ', 'fu', 'Katakana "fu" (seperti "フォーク / fooku")'),
          item('ヘ', 'he', 'Katakana "he" (bentuknya identik dengan Hiragana へ)'),
          item('ホ', 'ho', 'Katakana "ho" (seperti "ホテル / hoteru")'),
        ],
      },
      {
        order_index: 7,
        title: 'Lesson 7: Baris M (マ ミ ム メ モ)',
        items: [
          item('マ', 'ma', 'Katakana "ma" (seperti "マイク / maiku")'),
          item('ミ', 'mi', 'Katakana "mi" (seperti "ミルク / miruku")'),
          item('ム', 'mu', 'Katakana "mu" (seperti "ゲーム / geemu")'),
          item('メ', 'me', 'Katakana "me" (seperti "メニュー / menyuu")'),
          item('モ', 'mo', 'Katakana "mo" (seperti "モデル / moderu")'),
        ],
      },
      {
        order_index: 8,
        title: 'Lesson 8: Baris Y, R, W, N (ヤ〜ヨ, ラ〜ロ, ワ ヲ ン)',
        items: [
          item('ヤ', 'ya', 'Katakana "ya"'),
          item('ユ', 'yu', 'Katakana "yu" (seperti "ユニーク / yuniiku")'),
          item('ヨ', 'yo', 'Katakana "yo" (seperti "ヨーロッパ / Yooroppa")'),
          item('ラ', 'ra', 'Katakana "ra" (seperti "ラジオ / rajio")'),
          item('リ', 'ri', 'Katakana "ri" (seperti "リモコン / rimokon")'),
          item('ル', 'ru', 'Katakana "ru" (seperti "ルール / ruuru")'),
          item('レ', 're', 'Katakana "re" (seperti "レストラン / resutoran")'),
          item('ロ', 'ro', 'Katakana "ro" (seperti "ロボット / robotto")'),
          item('ワ', 'wa', 'Katakana "wa" (seperti "ワイン / wain")'),
          item('ヲ', 'wo', 'Katakana "wo"'),
          item('ン', 'n', 'Katakana "n" (mirip ソ tapi goresan naik dari bawah)'),
        ],
      },
    ],
  },
  {
    order_index: 4,
    title: 'Unit 4: Katakana Lanjutan — Dakuten, Handakuten & Bunyi Khusus',
    subtitle: 'Tahap 0 • Bagian 4',
    description: 'Menguasai Katakana bertanda kutip, lingkaran, serta kombinasi bunyi serapan asing modern.',
    theme_color: '#6366F1',
    lessons: [
      {
        order_index: 1,
        title: 'Lesson 1: Dakuten G, Z, D, B (20 Huruf)',
        items: [
          item('ガ', 'ga', 'Katakana "ga" (seperti "ガラス / garasu")'),
          item('ギ', 'gi', 'Katakana "gi" (seperti "ギター / gitaa")'),
          item('グ', 'gu', 'Katakana "gu" (seperti "グループ / guruupu")'),
          item('ゲ', 'ge', 'Katakana "ge" (seperti "ゲーム / geemu")'),
          item('ゴ', 'go', 'Katakana "go" (seperti "ゴルフ / gorufu")'),
          item('ザ', 'za', 'Katakana "za"'),
          item('ジ', 'ji', 'Katakana "ji" (seperti "ジュース / juusu")'),
          item('ズ', 'zu', 'Katakana "zu" (seperti "ズボン / zubon")'),
          item('ゼ', 'ze', 'Katakana "ze" (seperti "ゼロ / zero")'),
          item('ゾ', 'zo', 'Katakana "zo"'),
          item('ダ', 'da', 'Katakana "da" (seperti "ダンス / dansu")'),
          item('ヂ', 'ji (di)', 'Katakana "di/ji"'),
          item('ヅ', 'zu (du)', 'Katakana "du/zu"'),
          item('デ', 'de', 'Katakana "de" (seperti "データ / deeta")'),
          item('ド', 'do', 'Katakana "do" (seperti "ドア / doa")'),
          item('バ', 'ba', 'Katakana "ba" (seperti "バス / basu")'),
          item('ビ', 'bi', 'Katakana "bi" (seperti "ビル / biru")'),
          item('ブ', 'bu', 'Katakana "bu" (seperti "テーブル / teeburu")'),
          item('ベ', 'be', 'Katakana "be" (seperti "ベッド / beddo")'),
          item('ボ', 'bo', 'Katakana "bo" (seperti "ボタン / botan")'),
        ],
      },
      {
        order_index: 2,
        title: 'Lesson 2: Handakuten P (パ ピ プ ペ ポ)',
        items: [
          item('パ', 'pa', 'Katakana "pa" (seperti "パソコン / pasokon")'),
          item('ピ', 'pi', 'Katakana "pi" (seperti "ピアノ / piano")'),
          item('プ', 'pu', 'Katakana "pu" (seperti "プレゼント / purezento")'),
          item('ペ', 'pe', 'Katakana "pe" (seperti "ペン / pen")'),
          item('ポ', 'po', 'Katakana "po" (seperti "ポケット / poketto")'),
        ],
      },
      {
        order_index: 3,
        title: 'Lesson 3: Katakana Yōon & Bunyi Serapan (キャ, ティ, ファ, ヴァ)',
        items: [
          item('キャ', 'kya', 'Katakana "kya" (seperti "キャンプ / kyanpu")'),
          item('キュ', 'kyu', 'Katakana "kyu"'),
          item('キョ', 'kyo', 'Katakana "kyo"'),
          item('シャ', 'sha', 'Katakana "sha" (seperti "シャツ / shatsu")'),
          item('シュ', 'shu', 'Katakana "shu"'),
          item('ショ', 'sho', 'Katakana "sho" (seperti "ショップ / shoppu")'),
          item('チャ', 'cha', 'Katakana "cha" (seperti "チャンス / chansu")'),
          item('チュ', 'chu', 'Katakana "chu"'),
          item('チョ', 'cho', 'Katakana "cho" (seperti "チョコ / choko")'),
          item('ティ', 'ti', 'Bunyi serapan "ti" (seperti "パーティー / paatii")'),
          item('ディ', 'di', 'Bunyi serapan "di" (seperti "ディナー / dinaa")'),
          item('ファ', 'fa', 'Bunyi serapan "fa" (seperti "ファイル / fairu")'),
          item('フィ', 'fi', 'Bunyi serapan "fi" (seperti "オフィス / ofisu")'),
          item('フェ', 'fe', 'Bunyi serapan "fe" (seperti "カフェ / kafe")'),
          item('フォ', 'fo', 'Bunyi serapan "fo" (seperti "フォーク / fooku")'),
          item('ヴァ', 'va', 'Bunyi serapan "va" (seperti "ヴァイオリン / vaiorin")'),
        ],
      },
    ],
  },
];

// Pilih 3 pengecoh (distractors) deterministik dari pool romaji terdekat
function pickDistractors(targetReading, lessonReadings, allReadings, seedIndex) {
  const candidates = [];
  for (const r of [...lessonReadings, ...allReadings]) {
    if (r !== targetReading && !candidates.includes(r)) {
      candidates.push(r);
    }
  }
  const picked = [];
  for (let i = 0; i < candidates.length && picked.length < 3; i++) {
    const idx = (seedIndex * 3 + i * 5) % candidates.length;
    const val = candidates[idx];
    if (!picked.includes(val)) picked.push(val);
  }
  // Fallback jika karena benturan modulo kurang dari 3
  for (const c of candidates) {
    if (picked.length >= 3) break;
    if (!picked.includes(c)) picked.push(c);
  }
  return picked;
}

function buildSql() {
  const allReadings = STAGE_0_UNITS.flatMap((u) =>
    u.lessons.flatMap((l) => l.items.map((it) => it.reading))
  );

  const unitIds = STAGE_0_UNITS.map((u) => stableUuid(`unit:0:${u.order_index}`));
  const firstLessonId = stableUuid('lesson:0:1:1');

  const lines = [];
  lines.push('-- ============================================================================');
  lines.push('-- IMPORT STAGE 0: HIRAGANA & KATAKANA LENGKAP (GENERATED BY build-kana-sql.mjs)');
  lines.push('-- ============================================================================');
  lines.push('BEGIN;');
  lines.push('');
  lines.push('-- 1. Bersihkan unit Tahap 0 lama yang bukan ID deterministik agar tidak bentrok UNIQUE(stage_code, order_index)');
  lines.push(
    `DELETE FROM public.units WHERE stage_code = '0' AND id NOT IN (${unitIds.map(sqlStr).join(', ')});`
  );
  lines.push('');

  for (const unit of STAGE_0_UNITS) {
    const unitId = stableUuid(`unit:0:${unit.order_index}`);
    lines.push(`-- UNIT ${unit.order_index}: ${unit.title}`);
    lines.push(
      `INSERT INTO public.units (id, stage_code, order_index, title, subtitle, description, theme_color, is_published)`
    );
    lines.push(
      `VALUES (${sqlStr(unitId)}, '0', ${unit.order_index}, ${sqlStr(unit.title)}, ${sqlStr(unit.subtitle)}, ${sqlStr(unit.description)}, ${sqlStr(unit.theme_color)}, TRUE)`
    );
    lines.push(
      `ON CONFLICT (id) DO UPDATE SET order_index = EXCLUDED.order_index, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, description = EXCLUDED.description, theme_color = EXCLUDED.theme_color;`
    );
    lines.push('');

    for (const lesson of unit.lessons) {
      const lessonId = stableUuid(`lesson:0:${unit.order_index}:${lesson.order_index}`);
      const estMinutes = Math.max(5, Math.ceil(lesson.items.length * 0.8));
      lines.push(
        `INSERT INTO public.lessons (id, unit_id, order_index, title, lesson_type, xp_reward, estimated_minutes)`
      );
      lines.push(
        `VALUES (${sqlStr(lessonId)}, ${sqlStr(unitId)}, ${lesson.order_index}, ${sqlStr(lesson.title)}, 'kana', 15, ${estMinutes})`
      );
      lines.push(
        `ON CONFLICT (id) DO UPDATE SET unit_id = EXCLUDED.unit_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, xp_reward = EXCLUDED.xp_reward, estimated_minutes = EXCLUDED.estimated_minutes;`
      );

      const lessonReadings = lesson.items.map((it) => it.reading);

      lesson.items.forEach((it, idx) => {
        const orderIndex = idx + 1;
        const itemId = stableUuid(`item:0:${unit.order_index}:${lesson.order_index}:${orderIndex}`);
        const distractors = pickDistractors(it.reading, lessonReadings, allReadings, idx + lesson.order_index);
        const prompt =
          unit.order_index <= 2
            ? 'Pilih bunyi romaji yang tepat untuk huruf Hiragana ini:'
            : 'Pilih bunyi romaji yang tepat untuk huruf Katakana ini:';

        lines.push(
          `INSERT INTO public.study_items (id, lesson_id, jlpt_level, item_type, term, reading, meaning, quiz_type, quiz_prompt, correct_answer, distractors, order_index)`
        );
        lines.push(
          `VALUES (${sqlStr(itemId)}, ${sqlStr(lessonId)}, '0', 'kana', ${sqlStr(it.term)}, ${sqlStr(it.reading)}, ${sqlStr(it.meaning)}, 'multiple_choice', ${sqlStr(prompt)}, ${sqlStr(it.reading)}, ${sqlStr(JSON.stringify(distractors))}::jsonb, ${orderIndex})`
        );
        lines.push(
          `ON CONFLICT (id) DO UPDATE SET lesson_id = EXCLUDED.lesson_id, term = EXCLUDED.term, reading = EXCLUDED.reading, meaning = EXCLUDED.meaning, quiz_type = EXCLUDED.quiz_type, quiz_prompt = EXCLUDED.quiz_prompt, correct_answer = EXCLUDED.correct_answer, distractors = EXCLUDED.distractors, order_index = EXCLUDED.order_index;`
        );
      });

      lines.push('');
    }
  }

  lines.push('-- 2. Pastikan Lesson 1 Unit 1 berstatus active untuk profil pribadi');
  lines.push(
    `INSERT INTO public.user_lesson_progress (user_id, lesson_id, status)`
  );
  lines.push(
    `VALUES ('00000000-0000-0000-0000-000000000001', ${sqlStr(firstLessonId)}, 'active')`
  );
  lines.push(`ON CONFLICT (user_id, lesson_id) DO NOTHING;`);
  lines.push('');

  lines.push('-- 3. Upgrade complete_lesson agar otomatis membuka Unit berikutnya jika Lesson terakhir di Unit selesai');
  lines.push(`CREATE OR REPLACE FUNCTION public.complete_lesson(
  p_lesson_id UUID,
  p_accuracy INT DEFAULT 100
)
RETURNS JSONB AS $$
DECLARE
  v_user_id UUID := COALESCE(auth.uid(), '00000000-0000-0000-0000-000000000001'::UUID);
  v_xp_reward INT;
  v_unit_id UUID;
  v_stage_code TEXT;
  v_unit_order INT;
  v_lesson_order INT;
  v_next_lesson_id UUID;
  v_timezone TEXT;
  v_today DATE;
  v_daily_target INT;
  v_new_daily_xp INT;
  v_goal_already_met BOOLEAN;
  v_goal_met_now BOOLEAN := FALSE;
  v_curr_streak INT;
  v_longest_streak INT;
  v_last_streak_date DATE;
  v_total_xp INT;
  v_new_level INT;
BEGIN
  SELECT l.xp_reward, l.unit_id, l.order_index, u.stage_code, u.order_index
  INTO v_xp_reward, v_unit_id, v_lesson_order, v_stage_code, v_unit_order
  FROM public.lessons l
  JOIN public.units u ON u.id = l.unit_id
  WHERE l.id = p_lesson_id;

  SELECT timezone, daily_xp_target, current_streak, longest_streak, last_streak_date, total_xp
  INTO v_timezone, v_daily_target, v_curr_streak, v_longest_streak, v_last_streak_date, v_total_xp
  FROM public.users WHERE id = v_user_id;

  v_today := (NOW() AT TIME ZONE COALESCE(v_timezone, 'Asia/Jakarta'))::DATE;

  INSERT INTO public.user_lesson_progress (user_id, lesson_id, status, best_accuracy, attempts, completed_at)
  VALUES (v_user_id, p_lesson_id, 'completed', p_accuracy, 1, NOW())
  ON CONFLICT (user_id, lesson_id) DO UPDATE SET
    status = 'completed',
    best_accuracy = GREATEST(user_lesson_progress.best_accuracy, EXCLUDED.best_accuracy),
    attempts = user_lesson_progress.attempts + 1,
    completed_at = COALESCE(user_lesson_progress.completed_at, NOW()),
    updated_at = NOW();

  -- Cari lesson berikutnya di unit yang sama
  SELECT id INTO v_next_lesson_id
  FROM public.lessons
  WHERE unit_id = v_unit_id AND order_index = v_lesson_order + 1
  LIMIT 1;

  -- Jika sudah di lesson terakhir unit ini, buka lesson 1 di unit berikutnya pada stage yang sama
  IF v_next_lesson_id IS NULL THEN
    SELECT l.id INTO v_next_lesson_id
    FROM public.lessons l
    JOIN public.units u ON u.id = l.unit_id
    WHERE u.stage_code = v_stage_code
      AND u.order_index = v_unit_order + 1
      AND l.order_index = 1
    LIMIT 1;
  END IF;

  IF v_next_lesson_id IS NOT NULL THEN
    INSERT INTO public.user_lesson_progress (user_id, lesson_id, status)
    VALUES (v_user_id, v_next_lesson_id, 'active')
    ON CONFLICT (user_id, lesson_id) DO NOTHING;
  END IF;

  INSERT INTO public.user_srs_cards (user_id, study_item_id, status, next_review_at)
  SELECT v_user_id, id, 'learning', NOW()
  FROM public.study_items
  WHERE lesson_id = p_lesson_id
  ON CONFLICT (user_id, study_item_id) DO NOTHING;

  SELECT COALESCE(goal_met, FALSE) INTO v_goal_already_met
  FROM public.daily_streaks
  WHERE user_id = v_user_id AND activity_date = v_today;

  INSERT INTO public.daily_streaks (user_id, activity_date, xp_earned, xp_target, lessons_completed)
  VALUES (v_user_id, v_today, v_xp_reward, v_daily_target, 1)
  ON CONFLICT (user_id, activity_date) DO UPDATE SET
    xp_earned = daily_streaks.xp_earned + v_xp_reward,
    lessons_completed = daily_streaks.lessons_completed + 1,
    updated_at = NOW()
  RETURNING xp_earned INTO v_new_daily_xp;

  IF v_new_daily_xp >= v_daily_target AND NOT COALESCE(v_goal_already_met, FALSE) THEN
    v_goal_met_now := TRUE;
    UPDATE public.daily_streaks SET goal_met = TRUE
    WHERE user_id = v_user_id AND activity_date = v_today;

    IF v_last_streak_date = v_today - 1 THEN
      v_curr_streak := v_curr_streak + 1;
    ELSIF v_last_streak_date IS NULL OR v_last_streak_date < v_today - 1 THEN
      v_curr_streak := 1;
    END IF;

    v_longest_streak := GREATEST(v_longest_streak, v_curr_streak);
    v_last_streak_date := v_today;
  END IF;

  v_total_xp := v_total_xp + v_xp_reward;
  v_new_level := FLOOR(v_total_xp / 250) + 1;

  UPDATE public.users SET
    total_xp = v_total_xp,
    current_level = v_new_level,
    current_streak = v_curr_streak,
    longest_streak = v_longest_streak,
    last_streak_date = v_last_streak_date,
    updated_at = NOW()
  WHERE id = v_user_id;

  RETURN jsonb_build_object(
    'xp_added', v_xp_reward,
    'daily_xp', v_new_daily_xp,
    'daily_target', v_daily_target,
    'total_xp', v_total_xp,
    'current_level', v_new_level,
    'current_streak', v_curr_streak,
    'goal_met_now', v_goal_met_now
  );
END;
$$ LANGUAGE plpgsql SECURITY DEFINER SET search_path = public;`);

  lines.push('');
  lines.push('COMMIT;');
  return lines.join('\n');
}

const outPath = path.resolve(process.cwd(), 'data/sql/import-stage-0.sql');
fs.mkdirSync(path.dirname(outPath), { recursive: true });
fs.writeFileSync(outPath, buildSql(), 'utf8');

const totalLessons = STAGE_0_UNITS.reduce((acc, u) => acc + u.lessons.length, 0);
const totalItems = STAGE_0_UNITS.reduce(
  (acc, u) => acc + u.lessons.reduce((lAcc, l) => lAcc + l.items.length, 0),
  0
);
console.log(`✅ Berhasil membuat ${outPath}`);
console.log(`   Total: ${STAGE_0_UNITS.length} Unit, ${totalLessons} Lesson, ${totalItems} Study Items.`);