-- Impor Materi Buku Pelajaran (lesson_guides) untuk Tahap 0 Kana & Grammar N5–N2
-- Jalankan SETELAH migration-textbook-youtube.sql di Supabase SQL Editor.
begin;

insert into lesson_guides (id, lesson_id, summary, content_md, tips, mini_dialogue, youtube_query) values
('9d1415b4-74f6-5b4e-8dbe-22178cc57dd5', 'b9d04d09-2c5e-5f96-a005-5d91fa8d6723', 'Mempelajari 10 pola tata bahasa N2 untuk menyatakan topik pembahasan, sudut pandang, dasar acuan, penyesuaian kondisi, dan perubahan yang berjalan beriringan.', '## Gambaran Umum
Pelajaran ini membahas kelompok tata bahasa penghubung kata benda dan kata kerja yang sangat sering muncul dalam artikel berita, laporan kerja, maupun soal bacaan JLPT N2. Secara garis besar, pola-pola ini terbagi menjadi tiga fungsi utama: **menentukan topik/sudut pandang**, **menyatakan dasar atau pedoman**, dan **menggambarkan perubahan yang saling berkaitan**.

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜に関して | 〜にかんして | N + に関して（は／も）／に関する + N | Berkaitan dengan / mengenai (topik formal) |
| 〜に対して | 〜にたいして | N + に対して（は／も）／に対する + N | Terhadap (sasaran sikap) atau berbanding terbalik dengan |
| 〜にとって | 〜にとって | N + にとって（は／も）／にとっての + N | Bagi / menurut sudut pandang seseorang |
| 〜によって | 〜によって | N + によって（は）／による + N | Tergantung pada, disebabkan oleh, atau melalui cara |
| 〜をもとに | 〜をもとに | N + をもとに（して）／をもとにした + N | Berdasarkan bahan dasar atau sumber inspirasi |
| 〜に基づいて | 〜にもとづいて | N + に基づいて／に基づく + N | Berlandaskan pada data, fakta, atau aturan resmi |
| 〜に沿って | 〜にそって | N + に沿って／に沿う + N | Sesuai dengan pedoman, kebijakan, atau garis rencana |
| 〜に応じて | 〜におうじて | N + に応じて／に応じた + N | Menyesuaikan dengan kondisi, level, atau kebutuhan |
| 〜に従って | 〜にしたがって | N／V-辞書形 + に従って | Mengikuti instruksi atau seiring terjadinya perubahan |
| 〜に伴って | 〜にともなって | N／V-辞書形 + に伴って | Seiring dengan perubahan besar yang memicu perubahan lain |

## Penjelasan Penggunaan & Contoh
- **Topik, Sasaran, dan Sudut Pandang (`〜に関して`, `〜に対して`, `〜にとって`, `〜によって`)**
  - `〜に関して` lebih formal daripada `〜について` dan mencakup ruang lingkup luas.
    - 例: この問題**に関して**、もう少し詳しく調査する必要があります。(Berkaitan dengan masalah ini, kita perlu menyelidikinya lebih rinci.)
  - `〜に対して` dipakai untuk sikap terhadap objek/orang, atau perbandingan kontras dua hal.
    - 例: お客様**に対して**は、いつも丁寧な言葉遣いを心がけています。(Terhadap pelanggan, saya selalu berusaha memakai bahasa sopan.)
  - `〜にとって` selalu diikuti kalimat berisi penilaian atau perasaan (sulit, penting, berharga, dll.).
    - 例: 留学生**にとって**、漢字の勉強は一番の課題かもしれません。(Bagi pelajar asing, belajar kanji mungkin tantangan terbesar.)
  - `〜によって` serbaguna: menyatakan variasi (`国によって`), penyebab, sarana, maupun pencipta.
    - 例: 国**によって**、食事のマナーや習慣が大きく異なります。(Tergantung negaranya, tata krama makan sangat berbeda.)
- **Dasar, Pedoman, dan Penyesuaian (`〜をもとに`, `〜に基づいて`, `〜に沿って`, `〜に応じて`)**
  - `〜をもとに` dipakai ketika membuat karya/produk dari bahan atau ide awal (`この映画は実話をもとに作られた`).
  - `〜に基づいて` lebih objektif dan resmi, bertumpu pada data riset, hukum, atau fakta (`調査の結果に基づいて開発を進める`).
  - `〜に沿って` berarti bertindak lurus mengikuti garis kebijakan/rencana tanpa menyimpang (`会社の方針に沿って計画を立てた`).
  - `〜に応じて` menekankan fleksibilitas: hasilnya berubah-ubah menyesuaikan kondisi (`参加者のレベルに応じてクラスを分ける`).
- **Perubahan Seiring (`〜に従って`, `〜に伴って`)**
  - `〜に従って` bisa berarti mematuhi aturan (`指示に従う`) atau perubahan bertahap searah (`山に登るに従って気温が下がる`).
  - `〜に伴って` bernuansa formal dan sering dipakai untuk fenomena sosial/ekonomi skala besar (`人口の減少に伴って学校が閉鎖されている`).

## Perbedaan Nuansa Pola Mirip
- **`〜をもとに` vs `〜に基づいて`**: `〜をもとに` menyoroti bahan mentah atau inspirasi kreatif (film dari kisah nyata), sedangkan `〜に基づいて` menyoroti landasan objektif/resmi (keputusan berdasarkan hasil survei atau undang-undang).
- **`〜に沿って` vs `〜に応じて`**: `〜に沿って` mengikuti satu pedoman tetap (kebijakan/jadwal), sedangkan `〜に応じて` menyesuaikan secara dinamis karena kondisinya beragam (level, usia, anggaran).
- **`〜に従って` vs `〜に伴って`**: Keduanya menyatakan perubahan paralel, tetapi `〜に伴って` lebih formal dan lebih sering digunakan untuk perubahan sosial, ekonomi, atau perkembangan teknologi.', 'Kesalahan umum pemula adalah tertukar bentuk sambungan sebelum kata benda (bentuk modifikasi): ingat bahwa 〜に関して menjadi 〜に関する + N, 〜に対して menjadi 〜に対する + N, 〜にとって menjadi 〜にとっての + N, dan 〜によって menjadi 〜による + N. Selain itu, hindari memakai 〜にとって jika kalimat belakangnya hanya berupa fakta netral tanpa penilaian subjektif.', '[{"speaker":"A (Budi)","jp":"佐藤さん、新プロジェクトに関して、もう計画は決まりましたか。","reading":"さとうさん、しんプロジェクトにかんして、もうけいかくはきまりましたか。","id":"Sato-san, berkaitan dengan proyek baru, apakah rencananya sudah diputuskan?"},{"speaker":"B (Sato)","jp":"はい、アンケート調査の結果に基づいて、会社の方針に沿った案を作りました。","reading":"はい、アンケートちょうさのけっかにもとづいて、かいしゃのほうしんにそったあんをつくりました。","id":"Ya, berlandaskan hasil survei kuesioner, saya sudah membuat rancangan yang sesuai dengan kebijakan perusahaan."},{"speaker":"A (Budi)","jp":"素晴らしいですね。顧客の要望に応じて内容を調整できると、現場にとっても助かります。","reading":"すばらしいですね。こきゃくのようぼうにおうじてないようをちょうせいできると、げんばにとってもたすかります。","id":"Luar biasa. Jika isinya bisa disesuaikan dengan permintaan pelanggan, bagi tim lapangan pun itu sangat membantu."},{"speaker":"B (Sato)","jp":"そうですね。事業の拡大に伴って課題も増えるので、柔軟に対応していきましょう。","reading":"そうですね。じぎょうのかくだいにともなってかだいもふえるので、じゅうなんにたいおうしていきましょう。","id":"Betul sekali. Seiring dengan perluasan bisnis tantangannya juga bertambah, jadi mari kita tangani dengan fleksibel."}]'::jsonb, 'JLPT N2 tata bahasa に関して に対して にとって に基づいて に伴って bahasa indonesia'),
('186a59c0-1114-5368-a5b5-05e1c27c6ac1', '4ff0f0c4-170a-50a5-8a1a-bf06b5d856a5', 'Mempelajari 10 pola tata bahasa N2 untuk menyatakan perubahan bertahap, rentang waktu/wilayah, fokus utama, contoh representatif, dan penegasan tambahan (''tidak hanya A, tetapi juga B'').', '## Gambaran Umum
Pelajaran ini mengelompokkan pola N2 yang sering muncul dalam esai, presentasi, dan berita untuk menjelaskan **proses perubahan dan cakupan ruang/waktu**, **penyebutan contoh utama**, serta **penekanan bertingkat** dari hal yang biasa hingga hal yang lebih mengejutkan.

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜につれて | 〜につれて | V-辞書形／N + につれて | Semakin A berubah, semakin pula B berubah |
| 〜を通じて／を通して | 〜をつうじて／をとおして | N + を通じて／を通して | Melalui perantara atau sepanjang periode waktu |
| 〜にかけて | 〜にかけて | N1 + から + N2 + にかけて | Mulai dari titik N1 hingga N2 secara bersambung |
| 〜にわたって | 〜にわたって | N + にわたって／にわたる + N | Meliputi seluruh rentang waktu, luas, atau jumlah |
| 〜を中心に | 〜をちゅうしんに | N + を中心に（して）／を中心とした + N | Berpusat pada / terutama di kalangan |
| 〜をはじめ | 〜をはじめ | N + をはじめ（として）／をはじめとする + N | Dimulai dari (sebagai contoh paling utama) |
| 〜はもちろん | 〜はもちろん | N + はもちろん（のこと） | Tentu saja A, dan juga B |
| 〜はもとより | 〜はもとより | N + はもとより | Sudah pasti A, apalagi juga B (lebih formal) |
| 〜ばかりか | 〜ばかりか | Bentuk biasa (N/Na-だ→な/である) + ばかりか | Tidak hanya A, bahkan B juga |
| 〜のみならず | 〜のみならず | Bentuk biasa (N/Na-だ→なし/である) + のみならず | Bukan hanya A, melainkan juga B (ragam tulis) |

## Penjelasan Penggunaan & Contoh
- **Perubahan, Perantara, dan Rentang (`〜につれて`, `〜を通じて／を通して`, `〜にかけて`, `〜にわたって`)**
  - `〜につれて` menggambarkan dua perubahan alami yang searah dan bertahap.
    - 例: 年をとる**につれて**、昔のことをよく思い出すようになった。(Semakin bertambah usia, saya makin sering teringat masa lalu.)
  - `〜を通じて／を通して` memiliki dua arti: lewat media/perantara (`インターネットを通じて`) dan sepanjang rentang waktu (`一年を通して`).
  - `〜にかけて` menandai bentangan waktu atau wilayah yang batas akhirnya agak lentur (`昨夜から今朝にかけて雨が降った`).
  - `〜にわたって` menekankan betapa panjang atau luasnya skala waktu/area (`会議は五時間にわたって行われた`).
- **Pusat & Contoh Utama (`〜を中心に`, `〜をはじめ`)**
  - `〜を中心に` menunjukkan inti dari suatu aktivitas atau kelompok (`若い世代を中心に人気を集めている`).
  - `〜をはじめ` menyebut satu contoh paling ikonik lalu diikuti hal serupa lainnya (`富士山をはじめ美しい観光地がたくさんある`).
- **Penegasan Tambahan (`〜はもちろん`, `〜はもとより`, `〜ばかりか`, `〜のみならず`)**
  - `〜はもちろん` dan `〜はもとより` menyatakan bahwa hal pertama sudah jelas berlaku, apalagi hal kedua.
    - 例: このレストランは味**はもとより**、サービスの良さでも評判だ。(Restoran ini sudah pasti terkenal karena rasanya, apalagi kualitas pelayanannya.)
  - `〜ばかりか` menonjolkan keterkejutan pada klausa kedua (sering disertai partikel `まで` atau `も`).
    - 例: 彼は遅刻した**ばかりか**、大切な資料まで忘れてしまった。(Dia tidak hanya terlambat, bahkan melupakan dokumen penting.)
  - `〜のみならず` adalah bentuk formal/tulisan dari `〜だけでなく` (`医療分野のみならず日常生活にも応用されている`).

## Perbedaan Nuansa Pola Mirip
- **`〜にかけて` vs `〜にわたって`**: `〜にかけて` fokus pada rentang dari titik A ke titik B (`春から夏にかけて`), sedangkan `〜にわたって` fokus pada total durasi atau cakupan yang luas (`三日間にわたって`, `全国にわたって`).
- **`〜はもちろん` vs `〜はもとより`**: Keduanya memiliki fungsi identik, tetapi `〜はもとより` jauh lebih formal dan sering muncul dalam pidato resmi atau teks ulasan.
- **`〜ばかりか` vs `〜のみならず`**: `〜ばかりか` membawa nuansa kaget/ekstrem (sering dipakai untuk hal negatif maupun positif yang mencolok), sedangkan `〜のみならず` bersifat netral, objektif, dan sangat khas bahasa tulisan akademis/berita.', 'Perhatikan sambungan kata benda dan kata sifat-na pada 〜ばかりか dan 〜のみならず: jangan menempelkan だ secara langsung sebelum pola tersebut. Untuk 〜ばかりか, gunakan bentuk である atau hilangkan だ (atau な untuk kata sifat-na), sedangkan untuk 〜のみならず, kata benda langsung disambung tanpa だ (mis. 医療分野のみならず).', '[{"speaker":"A (Budi)","jp":"この地域は一年を通して観光客が多いですね。","reading":"このちいきはいちねんをとおしてかんこうきゃくがおおいですね。","id":"Daerah ini banyak wisatawannya sepanjang tahun, ya."},{"speaker":"B (Sato)","jp":"ええ、特に春から夏にかけては、国内外から多くの人が訪れます。歴史的な建物はもちろん、自然の美しさも人気なんです。","reading":"ええ、とくにはるからなつにかけては、こくないがいからおおくのひとがおとずれます。れきしてきなたてものはもちろん、しぜんのうつくしさもにんきなんです。","id":"Ya, terutama mulai musim semi hingga musim panas, banyak orang berkunjung dari dalam dan luar negeri. Bangunan bersejarahnya tentu saja populer, keindahan alamnya juga."},{"speaker":"A (Budi)","jp":"SNSを通じて情報が広がったおかげでしょうか。若い世代を中心に話題になっていますよね。","reading":"エスエヌエスをつうじてじょうほうがひろがったおかげでしょうか。わかいせだいをちゅうしんにわだいになっていますよね。","id":"Apakah berkat informasi yang menyebar melalui media sosial? Ini jadi topik hangat terutama di kalangan generasi muda, kan."},{"speaker":"B (Sato)","jp":"はい。今月は一週間にわたってお祭りも開かれるので、地元のみならず全国から注目されています。","reading":"はい。こんげつはいっしゅうかんにわたっておまつりもひらかれるので、じもとのみならずぜんこくからちゅうもくされています。","id":"Betul. Bulan ini festival juga akan diadakan selama satu minggu penuh, jadi bukan hanya di daerah lokal, melainkan juga menarik perhatian seluruh negeri."}]'::jsonb, 'JLPT N2 tata bahasa につれて にかけて にわたって をはじめ ばかりか のみならず bahasa indonesia'),
('7b04d3b8-c6f3-5bd8-abc8-ef94e73bb3e5', 'a9fa2a43-00eb-5556-9e9b-6f4678b6ab0c', 'Mempelajari 10 pola tata bahasa N2 untuk menyatakan cakupan tanpa batas, penumpukan keadaan, penyangkalan ekstrem (''jangankan...''), pengabaian syarat, dan pertentangan (''meskipun'').', '## Gambaran Umum
Pelajaran ini membahas dua poros besar tata bahasa N2: **penambahan & penekanan tingkat** (tidak terbatas, ditambah lagi, jangankan) serta **ketidaktergantungan & konsesi** (tanpa memandang syarat, meskipun demikian tetap terjadi).

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜に限らず | 〜にかぎらず | N + に限らず | Tidak terbatas hanya pada N |
| 〜に加えて | 〜にくわえて | N + に加えて | Ditambah lagi dengan N |
| 〜上に | 〜うえに | Bentuk biasa (N-の／Na-な) + 上に | Sudah begitu, masih ditambah lagi |
| 〜どころか | 〜どころか | Bentuk biasa (N/Na-だ→なし) + どころか | Jangankan A, malah sebaliknya / jauh lebih ekstrem |
| 〜はおろか | 〜はおろか | N + はおろか | Jangankan hal tinggi, hal dasar pun tidak |
| 〜を問わず | 〜をとわず | N + を問わず | Tanpa memandang / tanpa membedakan N |
| 〜にかかわらず | 〜にかかわらず | N／V-辞書形・V-ない + にかかわらず | Terlepas dari kondisi apa pun |
| 〜にもかかわらず | 〜にもかかわらず | Bentuk biasa (N/Na-だ→なし/である) + にもかかわらず | Meskipun demikian, tetap saja terjadi (formal) |
| 〜ものの | 〜ものの | Bentuk biasa (N-である／Na-な) + ものの | Walaupun memang begitu, namun kenyataannya... |
| 〜つつも | 〜つつも | V-ます (tanpa ます) + つつも | Meski menyadari dalam hati, tetap saja melakukan |

## Penjelasan Penggunaan & Contoh
- **Perluasan & Penambahan (`〜に限らず`, `〜に加えて`, `〜上に`)**
  - `〜に限らず` memperluas subjek atau ruang lingkup (`子供に限らず、お年寄りにも人気がある`).
  - `〜に加えて` menambahkan satu faktor kata benda di atas faktor lain (`強風に加えて、大雨の警報も出されている`).
  - `〜上に` menumpuk dua sifat/keadaan yang searah—sama-sama positif atau sama-sama negatif (`駅から近い上に、家賃も安い`).
- **Penyangkalan Ekstrem (`〜どころか`, `〜はおろか`)**
  - `〜どころか` membantah keras kondisi awal lalu memunculkan kenyataan yang berlawanan atau jauh lebih parah.
    - 例: 休日はゆっくり休む**どころか**、仕事で余計に忙しかった。(Di hari libur, jangankan istirahat santai, malah makin sibuk karena kerjaan.)
  - `〜はおろか` menekankan bahwa hal yang jauh lebih mudah/dasar saja tidak tercapai.
    - 例: 忙しすぎて、海外旅行**はおろか**国内旅行にも行けない。(Terlalu sibuk, jangankan wisata ke luar negeri, wisata dalam negeri pun tak bisa.)
- **Tanpa Syarat & Pertentangan (`〜を問わず`, `〜にかかわらず`, `〜にもかかわらず`, `〜ものの`, `〜つつも`)**
  - `〜を問わず` dipakai bersama kata benda kategori umum seperti usia, gender, pengalaman, cuaca (`年齢や性別を問わず参加できる`).
  - `〜にかかわらず` berarti hasil tidak dipengaruhi kondisi (`天候にかかわらず開催します`).
  - `〜にもかかわらず` menyatakan kontras kuat yang di luar dugaan (`何度も注意したにもかかわらず、また同じミスをした`).
  - `〜ものの` mengakui fakta pertama tetapi hasil setelahnya tidak sesuai harapan (`パソコンを買ったものの、使い方が分からない`).
  - `〜つつも` menunjukkan konflik batin antara akal sehat dan kebiasaan (`体に悪いと知りつつも、夜遅くにラーメンを食べてしまう`).

## Perbedaan Nuansa Pola Mirip
- **`〜にかかわらず` vs `〜にもかかわらず`**: Hati-hati! Hanya berbeda satu huruf `も`, tetapi artinya berlawanan fungsi. `〜にかかわらず` berarti **terlepas dari / tanpa memandang** (tidak peduli kondisinya A atau B, hasilnya sama), sedangkan `〜にもかかわらず` berarti **meskipun** (kondisi A sudah terjadi, tetapi hasilnya berlawanan).
- **`〜どころか` vs `〜はおろか`**: `〜どころか` bisa diikuti kata kerja/sifat dan sering menunjukkan arah yang bertolak belakang (dikira istirahat, malah sibuk). `〜はおろか` hanya menempel pada kata benda dan selalu bergerak dari level tinggi ke level dasar yang sama-sama negatif.
- **`〜ものの` vs `〜つつも`**: `〜ものの` dipakai untuk fakta objektif yang hasilnya kurang memuaskan, sedangkan `〜つつも` khusus untuk pertentangan perasaan/kesadaran di dalam diri sendiri (sering dengan kata kerja `知る`, `思う`, `分かる`).', 'Jangan pernah tertukar antara 〜にかかわらず (''terlepas dari'') dan 〜にもかかわらず (''meskipun'') saat mengerjakan soal JLPT N2. Cara mudah mengingatnya: jika ada も di tengah (〜にもかかわらず), anggap seperti ても (''meskipun''). Selain itu, 〜上に hanya boleh menggabungkan dua hal yang bernuansa searah (baik + baik, atau buruk + buruk).', '[{"speaker":"A (Budi)","jp":"今度のボランティア活動は、経験の有無にかかわらず参加できるそうですね。","reading":"こんどのボランティアかつどうは、けいけんのうむにかかわらずさんかできるそうですね。","id":"Kabarnya kegiatan sukarela kali ini bisa diikuti terlepas dari ada tidaknya pengalaman, ya."},{"speaker":"B (Sato)","jp":"はい、年齢や性別を問わず募集しています。学生に限らず、社会人の方もたくさん応募しているんですよ。","reading":"はい、ねんれいやせいべつをとわずぼしゅうしています。がくせいにかぎらず、しゃかいじんのかたもたくさんおうぼしているんですよ。","id":"Betul, pendaftarannya dibuka tanpa memandang usia maupun jenis kelamin. Tidak terbatas pada mahasiswa, banyak juga pekerja yang mendaftar."},{"speaker":"A (Budi)","jp":"僕も応募したものの、最近仕事が忙しくて、休むどころか毎日残業なんです。","reading":"ぼくもおうぼしたものの、さいきんしごとがいそがしくて、やすむどころかまいにちざんぎょうなんです。","id":"Saya juga sudah mendaftar sih, tetapi belakangan kerjaan sibuk sekali; jangankan istirahat, setiap hari malah lembur."},{"speaker":"B (Sato)","jp":"大変ですね。体に悪いと知りつつも無理をしてしまいがちですが、当日までしっかり体調を整えてくださいね。","reading":"たいへんですね。からだにわるいとしりつつもむりをしてしまいがちですが、とうじつまでしっかりたいちょうをととのえてくださいね。","id":"Berat sekali, ya. Meski tahu buruk bagi tubuh kita memang sering memaksakan diri, tetapi jaga kondisi kesehatan Anda baik-baik sampai hari H, ya."}]'::jsonb, 'JLPT N2 tata bahasa どころか はおろか にかかわらず にもかかわらず ものの つつも bahasa indonesia'),
('fdc16550-342b-5211-8c2f-0b3319e69cf8', '08c3a41e-3fb6-55c4-825f-38a7a8cb8cde', 'Mempelajari 10 pola tata bahasa N2 untuk menyatakan perbandingan dua sisi, kontras terhadap standar/dugaan, kritikan, serta pembatasan pernyataan.', '## Gambaran Umum
Pelajaran ini berfokus pada berbagai cara mengungkapkan **pertentangan dan perbandingan** dengan nuansa yang sangat spesifik: mulai dari kagum (`〜ながらも`), membandingkan dua sisi (`〜一方で`, `〜反面`), membandingkan dengan standar (`〜わりに`, `〜にしては`), menyindir (`〜くせに`), hingga meluruskan kesalahpahaman (`〜といっても`, `〜からといって`).

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜ながらも | 〜ながらも | V-ます (tanpa ます)／A-い／Na／N + ながらも | Meskipun dalam kondisi tertentu, tetap... |
| 〜一方で | 〜いっぽうで | Bentuk biasa (N-の／Na-な) + 一方で | Di satu sisi A, di sisi lain B |
| 〜反面 | 〜はんめん | Bentuk biasa (N-の／Na-な) + 反面 | Di sisi sebaliknya (dua sisi bertolak belakang pada 1 hal) |
| 〜に反して | 〜にはんして | N + に反して／に反する + N | Bertentangan dengan dugaan, harapan, atau aturan |
| 〜わりに | 〜わりに | Bentuk biasa (N-の／Na-な) + わりに（は） | Dibandingkan ukurannya, ternyata di luar dugaan |
| 〜にしては | 〜にしては | N／Bentuk biasa + にしては | Untuk ukuran standar tertentu, ternyata... |
| 〜くせに | 〜くせに | Bentuk biasa (N-の／Na-な) + くせに | Padahal begitu, tetapi malah... (nada kritik/kesal) |
| 〜といっても | 〜といっても | Bentuk biasa + といっても | Walaupun disebut begitu, sebenarnya biasa saja |
| 〜からといって | 〜からといって | Bentuk biasa + からといって | Meskipun beralasan begitu, bukan berarti... |
| 〜とはいえ | 〜とはいえ | Bentuk biasa (N/Na-だ→なし/である) + とはいえ | Meskipun diakui demikian, tetap saja... (formal) |

## Penjelasan Penggunaan & Contoh
- **Dua Sisi & Pertentangan Formal (`〜ながらも`, `〜一方で`, `〜反面`, `〜に反して`, `〜とはいえ`)**
  - `〜ながらも` sering bernuansa kekaguman atau pengakuan lembut (`中学生ながらも大人顔負けの知識がある`).
  - `〜一方で` membandingkan dua hal berbeda atau dua aspek pada satu hal (`都市部では人口が増えている一方で、過疎化が進む地域も多い`).
  - `〜反面` khusus menyoroti sisi positif dan sisi negatif pada **satu objek yang sama** (`スマホは便利な反面、目が疲れる`).
  - `〜に反して` dipasangkan dengan kata benda seperti `予想`, `期待`, `天気予報`, `ルール` (`天気予報に反して晴れた`).
  - `〜とはいえ` mengakui kenyataan pertama secara formal lalu memberi kenyataan yang berlawanan (`春になったとはいえ、朝晩はまだ寒い`).
- **Perbandingan terhadap Standar (`〜わりに`, `〜にしては`, `〜くせに`)**
  - `〜わりに` menyoroti ketidakseimbangan antara harga/usaha/usia dengan hasil (`値段が安いわりに、料理の質が高い`).
  - `〜にしては` membandingkan hasil dengan standar umum kategori tersebut (`初めて作ったにしては、プロ並みの出来栄えだ`).
  - `〜くせに` dipakai hanya untuk mengkritik atau menyindir orang lain (tidak dipakai untuk diri sendiri secara netral atau untuk cuaca/benda).
    - 例: 自分も間違えた**くせに**、人のミスばかり責めている。(Padahal dirinya sendiri juga salah, malah terus menyalahkan orang lain.)
- **Meluruskan Kesalahpahaman (`〜といっても`, `〜からといって`)**
  - `〜といっても` menurunkan ekspektasi pendengar (`料理ができるといっても、簡単なパスタを作る程度です`).
  - `〜からといって` hampir selalu ditutup dengan bentuk negatif seperti `〜とは限らない`, `〜わけではない` (`高いからといって、品質が良いとは限らない`).

## Perbedaan Nuansa Pola Mirip
- **`〜わりに` vs `〜にしては`**: Keduanya menyatakan hasil di luar standar. `〜わりに` menekankan **rasio/perbandingan derajat** (bisa dengan kata sifat seperti `安いわりに`), sedangkan `〜にしては` menekankan **kategori/identitas standar** (`プロにしては`, `初めてにしては`) dan tidak bisa langsung menempel pada kata sifat biasa seperti `安いにしては`.
- **`〜一方で` vs `〜反面`**: `〜一方で` bisa membandingkan dua subjek berbeda (kota vs desa), sedangkan `〜反面` harus membicarakan **dua sisi berlawanan dari satu subjek yang sama** (kelebihan vs kekurangan smartphone).
- **`〜くせに` vs `〜のに`**: `〜くせに` jauh lebih tajam, penuh sindiran/emosi kesal, dan subjek klausa depan-belakang harus sama (orang yang dikritik).', 'Saat melihat pola 〜からといって di soal JLPT N2, segera cari penutup kalimat yang mengandung penyangkalan seperti 〜とは限らない (''belum tentu''), 〜わけではない (''bukan berarti''), atau 〜べきではない (''seharusnya tidak''). Untuk 〜くせに, ingat jangan pernah menggunakannya kepada atasan atau dalam situasi sopan karena nadanya sangat menyindir.', '[{"speaker":"A (Budi)","jp":"佐藤さん、新しくできたイタリアンレストラン、値段が安いわりに料理が本格的でしたよ。","reading":"さとうさん、あたらしくできたイタリアンレストラン、ねだんがやすいわりにりょうりがほんかくてきでしたよ。","id":"Sato-san, restoran Italia yang baru buka itu, dibandingkan harganya yang murah, masakannya sangat autentik lho."},{"speaker":"B (Sato)","jp":"本当ですか？高いからといって美味しいとは限らないですものね。私も今度行ってみます。","reading":"ほんとうですか？たかいからといっておいしいとはかぎらないですものね。わたしもこんどいってみます。","id":"Benarkah? Memang sih, meskipun mahal bukan berarti selalu enak. Lain kali saya juga akan coba ke sana."},{"speaker":"A (Budi)","jp":"ただ、安くて人気がある反面、週末はかなり混むみたいです。","reading":"ただ、やすくてにんきがあるはんめん、しゅうまつはかなりこむみたいです。","id":"Hanya saja, di balik murahnya dan popularitasnya, kabarnya akhir pekan cukup ramai."},{"speaker":"B (Sato)","jp":"なるほど。開店したばかりにしてはすごい評判ですね。平日の夜を狙って予約してみます。","reading":"なるほど。かいてんしたばかりにしてはすごいひょうばんですね。へいじつのよるをねらってよやくしてみます。","id":"Begitu ya. Untuk ukuran toko yang baru saja buka, reputasinya luar biasa. Saya akan coba reservasi di malam hari kerja saja."}]'::jsonb, 'JLPT N2 tata bahasa 一方で 反面 わりに にしては くせに からといって bahasa indonesia'),
('b344e8bf-e480-5720-b5fd-d4f3d3b64266', '63958b8f-1017-5cd6-a2d1-8c95c4df0f56', 'Mempelajari 10 pola tata bahasa N2 seputar keluarga 〜わけ, keharusan/keterpaksaan (〜ざるを得ない, 〜べきだ), dan keyakinan kuat (〜に違いない, 〜に決まっている).', '## Gambaran Umum
Pelajaran ini sangat krusial di JLPT N2 karena merangkum seluruh **keluarga pola `〜わけ`** (kesimpulan, penyangkalan parsial, kemustahilan, larangan/keharusan sosial) bersama pola **kewajiban** dan **keyakinan kuat**. Memahami perbedaan tipis di antara pola-pola ini akan sangat membantu dalam soal *bunpou* dan *dokkai*.

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜わけだ | 〜わけだ | Bentuk biasa (N-の／Na-な) + わけだ | Pantas saja / kesimpulannya memang begitu |
| 〜わけではない | 〜わけではない | Bentuk biasa (N-の／Na-な) + わけではない | Bukan berarti sepenuhnya demikian |
| 〜わけがない | 〜わけがない | Bentuk biasa (N-の／Na-な) + わけがない | Mustahil sekali hal itu terjadi |
| 〜わけにはいかない | 〜わけにはいかない | V-辞書形 + わけにはいかない | Tidak boleh / tidak mungkin dilakukan (alasan sosial/moral) |
| 〜ないわけにはいかない | 〜ないわけにはいかない | V-ない + わけにはいかない | Tidak bisa tidak melakukan (harus dilakukan) |
| 〜ざるを得ない | 〜ざるをえない | V-ない (tanpa ない) + ざるを得ない（する→せざるを得ない） | Terpaksa harus melakukan meski enggan |
| 〜べきだ | 〜べきだ | V-辞書形 + べきだ（する→するべき／すべき） | Seharusnya dilakukan (kewajiban/nasihat tegas) |
| 〜べきではない | 〜べきではない | V-辞書形 + べきではない | Seharusnya tidak dilakukan |
| 〜に違いない | 〜にちがいない | Bentuk biasa (N/Na-だ→なし) + に違いない | Pasti tanpa keraguan lagi |
| 〜に決まっている | 〜にきまっている | Bentuk biasa (N/Na-だ→なし) + に決まっている | Sudah pasti tentu begitu (subjektif/lisan) |

## Penjelasan Penggunaan & Contoh
- **Keluarga `〜わけ` (`〜わけだ`, `〜わけではない`, `〜わけがない`, `〜わけにはいかない`, `〜ないわけにはいかない`)**
  - `〜わけだ` mengungkapkan rasa paham yang logis setelah tahu sebabnya (`十年住んでいたのだから、上手なわけだ`).
  - `〜わけではない` melunakkan penyangkalan agar tidak dianggap 100% (`甘いものが嫌いなわけではないが、控えている`).
  - `〜わけがない` menyangkal dengan sangat tegas karena tidak masuk akal (`真面目な彼が約束を忘れるわけがない`).
  - `〜わけにはいかない` menyatakan secara fisik bisa, tetapi secara moral/situasi tidak boleh (`明日は試験なので、夜更かしするわけにはいかない`).
  - `〜ないわけにはいかない` adalah kebalikannya: karena tuntutan sosial/perasaan, mau tidak mau harus dilakukan (`上司に頼まれたので、引き受けないわけにはいかない`).
- **Keterpaksaan & Kewajiban (`〜ざるを得ない`, `〜べきだ`, `〜べきではない`)**
  - `〜ざるを得ない` menekankan tidak ada pilihan lain sehingga terpaksa dilakukan, bernuansa formal (`予算不足のため計画を中止せざるを得ない`).
  - `〜べきだ` / `〜べきではない` menyatakan kewajiban moral atau nasihat umum yang kuat (`約束の時間は守るべきだ`, `噂話だけで判断するべきではない`).
- **Keyakinan Kuat (`〜に違いない`, `〜に決まっている`)**
  - `〜に違いない` menyatakan dugaan dengan tingkat keyakinan sangat tinggi berdasarkan bukti (`鍵がないから、鞄に入れたに違いない`).
  - `〜に決まっている` lebih subjektif, emosional, dan sering dipakai dalam percakapan sehari-hari (`毎日練習しているから、勝つに決まっている`).

## Perbedaan Nuansa Pola Mirip
- **`〜わけではない` vs `〜わけがない`**: Jangan tertukar! `〜わけではない` artinya **bukan berarti (100% begitu)** — penyangkalan lembut/parsial. `〜わけがない` artinya **mustahil / tidak mungkin** — penyangkalan mutlak 0%.
- **`〜ないわけにはいかない` vs `〜ざるを得ない`**: Keduanya berarti ''harus/terpaksa melakukan''. `〜ないわけにはいかない` lebih sering disebabkan oleh rasa tanggung jawab atau etika sosial (misal diminta atasan/diundang teman), sedangkan `〜ざるを得ない` lebih formal dan menonjolkan keterpaksaan objektif karena jalan buntu (misal membatalkan proyek karena dana habis).
- **`〜に違いない` vs `〜に決まっている`**: `〜に違いない` cocok di tulisan maupun percakapan dengan dasar logika, sedangkan `〜に決まっている` terasa lebih kuat unsur keyakinan pribadi (''sudah pasti dong!'').', 'Perhatikan bentuk khusus kata kerja する pada dua pola di pelajaran ini: untuk 〜ざるを得ない, する berubah menjadi せざるを得ない (bukan しざるを得ない); sedangkan untuk 〜べきだ, boleh memakai するべきだ maupun すべきだ. Pastikan juga tidak salah membedakan 〜わけではない (bukan berarti) dengan 〜わけがない (mustahil).', '[{"speaker":"A (Budi)","jp":"佐藤さん、今週末の飲み会、参加できますか。","reading":"さとうさん、こんしゅうまつののみかい、さんかできますか。","id":"Sato-san, apakah Anda bisa ikut acara minum-minum akhir pekan ini?"},{"speaker":"B (Sato)","jp":"行きたくないわけではないんですが、月曜日に大事な発表があるので、夜更かしするわけにはいかないんです。","reading":"いきたくないわけではないんですが、げつようびにだいじなはっぴょうがあるので、よふかしするわけにはいかないんです。","id":"Bukan berarti tidak mau pergi sih, tetapi karena hari Senin ada presentasi penting, saya tidak boleh begadang."},{"speaker":"A (Budi)","jp":"そうでしたか。それは準備を優先するべきですね。今回の飲み会は欠席せざるを得ないですね。","reading":"そうでしたか。それはじゅんびをゆうせんするべきですね。こんかいのみかいはけっせきせざるをえないですね。","id":"Begitu ya. Kalau begitu seharusnya memang memprioritaskan persiapan. Mau tidak mau kali ini terpaksa absen ya."},{"speaker":"B (Sato)","jp":"はい。でもブディさんなら発表を応援してくれるに違いないと思って安心しました。","reading":"はい。でもブディさんならはっぴょうをおうえんしてくれるにちがいないとおもってあんしんしました。","id":"Ya. Tetapi saya lega karena yakin Budi-san pasti akan mendukung presentasi saya."}]'::jsonb, 'JLPT N2 tata bahasa わけだ わけではない わけがない わけにはいかない ざるを得ない べきだ bahasa indonesia'),
('d85ab3a1-2a56-55c0-81ed-6e669990b1af', 'bad1f00b-7bb0-5ad4-9e59-6d28cefd6013', 'Mempelajari 10 pola tata bahasa N2 untuk menyatakan keyakinan resmi, kemungkinan/risiko, penolakan sopan bisnis, kemustahilan, serta penegasan batas (''hanya sekadar'', ''tidak lain adalah'').', '## Gambaran Umum
Pelajaran ini melengkapi ekspresi **kemungkinan, risiko, dan penegasan** di level N2. Banyak pola di sini yang langsung terpakai dalam bahasa bisnis Jepang (seperti `〜かねます` untuk menolak permintaan pelanggan dengan halus) dan berita resmi (`〜恐れがある`, `〜に相違ない`).

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜に相違ない | 〜にそういない | Bentuk biasa (N/Na-だ→なし) + に相違ない | Tidak diragukan lagi pasti benar (resmi) |
| 〜かねない | 〜かねない | V-ます (tanpa ます) + かねない | Ada risiko / kemungkinan buruk terjadi |
| 〜かねる | 〜かねる | V-ます (tanpa ます) + かねる | Sulit / berat hati untuk melakukan (penolakan sopan) |
| 〜得る | 〜うる／える | V-ます (tanpa ます) + 得る（うる／える） | Ada kemungkinan dapat terjadi (formal) |
| 〜得ない | 〜えない | V-ます (tanpa ます) + 得ない（えない） | Sama sekali tidak mungkin terjadi |
| 〜っこない | 〜っこない | V-ます (tanpa ます) + っこない | Mustahil bisa terjadi (kasual/lisan) |
| 〜恐れがある | 〜おそれがある | V-辞書形／N-の + 恐れがある | Ada kekhawatiran / risiko akan terjadi (resmi) |
| 〜にすぎない | 〜にすぎない | N／Bentuk biasa (Na-な/である) + にすぎない | Hanyalah sekadar itu, tidak lebih |
| 〜にほかならない | 〜にほかならない | N + にほかならない／Bentuk biasa + からにほかならない | Tidak lain dan tidak bukan adalah |
| 〜どころではない | 〜どころではない | N／V-辞書形 + どころではない | Bukan waktunya / tidak sempat untuk |

## Penjelasan Penggunaan & Contoh
- **Keyakinan & Kemungkinan (`〜に相違ない`, `〜得る`, `〜得ない`, `〜っこない`)**
  - `〜に相違ない` adalah versi lebih formal dan tertulis dari `〜に違いない` (`本人が書いたものに相違ない`).
  - `〜得る` (dibaca *uru* atau *eru*) menyatakan kemungkinan objektif (`ミスは誰にでも起こり得る`), sedangkan bentuk negatifnya selalu dibaca *enai* (`〜得ない`: `そんなミスはあり得ない`).
  - `〜っこない` adalah ekspresi lisan kasual untuk menyatakan sesuatu mustahil (`こんなに難しいパズル、一日で解けっこないよ`).
- **Risiko & Penolakan Sopan (`〜かねない`, `〜かねる`, `〜恐れがある`)**
  - `〜かねない` selalu dipakai untuk **dampak negatif** yang dikhawatirkan bisa terjadi (`不注意な運転をしていたら、大事故を起こしかねない`).
  - `〜かねる` sering muncul dalam bentuk `〜かねます` untuk menolak secara halus dalam bisnis (`そのご要望にはお応えしかねます`).
  - `〜恐れがある` sangat sering muncul dalam prakiraan cuaca dan peringatan berita (`川が氾濫する恐れがある`).
- **Penegasan Batas & Situasi Mendesak (`〜にすぎない`, `〜にほかならない`, `〜どころではない`)**
  - `〜にすぎない` mengecilkan nilai atau kadar sesuatu (`ほんの少し手伝ったにすぎない`).
  - `〜にほかならない` menegaskan satu-satunya penyebab atau hakikat secara kuat (`優勝できたのは、厳しい練習の成果にほかならない`).
  - `〜どころではない` menggambarkan kondisi yang terlalu sibuk atau darurat (`締め切りが迫っていて、昼ご飯を食べるどころではない`).

## Perbedaan Nuansa Pola Mirip
- **`〜かねる` vs `〜かねない`**: Ini pasangan jebakan klasik JLPT N2! Meski bentuknya tampak seperti positif-negatif, artinya sangat berbeda. `〜かねる` = **sulit/tidak sanggup melakukan** (sopan), sedangkan `〜かねない` = **ada risiko/bisa-bisa terjadi hal buruk**.
- **`〜かねない` vs `〜恐れがある`**: `〜かねない` menempel pada kata kerja (V-ます) dan menyoroti risiko akibat tindakan/sikap tertentu, sedangkan `〜恐れがある` lebih objektif dan resmi (bisa menempel pada V-辞書形 atau N-の) seperti pengumuman bencana atau laporan medis.
- **`〜得ない` vs `〜っこない`**: Keduanya berarti ''mustahil'', tetapi `〜得ない` objektif dan formal (cocok di tulisan), sedangkan `〜っこない` sangat kasual dan subjektif (hanya untuk percakapan akrab).', 'Hafalkan pasangan 〜かねる (''sulit melakukan / mohon maaf tidak bisa'') dan 〜かねない (''bisa-bisa menimbulkan risiko buruk'') sebagai dua pola yang terpisah agar tidak terkecoh oleh akhiran ない. Ingat juga bahwa 得る saat berbentuk negatif (得ない) hanya boleh dibaca えない (tidak pernah うない).', '[{"speaker":"A (Budi)","jp":"佐藤さん、締め切りが明日なのにデータにエラーが見つかりました。今夜は帰るどころではないですね。","reading":"さとうさん、しめきりがあしたなのにデータにエラーがみつかりました。こんやはかえるどころではないですね。","id":"Sato-san, padahal tenggatnya besok, tetapi ditemukan galat pada data. Malam ini bukan waktunya untuk pulang, ya."},{"speaker":"B (Sato)","jp":"大変ですね。このまま提出したら、クライアントの信頼を失いかねないので、今すぐ修正しましょう。","reading":"たいへんですね。このままていしゅつしたら、クライアントのしんらいをうしないかねないので、いますぐしゅうせいしましょう。","id":"Gawat ya. Kalau diserahkan begitu saja ada risiko kehilangan kepercayaan klien, jadi mari segera kita perbaiki."},{"speaker":"A (Budi)","jp":"ただ、取引先から納期を早めてほしいとも言われているのですが、それはお応えしかねますよね。","reading":"ただ、とりひきさきからのうきをはやめてほしいともいわれているのですが、それはおこたえしかねますよね。","id":"Hanya saja, pihak mitra juga meminta jadwal pengiriman dipercepat, tetapi permintaan itu sulit kita penuhi, kan."},{"speaker":"B (Sato)","jp":"ええ、物理的にあり得ないスケジュールですから、事情を丁寧に説明しましょう。ミスは誰にでも起こり得ますし、落ち着いて対応すれば大丈夫です。","reading":"ええ、ぶつりてきにありえないスケジュールですから、じじょうをていねいにせつめいしましょう。ミスはだれにでもおこりえますし、おちついてたいおうすればだいじょうぶです。","id":"Ya, karena jadwal itu secara fisik mustahil, mari kita jelaskan situasinya dengan sopan. Kesalahan bisa terjadi pada siapa saja, jadi asal ditangani dengan tenang pasti beres."}]'::jsonb, 'JLPT N2 tata bahasa かねる かねない 得る 恐れがある にすぎない にほかならない bahasa indonesia'),
('0537016d-5704-53d0-b000-985a5549488d', '997bdc27-44b5-5832-9bc8-10362635dceb', 'Mempelajari 10 pola tata bahasa N2 untuk menyatakan penolakan kuat, ketiadaan kebutuhan, urutan tindakan segera, tekad setelah mengambil keputusan, dan batas kondisi.', '## Gambaran Umum
Pelajaran ini mencakup pola-pola yang mengekspresikan **penolakan/ketidakperluan** (`〜ものか`, `〜ことはない`, `〜までもない`, `〜まい`), **urutan langkah kerja** (`〜次第`, `〜上で`), serta **tekad dan kewajiban dari suatu keputusan** (`〜上は`, `〜以上は`, `〜からには`, `〜限り`).

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜ものか | 〜ものか | Bentuk biasa (N-な／Na-な) + ものか（もんか） | Mana mungkin / tidak sudi melakukan |
| 〜ことはない | 〜ことはない | V-辞書形 + ことはない | Tidak perlu repot-repot melakukan |
| 〜までもない | 〜までもない | V-辞書形 + までもない／までもなく | Tidak perlu sampai sejauh itu |
| 〜まい | 〜まい | V-辞書形 (Kel. 2: V-ます/辞書形) + まい (する→しまい/すまい) | Bertekad tidak akan / mungkin tidak (tertulis) |
| 〜次第 | 〜しだい | V-ます (tanpa ます) + 次第 ／ N + 次第だ | Segera setelah (V) / tergantung pada (N) |
| 〜上で | 〜うえで | V-た + 上で (setelah) ／ V-辞書形・N-の + 上で (dalam hal) | Setelah melakukan prasyarat / dalam hal tertentu |
| 〜上は | 〜うえは | V-辞書形／V-た + 上は | Karena sudah terlanjur, maka harus... |
| 〜以上は | 〜いじょうは | Bentuk biasa (N-である／Na-な) + 以上（は） | Karena sudah pasti demikian, sewajarnya... |
| 〜からには | 〜からには | Bentuk biasa (N-である／Na-である) + からには | Karena sudah memutuskan, harus sungguh-sungguh |
| 〜限り | 〜かぎり | V-辞書形・V-ている・V-ない／A-い／Na-な／N-の + 限り（は） | Selama kondisi tersebut masih berlangsung |

## Penjelasan Penggunaan & Contoh
- **Penolakan & Ketidakperluan (`〜ものか`, `〜ことはない`, `〜までもない`, `〜まい`)**
  - `〜ものか` (lisan: `〜もんか`) mengekspresikan emosi penolakan tegas (`あんな店には二度と行くものか`).
  - `〜ことはない` menenangkan lawan bicara bahwa sesuatu tidak perlu dilakukan (`小さな失敗なので、そんなに落ち込むことはありませんよ`).
  - `〜までもない` menegaskan sesuatu terlalu sepele atau jelas sehingga tidak perlu repot (`わざわざ電話するまでもないから、メールで伝えよう`).
  - `〜まい` adalah bentuk tekad negatif bergaya tulis/sastra (`二度と同じ過ちは繰り返すまい`).
- **Urutan & Prasyarat (`〜次第`, `〜上で`)**
  - `〜次第` dengan kata kerja berarti ''segera setelah'' dan dipakai untuk aksi masa depan (`準備ができ次第、会議を始めましょう`). Jika menempel pada kata benda (`N + 次第だ`), artinya ''tergantung pada N'' (`成功は努力次第だ`).
  - `〜上で` memiliki dua fungsi: `V-た + 上で` berarti ''setelah melakukan prasyarat penting'' (`家族と相談した上で決めたい`), sedangkan `V-辞書形／N-の + 上で` berarti ''dalam hal/proses'' (`仕事をする上で大切なこと`).
- **Tekad dari Keputusan & Batas Kondisi (`〜上は`, `〜以上は`, `〜からには`, `〜限り`)**
  - `〜上は`, `〜以上は`, dan `〜からには` semuanya diikuti ekspresi tekad, kewajiban, atau saran (`引き受けた上はやり遂げます`, `留学する以上は文化も学びたい`, `出場するからには優勝を目指したい`).
  - `〜限り` menunjukkan syarat durasi/kondisi: selama kondisi A masih ada, maka B terus berlaku (`健康である限り、仕事を続けたい`).

## Perbedaan Nuansa Pola Mirip
- **`〜ことはない` vs `〜までもない`**: `〜ことはない` lebih umum dan lembut (tidak perlu khawatir/melakukan), sedangkan `〜までもない` lebih spesifik menekankan bahwa **taraf usahanya berlebihan** dibandingkan masalahnya (misal tidak perlu sampai menelepon, cukup email saja).
- **`〜上は` vs `〜以上は` vs `〜からには`**: Ketiganya sangat mirip dan sering bisa saling menggantikan. `〜上は` bernuansa paling formal dan menekankan titik tidak bisa mundur lagi; `〜以上は` menyoroti konsekuensi logis/wajar dari suatu status; `〜からには` paling kuat menunjukkan semangat dan tekad pribadi pembicara.
- **`〜上で` vs `〜上は`**: Hanya beda partikel `で` dan `は`! `V-た + 上で` berarti **setelah melakukan A, lalu B** (urutan prosedur), sedangkan `V-た + 上は` berarti **karena sudah terlanjur A, maka harus B** (tekad).', 'Hati-hati dengan penggunaan 〜次第 (bentuk kata kerja): pola ini hanya boleh dipakai untuk rencana atau tindakan masa depan/perintah, bukan untuk melaporkan kejadian yang sudah selesai di masa lalu. Jangan tertukar juga antara V-た + 上で (''setelah'') dan V-た + 上は (''karena sudah terlanjur, maka harus'').', '[{"speaker":"A (Budi)","jp":"佐藤さん、転職するかどうか、もう結論は出ましたか。","reading":"さとうさん、てんしょくするかどうか、もうけつろんはでましたか。","id":"Sato-san, apakah sudah ada keputusan soal jadi pindah kerja atau tidak?"},{"speaker":"B (Sato)","jp":"はい、家族とよく相談した上で、新しい会社に挑戦することにしました。","reading":"はい、かぞくとよくそうだんしたうえで、あたらしいかいしゃにちょうせんすることにしました。","id":"Ya, setelah berdiskusi baik-baik dengan keluarga, saya memutuskan untuk mencoba tantangan di perusahaan baru."},{"speaker":"A (Budi)","jp":"素晴らしい決断ですね。引き受けた上は、きっと大活躍されますよ。","reading":"すばらしいけつだんですね。ひきうけたうえは、きっとだいかつやくされますよ。","id":"Keputusan yang hebat. Karena sudah menyanggupinya, Anda pasti akan bersinar di sana."},{"speaker":"B (Sato)","jp":"ありがとうございます。入社日が決まり次第、改めてご挨拶に伺いますね。","reading":"ありがとうございます。にゅうしゃびがきまりしだい、あらためてごあいさつにうかがいますね。","id":"Terima kasih. Segera setelah tanggal masuk kerja ditetapkan, saya akan datang menyapa Anda lagi."}]'::jsonb, 'JLPT N2 tata bahasa までもない 次第 上で 上は 以上は からには 限り bahasa indonesia'),
('af40c6e0-877f-5d75-96a2-beb0c286d158', '3ed4b317-4d2b-58c4-8b2b-fd9a8d4ff942', 'Mempelajari 10 pola tata bahasa N2 seputar keluarga 〜限る, hasil akhir dari proses panjang (〜た末に, 〜あげく), dan 5 pola kejadian instan yang terjadi tepat bersamaan.', '## Gambaran Umum
Pelajaran ini terbagi rapi menjadi tiga kelompok favorit soal JLPT N2: **keluarga `〜限る`** (batasan informasi, kesialan khusus, pilihan terbaik), **hasil akhir proses panjang** (`〜た末に`, `〜あげく`), dan **lima pola kejadian seketika** (`〜途端`, `〜や否や`, `〜が早いか`, `〜かと思うと`, `〜か〜ないかのうちに`).

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜限りでは | 〜かぎりでは | V-辞書形・V-た／N-の + 限りでは | Sejauh yang diketahui / terlihat |
| 〜に限って | 〜にかぎって | N + に限って | Khusus pada saat/orang itu saja (sering bernuansa sial/yakin) |
| 〜に限る | 〜にかぎる | N／V-辞書形・V-ない + に限る | Paling baik / pilihan terbaik tak tertandingi |
| 〜た末に | 〜たすえに | V-た／N-の + 末（に） | Setelah melalui proses panjang, akhirnya... |
| 〜あげく | 〜あげく | V-た／N-の + あげく（に） | Setelah repot-repot, akhirnya berujung buruk |
| 〜途端 | 〜とたん | V-た + 途端（に） | Tepat pada saat itu langsung terjadi (tak terduga) |
| 〜や否や | 〜やいなや | V-辞書形 + や否や | Begitu selesai dilakukan, seketika langsung (tulisan) |
| 〜が早いか | 〜がはやいか | V-辞書形／V-た + が早いか | Begitu terjadi, hampir bersamaan langsung |
| 〜かと思うと | 〜かとおもうと | V-た + かと思うと／かと思ったら | Baru saja dikira begitu, tiba-tiba berubah |
| 〜か〜ないかのうちに | 〜か〜ないかのうちに | V-辞書形・V-た + か + V-ない + かのうちに | Tepat sebelum atau saat baru saja selesai |

## Penjelasan Penggunaan & Contoh
- **Keluarga `〜限る` (`〜限りでは`, `〜に限って`, `〜に限る`)**
  - `〜限りでは` selalu dipakai dengan kata kerja persepsi/informasi seperti `知る`, `調べる`, `見る`, `聞く` (`私が調べた限りでは誤りはない`).
  - `〜に限って` menyatakan kesialan yang kebetulan pas banget (`傘を持っていない日に限って雨が降る`), atau keyakinan pengecualian terhadap seseorang (`あの子に限って嘘はつかない`).
  - `〜に限る` menyampaikan rekomendasi subjektif yang kuat (`暑い夏の夜には、冷たいスイカを食べるに限る`).
- **Hasil Akhir Proses Panjang (`〜た末に`, `〜あげく`)**
  - `〜た末に` netral: hasilnya bisa positif maupun negatif setelah usaha/pertimbangan panjang (`長い間悩んだ末に、店を継ぐことにした`).
  - `〜あげく` hampir selalu berujung **negatif atau mengecewakan** (`散々迷ったあげく、結局何も買わずに帰った`).
- **Lima Pola Kejadian Seketika (`〜途端`, `〜や否や`, `〜が早いか`, `〜かと思うと`, `〜か〜ないかのうちに`)**
  - `〜途端` (V-た): perubahan mendadak di luar kontrol pembicara (`ドアを開けた途端、猫が飛び出した`).
  - `〜や否や` (V-辞書形): ragam tulisan/formal, reaksi seketika (`チャイムが鳴るや否や、生徒たちは教室を飛び出した`).
  - `〜が早いか` (V-辞書形/V-た): menekankan kecepatan aksi yang hampir serentak (`家に帰るが早いか、ゲームを始めた`).
  - `〜かと思うと` (V-た): perubahan situasi sangat cepat hingga mengejutkan, seperti cuaca atau bayi (`晴れていたかと思うと、急に雷が鳴り始めた`).
  - `〜か〜ないかのうちに`: kejadian kedua sudah mulai bahkan sebelum kejadian pertama selesai tuntas (`電車が止まるか止まらないかのうちに、乗客が殺到した`).

## Perbedaan Nuansa Pola Mirip
- **`〜た末に` vs `〜あげく`**: Jika akhirnya bagus atau berupa keputusan mantap, gunakan `〜た末に`. Jika akhirnya sia-sia, menyesal, atau memalukan, gunakan `〜あげく`.
- **Perbandingan 5 Pola ''Begitu..., Langsung...''**:
  - Semuanya **tidak boleh** diakhiri kalimat ajakan, perintah, atau niat (`〜ましょう`, `〜てください`, `〜たい`).
  - `〜途端` dan `〜かと思うと` **harus** memakai `V-た`, dan fokus pada hal yang tak terduga/di luar kendali.
  - `〜や否や` **harus** memakai `V-辞書形` dan bergaya tulisan.
  - `〜が早いか` dan `〜か〜ないかのうちに` bisa memakai `V-辞書形` maupun `V-た`.', 'Aturan emas untuk kelima pola kejadian instan (〜途端, 〜や否や, 〜が早いか, 〜かと思うと, 〜か〜ないかのうちに) adalah: kalimat belakangnya harus berupa peristiwa yang sudah terjadi atau fakta pengamatan (bukan perintah, ajakan, atau keinginan pembicara). Hafalkan juga perbedaan sambungannya: 〜途端 dan 〜かと思うと wajib V-た, sedangkan 〜や否や wajib V-辞書形.', '[{"speaker":"A (Budi)","jp":"今日は傘を持っていない日に限って、急に雨が降ってきましたね。","reading":"きょうはかさをもっていないひにかぎって、きゅうにあめがふってきましたね。","id":"Hari ini khusus di hari tidak bawa payung, malah tiba-tiba turun hujan ya."},{"speaker":"B (Sato)","jp":"本当ですね。さっきまで晴れていたかと思うと、あっという間に真っ暗になりましたね。","reading":"ほんとうですね。さっきまではれていたかとおもうと、あっというまにまっくらになりましたね。","id":"Benar sekali. Baru saja tadi cerah, dalam sekejap langsung menjadi gelap gulita."},{"speaker":"A (Budi)","jp":"僕が駅に着いた途端、どしゃ降りになったんですよ。散々迷ったあげく、コンビニでビニール傘を買いました。","reading":"ぼくがえきについたとたん、どしゃぶりになったんですよ。さんざんまよったあげく、コンビニでビニールがさをかいました。","id":"Tepat saat saya tiba di stasiun, langsung hujan lebat. Setelah bingung berkepanjangan, akhirnya saya beli payung plastik di minimarket."},{"speaker":"B (Sato)","jp":"こんな肌寒い日は、早く帰って温かいお風呂に入るに限りますよ。","reading":"こんなはだざむいひは、はやくかえってあたたかいおふろにはいるにかぎりますよ。","id":"Di hari yang dingin seperti ini, pulang cepat lalu berendam air hangat memang yang paling nikmat."}]'::jsonb, 'JLPT N2 tata bahasa 限りでは に限って た末に あげく 途端 や否や が早いか bahasa indonesia'),
('dc74837a-0b9a-59ed-99b0-7b2a3d653295', '8b4e2d75-568f-5de5-a540-fae5dc7d8abc', 'Mempelajari 10 pola tata bahasa N2 formal untuk momen penting (〜にあたって, 〜に際して, 〜に先立って), isu perdebatan, pengecualian/syarat mutlak, pemicu awal, dan pertimbangan dasar.', '## Gambaran Umum
Pelajaran ini penuh dengan ungkapan **resmi, bisnis, dan jurnalistik** yang sering ditemukan di pidato pembukaan, pengumuman toko, dan artikel surat kabar. Fokusnya meliputi penanda waktu formal, sarana/batas resmi, menghilangkan atau mensyaratkan unsur, serta titik awal perubahan.

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜にあたって | 〜にあたって | N／V-辞書形 + にあたって（にあたり） | Ketika menghadapi / memulai momen penting |
| 〜に際して | 〜にさいして | N／V-辞書形 + に際して（に際し） | Pada saat melaksanakan kesempatan resmi |
| 〜に先立って | 〜にさきだって | N／V-辞書形 + に先立って（に先立ち） | Sebelum memulai acara/kegiatan utama |
| 〜をめぐって | 〜をめぐって | N + をめぐって／をめぐる + N | Seputar / memperebutkan suatu persoalan |
| 〜をもって | 〜をもって | N + をもって | Dengan sarana tertentu atau terhitung mulai/berakhir |
| 〜ぬきで | 〜ぬきで | N + ぬきで／ぬきに（して） | Tanpa menyertakan hal yang biasanya ada |
| 〜をぬきにしては | 〜をぬきにしては | N + をぬきにしては + kalimat negatif | Tanpa keberadaan N, mustahil terjadi |
| 〜をきっかけに | 〜をきっかけに | N + をきっかけに（して） | Menjadikan sesuatu sebagai pemicu awal |
| 〜を契機に | 〜をけいきに | N + を契機に（して） | Menjadikan peristiwa sebagai momentum besar (formal) |
| 〜を踏まえて | 〜をふまえて | N + を踏まえて／を踏まえた + N | Dengan mempertimbangkan dasar, fakta, atau evaluasi |

## Penjelasan Penggunaan & Contoh
- **Penanda Momen Resmi (`〜にあたって`, `〜に際して`, `〜に先立って`)**
  - `〜にあたって` dipakai saat memulai hal baru yang positif atau penting (`新しいプロジェクトを始めるにあたって目標を確認した`).
  - `〜に際して` dipakai untuk prosedur atau peristiwa resmi (`お申し込みに際して本人確認書類をご提示ください`).
  - `〜に先立って` menyatakan langkah persiapan sebelum acara inti dimulai (`本会議の開催に先立って事前打ち合わせが行われた`).
- **Isu, Sarana, dan Pengecualian (`〜をめぐって`, `〜をもって`, `〜ぬきで`, `〜をぬきにしては`)**
  - `〜をめぐって` selalu berkaitan dengan perdebatan, konflik, atau berbagai pandangan terhadap satu topik (`ダムの建設をめぐって激しい議論が続いている`).
  - `〜をもって` dipakai pada pengumuman resmi untuk batas waktu (`本日の営業は午後八時をもって終了します`) atau sarana formal (`書面をもってご連絡します`).
  - `〜ぬきで` berarti membuang bagian yang biasanya ada (`細かい説明はぬきで結論だけ教えてください`, `わさびぬきで`).
  - `〜をぬきにしては` selalu ditutup kalimat negatif/mustahil untuk menekankan pentingnya suatu elemen (`スタッフの協力をぬきにしては成功は語れない`).
- **Pemicu & Landasan Evaluasi (`〜をきっかけに`, `〜を契機に`, `〜を踏まえて`)**
  - `〜をきっかけに` cocok untuk pengalaman pribadi maupun umum (`アニメを見たのをきっかけに日本語を始めた`).
  - `〜を契機に` jauh lebih formal dan dipakai untuk titik balik besar dalam hidup, perusahaan, atau negara (`オリンピックの開催を契機にインフラが整備された`).
  - `〜を踏まえて` berarti mengambil langkah baru dengan memperhitungkan fakta/pengalaman sebelumnya (`前回の反省を踏まえてリハーサルを行った`).

## Perbedaan Nuansa Pola Mirip
- **`〜にあたって` vs `〜に際して` vs `〜に先立って`**: `〜に先立って` jelas terjadi **sebelum** acara utama (tahap persiapan). `〜にあたって` bernuansa antusias menyambut awal baru (pembukaan proyek, pernikahan, kelulusan), sedangkan `〜に際して` lebih netral dan bisa dipakai untuk prosedur administratif maupun peristiwa sedih (seperti perpisahan atau bencana).
- **`〜をきっかけに` vs `〜を契機に`**: Keduanya berarti titik awal perubahan, tetapi `〜を契機に` khusus untuk peristiwa berskala besar dan ragam formal/berita (tidak cocok untuk hal sepele seperti menonton anime).
- **`〜ぬきで` vs `〜をぬきにしては`**: `〜ぬきで` berarti ''tanpa A (tidak apa-apa/sengaja dihilangkan)'', sedangkan `〜をぬきにしては` justru kebalikannya: ''tanpa A, hal B tidak mungkin terwujud''.', 'Perhatikan bahwa 〜にあたって, 〜に際して, dan 〜に先立って memiliki bentuk yang lebih formal untuk pidato atau pengumuman tertulis, yaitu 〜にあたり, 〜に際し, dan 〜に先立ち. Selain itu, saat melihat 〜をぬきにしては, pastikan klausa belakangnya selalu berbentuk negatif atau menyatakan kemustahilan (misalnya 〜できない, 〜語れない).', '[{"speaker":"A (Budi)","jp":"新イベントの開催にあたって、前回の反省を踏まえた企画書をまとめました。","reading":"しんイベントのかいさいにあたって、ぜんかいのはんせいをふまえたきかくしょをまとめました。","id":"Dalam rangka penyelenggaraan acara baru, saya sudah menyusun proposal dengan mempertimbangkan evaluasi sebelumnya."},{"speaker":"B (Sato)","jp":"ありがとうございます。本番に先立って、明日の午後にスタッフ全員で打ち合わせをしましょう。","reading":"ありがとうございます。ほんばんにさきだって、あしたのごごにスタッフぜんいんでうちあわせをしましょう。","id":"Terima kasih. Sebelum hari pelaksanaan, mari kita adakan rapat persiapan besok siang bersama seluruh staf."},{"speaker":"A (Budi)","jp":"承知しました。現場の協力をぬきにしては、このイベントの成功はあり得ませんからね。","reading":"しょうちしました。げんばのきょうりょくをぬきにしては、このイベントのせいこうはありえませんからね。","id":"Baik, dimengerti. Karena tanpa kerja sama tim lapangan, keberhasilan acara ini mustahil terwujud."},{"speaker":"B (Sato)","jp":"ええ、今回の成功を契機に、来年はさらに規模を広げたいですね。なお、申し込みは金曜日の午後五時をもって締め切ります。","reading":"ええ、こんかいのせいこうをけいきに、らいねんはさらにきぼをひろげたいですね。なお、もうしこみはきんようびのごごごじをもってしめきります。","id":"Ya, dengan keberhasilan kali ini sebagai momentumnya, tahun depan kita ingin memperluas skalanya. Oh ya, pendaftaran akan ditutup tepat pukul lima sore hari Jumat."}]'::jsonb, 'JLPT N2 tata bahasa にあたって に際して に先立って をめぐって をもって を踏まえて bahasa indonesia'),
('819c0acb-b83d-5a60-85ec-77f649c83622', 'cadbad74-9ed6-529e-922d-caa89e5865bf', 'Mempelajari 10 pola tata bahasa N2 untuk mengekspresikan emosi dan dorongan yang tak tertahankan, syarat mutlak sebelum bertindak, pengandaian ekstrem, dan seruan perasaan mendalam.', '## Gambaran Umum
Pelajaran ini kaya akan ungkapan **emosi yang meluap-luap** (`〜てしょうがない`, `〜てならない`, `〜てたまらない`, `〜ことか`), **dorongan batin yang tidak bisa ditahan** (`〜てはいられない`, `〜ずにはいられない`, `〜ないではいられない`), serta **syarat wajib** (`〜てからでないと`, `〜ないことには`, `〜ものなら`).

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜てしょうがない | 〜てしょうがない | V-て／A-くて／Na-で + しょうがない（しかたがない） | Sangat terasa hingga tak bisa dicegah |
| 〜てならない | 〜てならない | V-て／A-くて／Na-で + ならない | Sangat terasa secara alami dari lubuk hati |
| 〜てたまらない | 〜てたまらない | V-て／A-くて／Na-で + たまらない | Sangat tidak tertahankan rasanya (fisik/keinginan) |
| 〜てはいられない | 〜てはいられない | V-て + はいられない | Tidak bisa terus-terusan berdiam diri |
| 〜ずにはいられない | 〜ずにはいられない | V-ない (tanpa ない) + ずにはいられない（する→せずには） | Tidak tahan untuk tidak melakukan (spontan) |
| 〜ないではいられない | 〜ないではいられない | V-ない + ではいられない | Tidak sanggup menahan diri untuk tidak (lebih lisan) |
| 〜てからでないと | 〜てからでないと | V-て + からでないと／からでなければ + negatif | Jika tidak setelah melakukan ini dulu, tidak bisa... |
| 〜ないことには | 〜ないことには | V-ない／A-くない／Na・N-でない + ことには + negatif | Jika tidak melakukan ini, mustahil berhasil |
| 〜ものなら | 〜ものなら | V-potensial + ものなら (andaikan bisa) ／ V-辞書形 + ものなら (jika berani) | Andaikan bisa / jika sampai berani melakukan |
| 〜ことか | 〜ことか | Kata tanya (どんなに／どれほど) + Bentuk biasa (Na-な) + ことか | Betapa sangat luar biasanya perasaan ini |

## Penjelasan Penggunaan & Contoh
- **Emosi & Sensasi Tak Tertahankan (`〜てしょうがない`, `〜てならない`, `〜てたまらない`, `〜ことか`)**
  - `〜てしょうがない` (atau `〜てしかたがない`) dipakai luas untuk perasaan atau kondisi fisik yang sangat kuat (`面接が気になって眠れなくてしょうがない`).
  - `〜てならない` bernuansa lebih formal dan menyentuh emosi alami yang muncul sendiri (`両親の健康が心配でならない`).
  - `〜てたまらない` sangat kuat untuk sensasi fisik atau keinginan besar (`のどが渇いてたまらない`, `会いたくてたまらない`).
  - `〜ことか` hampir selalu berpasangan dengan `どんなに` atau `どれほど` di awal kalimat (`合格の知らせを聞いたとき、どんなにうれしかったことか`).
- **Dorongan Batin & Rasa Terdesak (`〜てはいられない`, `〜ずにはいられない`, `〜ないではいられない`)**
  - `〜てはいられない` menyatakan kondisi sekarang mendesak sehingga tidak bisa santai lagi (`試験まであと一週間だから、のんびり休んではいられない`).
  - `〜ずにはいられない` dan `〜ないではいられない` mengungkapkan reaksi spontan atau dorongan batin yang tidak bisa ditahan (`感動的な映画を見たら、涙を流さずにはいられない`).
- **Syarat Mutlak & Pengandaian (`〜てからでないと`, `〜ないことには`, `〜ものなら`)**
  - `〜てからでないと` menekankan **urutan langkah**: A harus selesai dulu, kalau tidak B mustahil (`実際に試着してからでないと服は買いたくない`).
  - `〜ないことには` menekankan **syarat dasar** agar langkah berikutnya bisa berjalan (`現地へ行って見ないことには正確な状況は分からない`).
  - `〜ものなら` punya dua arti berbeda tergantung bentuk kata kerjanya: dengan **bentuk potensial** berarti harapan yang sulit terwujud (`やり直せるものなら学生時代に戻りたい`), sedangkan dengan **bentuk kamus biasa** berarti peringatan konsekuensi buruk (`嘘をつこうものなら大変だ`).

## Perbedaan Nuansa Pola Mirip
- **`〜てしょうがない` vs `〜てたまらない` vs `〜てならない`**: Ketiganya berarti ''sangat... sampai tak tertahankan''. `〜てたまらない` paling kuat untuk sensasi fisik/keinginan (`暑い`, `眠い`, `食べたい`); `〜てならない` lebih formal dan khusus untuk emosi batin yang muncul spontan (`心配`, `残念`, `不思議`) — tidak dipakai untuk sensasi fisik seperti lapar/haus; `〜てしょうがない` paling fleksibel di percakapan sehari-hari.
- **`〜ずにはいられない` vs `〜ないではいられない`**: Maknanya hampir identik. `〜ずにはいられない` sedikit lebih formal/tertulis, sedangkan `〜ないではいられない` lebih sering terdengar di percakapan. Keduanya tidak dipakai untuk hal yang murni di luar kendali fisik seperti bersin atau jatuh sakit.
- **`〜てからでないと` vs `〜ないことには`**: Keduanya diikuti kalimat negatif. `〜てからでないと` menekankan urutan waktu (''harus A dulu baru bisa B''), sedangkan `〜ないことには` menekankan syarat esensial secara umum (juga bisa memakai kata sifat/benda, mis. `安くならないことには買えない`).', 'Perhatikan sambungan する pada 〜ずにはいられない: bentuk yang benar adalah せずにはいられない (bukan しずにはいられない). Selain itu, ingat bahwa 〜てからでないと dan 〜ないことには selalu menuntut kalimat penutup yang bernuansa negatif (〜ない, 〜できない, 〜無理だ).', '[{"speaker":"A (Budi)","jp":"もうすぐJLPTの試験ですね。毎日緊張してしょうがないんです。","reading":"もうすぐジェイエルピーティーのしけんですね。まいにちきんちょうしてしょうがないんです。","id":"Sebentar lagi ujian JLPT, ya. Setiap hari saya merasa gugup sekali sampai tak tertahankan."},{"speaker":"B (Sato)","jp":"分かります。でも、あと二週間しかないから、不安がってばかりもいられませんね。","reading":"わかります。でも、あとにしゅうかんしかないから、ふあんがってばかりもいられませんね。","id":"Saya mengerti. Tetapi karena tinggal dua minggu lagi, kita tidak bisa terus-terusan hanya merasa cemas, ya."},{"speaker":"A (Budi)","jp":"そうですね。模擬試験を解いてみないことには、自分の弱点も分かりませんしね。","reading":"そうですね。もぎしけんをといてみないことには、じぶんのじゃくてんもわかりませんしね。","id":"Betul juga. Jika tidak mencoba mengerjakan soal try out, kelemahan diri sendiri pun tidak akan ketahuan."},{"speaker":"B (Sato)","jp":"もし合格できたら、どんなにうれしいことか！お互い最後まで頑張りましょう。","reading":"もしごうかくできたら、どんなにうれしいことか！おたがいさいごまでがんばりましょう。","id":"Kalau sampai bisa lulus, betapa bahagianya ya! Mari kita berdua berjuang sampai akhir."}]'::jsonb, 'JLPT N2 tata bahasa てしょうがない てならない てたまらない ずにはいられない ないことには bahasa indonesia'),
('bb12ae30-34f9-5db0-bfef-89257dd30f19', '19fda3bc-0d15-5fd5-8545-3366e391c474', 'Mempelajari 10 pola tata bahasa N2 seputar keluarga 〜もの dan 〜こと untuk menyatakan kebenaran umum, nasihat, larangan etika, alasan pembelaan diri, dugaan karakter, dan penyangkalan ganda.', '## Gambaran Umum
Pelajaran ini membedah dua kata benda abstrak paling produktif di JLPT N2: **`もの`** (hakikat, lumrah, perasaan) dan **`こと`** (nasihat, karakter, fakta). Karena bentuknya sekilas mirip, memahami fungsi tiap variasi adalah kunci agar tidak terjebak di soal pilihan ganda.

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜というものだ | 〜というものだ | Bentuk biasa (Na-な) + というものだ | Itulah yang disebut / memang sewajarnya begitu |
| 〜というものではない | 〜というものではない | Bentuk biasa + というものではない | Bukan berarti cukup hanya dengan begitu |
| 〜というより | 〜というより | Bentuk biasa／N + というより（は） | Lebih tepatnya disebut B daripada A |
| 〜ものだ | 〜ものだ | Bentuk biasa (Na-な) + ものだ ／ V-た + ものだ | Memang lumrahnya / nasihat / dulu sering (nostalgia) |
| 〜ものではない | 〜ものではない | V-辞書形 + ものではない | Tidak pantas / bukan hal yang boleh dilakukan |
| 〜ものだから | 〜ものだから | Bentuk biasa (N-な／Na-な) + ものだから（もんだから） | Karena... (memberi alasan / membela diri) |
| 〜ことだ | 〜ことだ | V-辞書形／V-ない + ことだ | Sebaiknya... (nasihat tegas / kunci sukses) |
| 〜ことだから | 〜ことだから | N-の + ことだから | Karena sifatnya memang selalu begitu (dugaan) |
| 〜ことに | 〜ことに | A-い／Na-な／V-た + ことに（は） | Sungguh [emosi] bahwa... (pembuka kalimat) |
| 〜ないことはない | 〜ないことはない | V-ない／A-くない／Na・N-でない + ことはない | Bukan berarti sama sekali tidak bisa |

## Penjelasan Penggunaan & Contoh
- **Penilaian Umum & Pelurusan (`〜というものだ`, `〜というものではない`, `〜というより`)**
  - `〜というものだ` menegaskan kesimpulan atau kebenaran umum (`最初は失敗しながら覚えていくというものだ`).
  - `〜というものではない` membantah anggapan yang terlalu menyederhanakan masalah (`お金さえあれば幸せになれるというものではない`).
  - `〜というより` mengganti deskripsi A dengan B yang lebih akurat (`彼女は先輩というより、優しいお姉さんのような存在だ`).
- **Keluarga `〜もの` (`〜ものだ`, `〜ものではない`, `〜ものだから`)**
  - `〜ものだ` punya 4 fungsi: kebenaran umum (`時は早く過ぎるものだ`), nasihat sopan (`目上の人には敬語を使うものだ`), kekaguman, dan kenangan masa lalu dengan `V-た` (`子供のころよく川で泳いだものだ`).
  - `〜ものではない` menyatakan larangan berdasarkan etika/akal sehat (`人前で他人の悪口を言うものではない`).
  - `〜ものだから` (lisan: `〜もんだから`) dipakai menjelaskan sebab yang sering kali berupa pembelaan diri atau permintaan maaf (`電車が止まったものだから遅れてしまいました`).
- **Keluarga `〜こと` (`〜ことだ`, `〜ことだから`, `〜ことに`, `〜ないことはない`)**
  - `〜ことだ` memberikan saran praktis/kunci agar tujuan tercapai (`上達させたいなら毎日練習することだ`).
  - `〜ことだから` menebak sesuatu dengan yakin karena sudah hafal karakter orangnya (`几帳面な田中さんのことだから、もう準備は終わっているはずだ`).
  - `〜ことに` membuka kalimat dengan emosi pembicara (`幸いなことに`, `驚いたことに`, `残念なことに`).
  - `〜ないことはない` adalah penyangkalan ganda yang berarti ''bukan berarti tidak bisa, tapi agak enggan/terbatas'' (`辛い料理も食べられないことはないが、控えたい`).

## Perbedaan Nuansa Pola Mirip
- **`〜ものだ` vs `〜ことだ` (untuk nasihat)**: `〜ものだ` dipakai untuk **norma umum atau etika sosial** yang berlaku sepanjang waktu (misal bersikap sopan kepada orang tua), sedangkan `〜ことだ` dipakai untuk **nasihat konkret pada situasi spesifik** (misal cara agar lulus ujian atau sembuh dari flu).
- **`〜ものだから` vs `〜ことだから`**: `〜ものだから` menjelaskan **alasan subjektif/pembelaan diri** (terlambat gara-gara kereta macet), sedangkan `〜ことだから` selalu menempel pada **nama/sifat orang** (`N + のことだから`) untuk menebak tindakan orang tersebut berdasarkan kebiasaannya.
- **`〜ものではない` vs `〜というものではない`**: `〜ものではない` melarang tindakan yang tidak etis (`悪口を言うものではない`), sedangkan `〜というものではない` menyangkal pendapat/logika sederhana (`安ければいいというものではない`).', 'Untuk membedakan 〜ものだ (nostalgia) dengan 〜ものだ (nasihat/umum), lihat bentuk kata kerjanya: V-た + ものだ hampir selalu berarti kenangan kebiasaan masa lalu (''dulu sering...''), sedangkan V-辞書形 + ものだ berarti hal lumrah atau nasihat umum. Ingat juga bahwa 〜ものだから tidak boleh diikuti kalimat perintah atau ajakan.', '[{"speaker":"A (Budi)","jp":"すみません、電車が急に止まってしまったものだから、遅れてしまいました。","reading":"すみません、でんしゃがきゅうにとまってしまったものだから、おくれてしまいました。","id":"Maaf, gara-gara keretanya tiba-tiba berhenti, saya jadi terlambat."},{"speaker":"B (Sato)","jp":"大丈夫ですよ。幸いなことに、会議の開始も十分遅れたんです。","reading":"だいじょうぶですよ。さいわいなことに、かいぎのかいしもじゅっぷんおくれたんです。","id":"Tidak apa-apa kok. Untungnya, mulainya rapat juga mundur sepuluh menit."},{"speaker":"A (Budi)","jp":"それはよかったです。ところで、几帳面な佐藤さんのことだから、資料はもう完璧ですよね。","reading":"それはよかったです。ところで、きちょうめんなさとうさんのことだから、しりょうはもうかんぺきですよね。","id":"Syukurlah kalau begitu. Ngomong-ngomong, karena Sato-san orangnya sangat teliti, materinya pasti sudah sempurna, kan."},{"speaker":"B (Sato)","jp":"まあ、準備は終わりましたが、完璧というより最低限まとめただけです。発表は落ち着いて話すことですね。","reading":"まあ、じゅんびはおわりましたが、かんぺきというよりさいていげんまとめただけです。はっぴょうはおちついてはなすことですね。","id":"Yah, persiapannya sudah selesai, tetapi lebih tepatnya sekadar merangkum poin minimal daripada sempurna. Untuk presentasi, kuncinya memang berbicara dengan tenang, ya."}]'::jsonb, 'JLPT N2 tata bahasa ものだ ものではない ものだから ことだ ことだから ことに bahasa indonesia'),
('f9d93abc-e790-51d0-8d36-38793e6cfe7c', '7389b49e-fd60-55c4-a8c5-598aaa6d9166', 'Mempelajari 10 pola tata bahasa N2 untuk menyatakan penyebab bernuansa khusus (penyesalan, pujian sepadan, emosi ekstrem, pengumuman resmi) serta proses bertahap (〜つつある, 〜つつ).', '## Gambaran Umum
Pelajaran ini kaya akan pola **sebab-akibat bernuansa tinggi**—seperti penyesalan (`〜ばかりに`), akibat wajar/pujian (`〜だけに`, `〜だけあって`, `〜だけのことはある`), luapan emosi (`〜あまり`), pengumuman resmi (`〜につき`), dugaan sebab (`〜せいか`)—ditutup dengan dua pola formal **`〜つつある`** dan **`〜つつ`**.

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜ないものでもない | 〜ないものでもない | V-ない (potensial) + ものでもない | Bukan hal yang mustahil juga jika dicoba |
| 〜ばかりに | 〜ばかりに | Bentuk biasa (N-である／Na-な) + ばかりに | Hanya gara-gara satu hal, berakibat buruk |
| 〜だけに | 〜だけに | Bentuk biasa (N/Na-だ→なし/な/である) + だけに | Justru karena / sebanding dengan itu |
| 〜だけあって | 〜だけあって | Bentuk biasa (N/Na-だ→なし/な) + だけあって | Memang pantas (pujian sepadan dengan status) |
| 〜だけのことはある | 〜だけのことはある | Bentuk biasa (N/Na-な) + だけのことはある | Tidak sia-sia / terbukti sesuai kualitasnya |
| 〜あまり | 〜あまり | V-辞書形・V-た／Na-な／N-の + あまり（に） | Karena terlalu berlebihan hingga terjadi sesuatu |
| 〜につき | 〜につき | N + につき | Dikarenakan alasan tertentu (pengumuman resmi) |
| 〜せいか | 〜せいか | Bentuk biasa (N-の／Na-な) + せいか | Mungkin gara-gara suatu faktor tertentu |
| 〜つつある | 〜つつある | V-ます (tanpa ます) + つつある | Sedang berangsur-angsur mengalami perubahan |
| 〜つつ | 〜つつ | V-ます (tanpa ます) + つつ | Sambil melakukan hal lain (ragam tulisan) |

## Penjelasan Penggunaan & Contoh
- **Kemungkinan Kecil & Sebab Penyesalan (`〜ないものでもない`, `〜ばかりに`, `〜あまり`, `〜せいか`, `〜につき`)**
  - `〜ないものでもない` mirip `〜ないことはない`, menyatakan masih ada peluang walau berat (`全員で力を合わせれば完成できないものでもない`).
  - `〜ばかりに` selalu menyoroti satu kesalahan/faktor sepele yang berujung **penyesalan atau hasil buruk** (`鍵を閉め忘れたばかりに、泥棒に入られてしまった`).
  - `〜あまり` dipakai ketika emosi atau keadaan terlalu ekstrem hingga memicu reaksi di luar kendali (`緊張したあまり、スピーチを忘れてしまった`).
  - `〜せいか` menebak penyebab secara tidak pasti (`よく眠れなかったせいか、頭がぼんやりしている`).
  - `〜につき` sangat khas pada papan pengumuman di Jepang (`現在改修工事中につき通行止め`).
- **Keluarga `〜だけ` (`〜だけに`, `〜だけあって`, `〜だけのことはある`)**
  - `〜だけに` menyatakan hasil yang makin terasa wajar (bisa positif maupun negatif) sesuai sebabnya (`一生懸命準備しただけに、中止になって本当に悔しい`).
  - `〜だけあって` khusus untuk **pujian** bahwa kualitasnya memang sepadan dengan reputasi/pengalaman (`老舗の旅館だけあって料理も最高だった`).
  - `〜だけのことはある` memuji usaha atau harga mahal yang terbukti tidak sia-sia (`毎日十キロ走っているだけのことはあって、体力は抜群だ`).
- **Perubahan Bertahap & Bersamaan (`〜つつある`, `〜つつ`)**
  - `〜つつある` hanya dipakai dengan kata kerja perubahan (`変わる`, `増える`, `進む`, `回復する`) dalam ragam formal (`働き方は大きく変わりつつある`).
  - `〜つつ` adalah bentuk formal/tulisan dari `〜ながら` (`将来の進路について考えつつ、今の仕事に取り組んでいる`).

## Perbedaan Nuansa Pola Mirip
- **`〜だけに` vs `〜だけあって` vs `〜だけのことはある`**: `〜だけあって` dan `〜だけのことはある` hampir selalu bernuansa **positif/memuji** hasil yang luar biasa. Sebaliknya, `〜だけに` bisa bernuansa **positif maupun negatif** (misal: karena sudah berjuang keras, maka kekecewaannya makin terasa).
- **`〜ばかりに` vs `〜あまり`**: Keduanya sering berujung negatif, tetapi `〜ばかりに` menekankan **''hanya gara-gara satu hal sepele itu saja''** (rasa sesal mendalam), sedangkan `〜あまり` menekankan **kadar emosi/keadaan yang terlalu melampaui batas** (terlalu senang, terlalu gugup, terlalu cemas).
- **`〜つつ` vs `〜つつある` vs `〜つつも`**: Ketiganya sama-sama menempel pada `V-ます (tanpa ます)`! `〜つつ` = sambil (formal); `〜つつある` = sedang berangsur-angsur berubah; `〜つつも` = meskipun tahu/sadar, tetap saja dilakukan.', 'Jangan menggunakan 〜つつある dengan kata kerja aksi biasa seperti 食べる atau 歩く (misalnya 食べつつある itu salah). Pola 〜つつある khusus untuk kata kerja yang mengandung makna perubahan bertahap seperti 増える (bertambah), 減る (berkurang), 変わる (berubah), atau 良くなる (membaik).', '[{"speaker":"A (Budi)","jp":"佐藤さん、この前の温泉旅館、評判通り素敵でしたね。","reading":"さとうさん、このまえのおんせんりょかん、ひょうばんどおりすてきでしたね。","id":"Sato-san, penginapan pemandian air panas kemarin memang bagus sesuai reputasinya, ya."},{"speaker":"B (Sato)","jp":"ええ、老舗の旅館だけあって、料理もおもてなしも最高でした。少し高かっただけのことはありますね。","reading":"ええ、しにせのりょかんだけあって、りょうりもおもてなしもさいこうでした。すこしたかかっただけのことはありますね。","id":"Ya, memang pantas sebagai penginapan tradisional ternama, masakan maupun pelayanannya luar biasa. Tidak sia-sia harganya agak mahal."},{"speaker":"A (Budi)","jp":"ただ、僕は温泉に長く入りすぎたせいか、夜少しのぼせてしまいました。","reading":"ただ、ぼくはおんせんにながくはいりすぎたせいか、よるすこしのぼせてしまいました。","id":"Hanya saja, mungkin gara-gara saya berendam terlalu lama di onsen, malamnya kepala saya agak pusing."},{"speaker":"B (Sato)","jp":"それは大変でしたね。でも最近は観光地も少しずつ活気を取り戻しつつあるので、またゆっくり行きたいですね。","reading":"それはたいへんでしたね。でもさいきんはかんこうちもすこしずつかっきをとりもどしつつあるので、またゆっくりいきたいですね。","id":"Wah, kasihan sekali. Tetapi belakangan tempat wisata juga berangsur-angsur mulai pulih kembali, jadi ingin pergi bersantai lagi ya."}]'::jsonb, 'JLPT N2 tata bahasa ばかりに だけに だけあって あまり につき つつある つつ bahasa indonesia'),
('65581008-0f24-5f7d-ad13-340899432624', 'cb163925-5309-5640-90e4-d31e184768a4', 'Mempelajari 10 pola tata bahasa N2 untuk menyatakan titik awal kesadaran/waktu, puncak kegiatan, keunggulan khusus, bimbingan, respons terhadap harapan, dan pemicu ingatan.', '## Gambaran Umum
Pelajaran ini merangkum pola-pola deskriptif N2 yang membuat bahasa Jepang terdengar jauh lebih alami dan ekspresif: mulai dari **penanda waktu & titik awal** (`〜て初めて`, `〜て以来`, `〜を皮切りに`, `〜最中に`) hingga **hubungan antarmanusia & emosi** (`〜にかけては`, `〜のもとで`, `〜にこたえて`, `〜を込めて`, `〜をよそに`, `〜につけ`).

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜て初めて | 〜てはじめて | V-て + 初めて | Baru setelah melakukan A, akhirnya sadar/tahu B |
| 〜て以来 | 〜ていらい | V-て／N + 以来 | Sejak kejadian itu terus berlangsung hingga kini |
| 〜を皮切りに | 〜をかわきりに | N + を皮切りに（して） | Dimulai dari satu peristiwa, lalu meluas berturut-turut |
| 〜最中に | 〜さいちゅうに | V-ている／N-の + 最中に | Tepat di tengah-tengah berlangsungnya sesuatu |
| 〜にかけては | 〜にかけては | N + にかけては | Kalau soal keahlian N, tak tertandingi |
| 〜のもとで | 〜のもとで | N + のもとで／のもとに | Di bawah bimbingan, pengaruh, atau kondisi tertentu |
| 〜にこたえて | 〜にこたえて | N + にこたえて／にこたえる + N | Menjawab harapan, permintaan, atau dukungan |
| 〜を込めて | 〜をこめて | N (perasaan/doa) + を込めて／を込めた + N | Dengan mencurahkan sepenuh perasaan |
| 〜をよそに | 〜をよそに | N + をよそに | Tanpa memedulikan kekhawatiran/pendapat sekitar |
| 〜につけ | 〜につけ | V-辞書形／N-の + につけ（て） | Setiap kali A terjadi, selalu teringat/merasa B |

## Penjelasan Penggunaan & Contoh
- **Penanda Waktu & Titik Awal (`〜て初めて`, `〜て以来`, `〜を皮切りに`, `〜最中に`)**
  - `〜て初めて` menekankan pengalaman atau kesadaran yang baru diperoleh setelah mengalami sendiri (`一人暮らしをして初めて、親のありがたみを実感した`).
  - `〜て以来` menunjukkan keadaan yang terus berlanjut tanpa putus sejak peristiwa satu kali di masa lalu (`大学を卒業して以来、一度も会っていない`).
  - `〜を皮切りに` menggambarkan awal dari serangkaian peristiwa yang berkembang cepat (`東京公演を皮切りに、全国ツアーが始まる`).
  - `〜最中に` menyoroti gangguan atau kejadian mendadak tepat saat aktivitas sedang di puncaknya (`重要なプレゼンの最中に停電が起きた`).
- **Keunggulan, Lingkungan, & Sikap (`〜にかけては`, `〜のもとで`, `〜にこたえて`, `〜を込めて`, `〜をよそに`, `〜につけ`)**
  - `〜にかけては` khusus untuk memuji kemampuan seseorang pada satu bidang spesifik (`デザインのセンスにかけては彼女の右に出る者はいない`).
  - `〜のもとで` dipakai untuk bimbingan tokoh (`厳しい監督のもとで`) atau kondisi aturan (`平等な条件のもとに`).
  - `〜にこたえて` dipasangkan dengan kata benda seperti `期待`, `要望`, `応援`, `アンコール` (`ファンの期待にこたえて続編が決定した`).
  - `〜を込めて` selalu menempel pada kata perasaan (`感謝`, `愛`, `祈り`, `心`) (`感謝の気持ちを込めて花束を贈った`).
  - `〜をよそに` menggambarkan sikap acuh tak acuh terhadap kekhawatiran/tentangan orang lain (`周囲の反対をよそに会社を立ち上げた`).
  - `〜につけ` menunjukkan emosi atau nostalgia yang muncul otomatis (`この曲を聴くにつけ、高校時代を思い出す`).

## Perbedaan Nuansa Pola Mirip
- **`〜を皮切りに` vs `〜をはじめ`**: `〜をはじめ` hanya menyebutkan contoh paling representatif dari suatu daftar (`富士山をはじめ観光地が多い`), sedangkan `〜を皮切りに` menekankan **urutan kronologis** yang dimulai dari peristiwa pertama lalu menjalar ke peristiwa-peristiwa berikutnya.
- **`〜最中に` vs `〜うちに`**: `〜最中に` dipakai saat suatu aktivitas sedang memuncak lalu tiba-tiba muncul kejadian lain (sering kali gangguan), sedangkan `〜うちに` berarti memanfaatkan rentang waktu sebelum keadaan berubah (`忘れないうちにメモする`).
- **`〜にこたえて` vs `〜に応じて`**: `〜にこたえて` fokus pada membalas **ekspektasi, dukungan, atau permintaan banyak pihak** secara aktif, sedangkan `〜に応じて` fokus pada penyesuaian fleksibel terhadap kondisi atau variasi.', 'Perhatikan jenis peristiwa yang boleh dipakai pada 〜て以来: gunakan peristiwa yang terjadi sekali di masa lalu (misalnya 卒業して以来 ''sejak lulus'', 日本に来て以来 ''sejak datang ke Jepang''), bukan aktivitas rutin harian seperti 朝起きて以来. Selain itu, 〜につけ sering juga muncul dalam bentuk pasangan tetap 〜につけ〜につけ (''baik saat A maupun saat B'', mis. 良いにつけ悪いにつけ).', '[{"speaker":"A (Budi)","jp":"佐藤さんは、プレゼンの構成力にかけては社内で一番ですよね。","reading":"さとうさんは、プレゼンのこうせいりょくにかけてはしゃないでいちばんですよね。","id":"Sato-san, kalau soal kemampuan menyusun presentasi, Anda memang nomor satu di perusahaan, ya."},{"speaker":"B (Sato)","jp":"いえいえ、入社したばかりのころ、厳しい部長のもとで鍛えられたおかげですよ。","reading":"いえいえ、にゅうしゃしたばかりのころ、きびしいぶちょうのもとできたえられたおかげですよ。","id":"Ah tidak juga, itu berkat ditempa di bawah bimbingan manajer yang ketat saat saya baru masuk kerja dulu."},{"speaker":"A (Budi)","jp":"実際に自分で担当してみて初めて、資料作りの難しさが分かりました。","reading":"じっさいにじぶんでたんとうしてみてはじめて、しりょうづくりのむずかしさがわかりました。","id":"Baru setelah saya menanganinya sendiri, saya sadar betapa sulitnya membuat materi presentasi."},{"speaker":"B (Sato)","jp":"その気持ち、よく分かります。クライアントの期待にこたえられるよう、今回も心を込めて準備しましょうね。","reading":"そのきもち、よくわかります。クライアントのきたいにこたえられるよう、こんかいもこころをこめてじゅんびしましょうね。","id":"Saya sangat paham perasaan itu. Agar bisa menjawab harapan klien, mari kita persiapkan kali ini juga dengan sepenuh hati."}]'::jsonb, 'JLPT N2 tata bahasa て初めて て以来 を皮切りに 最中に にかけては にこたえて をよそに bahasa indonesia'),
('a030820a-b8cf-54fd-9c95-741c55e1be79', 'e8b6fb98-29f2-521c-9add-920117a0eed5', 'Mempelajari 10 pola tata bahasa N2 untuk mengesampingkan topik sementara, membuat pengandaian/asumsi (〜にしろ, 〜にしても, 〜としても, 〜としたら), perubahan sikap, sudut pandang lain, dan pilihan paling aman.', '## Gambaran Umum
Pelajaran ini berfokus pada pola-pola **pengandaian, konsesi, dan sudut pandang** yang sangat sering dipakai dalam diskusi, debat, dan negosiasi. Anda akan belajar memisahkan poin sekunder (`〜は別として`, `〜はともかく`), merumuskan hipotesis (`〜としたら`, `〜としても`, `〜にしても`, `〜にしろ`), serta menimbang perspektif pihak lain (`〜にしたら`).

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜は別として | 〜はべつとして | N + は別として（別にしても） | Mengesampingkan dulu persoalan satu ini |
| 〜はともかく | 〜はともかく | N + はともかく（として） | Soal itu dikesampingkan dulu, utamanya yang ini |
| 〜にしろ／にせよ | 〜にしろ／にせよ | Bentuk biasa (N/Na-だ→なし) + にしろ／にせよ | Entah pilihan pertama ataupun yang kedua |
| 〜にしても | 〜にしても | Bentuk biasa (N/Na-だ→なし) + にしても | Kalaupun benar begitu, tetap saja... |
| 〜としても | 〜としても | Bentuk biasa + としても | Seandainya diasumsikan begitu, tetap tidak berubah |
| 〜としたら／とすれば | 〜としたら／とすれば | Bentuk biasa + としたら／とすれば | Jika diasumsikan bahwa hal itu terjadi |
| 〜となれば／となると | 〜となれば／となると | Bentuk biasa (N/Na-だ→なし) + となれば／となると | Kalau sudah menyangkut situasi tersebut |
| 〜とあって | 〜とあって | Bentuk biasa (N/Na-だ→なし) + とあって | Karena memang ada kondisi khusus yang menarik |
| 〜にしたら／にすれば | 〜にしたら／にすれば | N (orang/pihak) + にしたら／にすれば／にしてみれば | Jika dilihat dari sudut pandang pihak lain |
| 〜に越したことはない | 〜にこしたことはない | V-辞書形・V-ない／A-い／Na・N + に越したことはない | Tidak ada yang lebih baik daripada ini |

## Penjelasan Penggunaan & Contoh
- **Mengesampingkan Topik (`〜は別として`, `〜はともかく`)**
  - `〜は別として` memisahkan poin A agar fokus pada poin B (`勝敗は別として、諦めずに戦った姿勢が素晴らしい`).
  - `〜はともかく` menunda penilaian A karena B jauh lebih penting (`見た目はともかく、味は本当に絶品だ`).
- **Asumsi & Pengandaian (`〜にしろ／にせよ`, `〜にしても`, `〜としても`, `〜としたら／とすれば`)**
  - `〜にしろ／にせよ` sering dipakai berpasangan (`AにしろBにしろ`) untuk menyatakan kedua opsi membawa hasil/kewajiban yang sama (`行くにしろ行かないにしろ、早めに連絡したほうがいい`).
  - `〜にしても` mengakui kemungkinan A untuk sementara, lalu memberi batas atau kritik (`どんなに忙しいにしても、一言連絡はできただろう`).
  - `〜としても` mengandaikan situasi hipotesis yang tetap tidak mengubah hasil (`今からタクシーに乗ったとしても、終電には間に合わないだろう`).
  - `〜としたら／とすれば` membuka skenario pengandaian (`もし一億円当たったとしたら、世界一周に行きたい`).
- **Situasi Khusus, Perspektif, & Langkah Ideal (`〜となれば／となると`, `〜とあって`, `〜にしたら／にすれば`, `〜に越したことはない`)**
  - `〜となれば／となると` menyoroti perubahan sikap atau kondisi begitu topik/momen tertentu muncul (`サッカーの話となると急に熱くなる`).
  - `〜とあって` menjelaskan alasan wajar di balik keramaian atau hal istimewa—sering di berita/brosur (`年に一度の大セールとあって長い行列ができている`).
  - `〜にしたら／にすれば` menempatkan diri pada posisi orang lain (`親にすれば、子供がいくつになっても心配なものだ`).
  - `〜に越したことはない` menyarankan tindakan pencegahan atau kondisi paling ideal (`保険は念のため入っておくに越したことはない`).

## Perbedaan Nuansa Pola Mirip
- **`〜は別として` vs `〜はともかく`**: Keduanya berarti mengesampingkan A. `〜は別として` lebih objektif dan memisahkan dua hal yang berdiri sendiri (misal: menang/kalah vs sikap), sedangkan `〜はともかく` sering menyiratkan bahwa poin A sebenarnya kurang bagus atau kurang penting dibandingkan poin B (`値段はともかく味が大事`).
- **`〜にしても` vs `〜としても`**: `〜にしても` biasanya merujuk pada **fakta yang mungkin memang benar** (misal dia memang sibuk, tapi tetap salah karena tidak mengabari), sedangkan `〜としても` lebih fokus pada **pengandaian/hipotesis murni** yang belum terjadi (seandainya naik taksi pun tetap telat).
- **`〜にしたら` vs `〜にとって`**: `〜にとって` menyatakan penilaian objektif/umum bagi suatu pihak (`学生にとって大切だ`), sedangkan `〜にしたら／にすれば` lebih kuat unsur **empati terhadap perasaan/pikiran** dari sudut pandang orang tersebut (`親にすれば心配だ`).', 'Perhatikan bahwa 〜とあって biasanya digunakan untuk menjelaskan sebab dari peristiwa nyata yang terjadi di luar diri pembicara (seperti berita, acara ramai, atau fenomena), bukan untuk alasan pribadi sehari-hari seperti terlambat masuk kelas. Untuk 〜に越したことはない, pola ini sangat sering dipasangkan dengan kata 念のため (''untuk berjaga-jaga'') atau 早い (''lebih cepat'').', '[{"speaker":"A (Budi)","jp":"今度の連休、人気のテーマパークに行こうと思っているんですが、混みますよね。","reading":"こんどのれんきゅう、にんきのテーマパークにいこうとおもっているんですが、こみますよね。","id":"Libur panjang kali ini saya berencana pergi ke taman hiburan populer itu, tetapi pasti ramai ya."},{"speaker":"B (Sato)","jp":"ええ、三連休とあって相当な人出になるでしょうね。行くにしろ行かないにしろ、チケットは早めに確認したほうがいいですよ。","reading":"ええ、さんれんきゅうとあってそうとうなひとでになるでしょうね。いくにしろいかないにしろ、チケットははやめにかくにんしたほうがいいですよ。","id":"Ya, karena memang libur tiga hari berturut-turut, pengunjungnya pasti sangat membludak. Entah jadi pergi atau tidak, sebaiknya segera cek tiketnya."},{"speaker":"A (Budi)","jp":"仮に朝早く出発したとしても、入口でかなり並びそうですね。","reading":"かりにあさはやくしゅっぱつしたとしても、いりぐちでかなりならびそうですね。","id":"Seandainya berangkat pagi-pagi sekali pun, sepertinya tetap akan antre panjang di pintu masuk ya."},{"speaker":"B (Sato)","jp":"待ち時間はともかく、子供たちにすれば一番楽しみな場所ですからね。念のため事前予約しておくに越したことはないですよ。","reading":"まちじかんはともかく、こどもたちにすればいちばんたのしみなばしょですからね。ねんのためじぜんよやくしておくにこしたことはないですよ。","id":"Soal waktu tunggu dikesampingkan dulu, kalau dilihat dari sudut pandang anak-anak itu kan tempat yang paling dinantikan. Untuk berjaga-jaga, tidak ada yang lebih baik daripada reservasi lebih dulu."}]'::jsonb, 'JLPT N2 tata bahasa は別として はともかく にしろ にしても としても とあって に越したことはない bahasa indonesia'),
('d3cf7bae-f78b-569d-b037-263d283a9cc2', 'a7ea8271-db45-5083-828d-3d6d91206e67', 'Mempelajari 10 pola tata bahasa N2 untuk menyatakan perbandingan pilihan ekstrem, tren satu arah yang terus berlanjut, keadaan dibiarkan/terhenti, kecenderungan negatif, dan permukaan penuh kotoran/kesalahan.', '## Gambaran Umum
Pelajaran ini menggabungkan pola perbandingan/penghiburan (`〜くらいなら`, `〜だけましだ`), pola kecenderungan yang terus berjalan (`〜ばかりだ`, `〜一方だ`), serta kelompok akhiran N2 yang sangat sering muncul dalam percakapan sehari-hari (`〜きり`, `〜っぱなし`, `〜がち`, `〜気味`, `〜だらけ`, `〜まみれ`).

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜くらいなら | 〜くらいなら | V-辞書形 + くらいなら（ぐらいなら） | Daripada harus begitu, lebih baik pilih opsi lain |
| 〜だけましだ | 〜だけましだ | Bentuk biasa (N/Na-な) + だけましだ | Masih lebih untung daripada keadaan terburuk |
| 〜ばかりだ | 〜ばかりだ | V-辞書形 (perubahan) + ばかりだ | Terus-menerus memburuk ke satu arah |
| 〜一方だ | 〜いっぽうだ | V-辞書形 (perubahan) + 一方だ | Terus-menerus bergerak menuju satu kecenderungan |
| 〜きり | 〜きり | V-た + きり（っきり） | Setelah kejadian terakhir, tidak pernah lagi |
| 〜っぱなし | 〜っぱなし | V-ます (tanpa ます) + っぱなし | Dibiarkan begitu saja tanpa dibereskan |
| 〜がち | 〜がち | V-ます (tanpa ます)／N + がちだ／がちな + N | Cenderung sering terjadi (biasanya hal kurang baik) |
| 〜気味 | 〜ぎみ | V-ます (tanpa ます)／N + 気味（だ） | Agak terasa gejala atau tanda-tanda awal |
| 〜だらけ | 〜だらけ | N + だらけ（だ） | Penuh sesak oleh sesuatu yang mengganggu |
| 〜まみれ | 〜まみれ | N (lumpur, keringat, darah, debu) + まみれ（だ） | Berlumuran kotoran, debu, atau cairan |

## Penjelasan Penggunaan & Contoh
- **Perbandingan Ekstrem & Penghiburan (`〜くらいなら`, `〜だけましだ`)**
  - `〜くらいなら` menolak opsi A yang dibenci dan lebih memilih opsi B yang sebenarnya juga berat (`不親切な人に頼むくらいなら、自分でやったほうがましだ`).
  - `〜だけましだ` menghibur diri bahwa situasinya masih belum yang terburuk (`財布を落としたけれど、現金が少なかっただけましだ`).
- **Tren Satu Arah (`〜ばかりだ`, `〜一方だ`)**
  - `〜ばかりだ` dipakai dengan kata kerja perubahan untuk tren yang kian parah (`物価が上がり続けて、負担は増えるばかりだ`).
  - `〜一方だ` menggambarkan kecenderungan satu arah yang tak berhenti (`少子化が進み、人口は減少する一方だ`).
- **Keadaan Terhenti & Dibiarkan (`〜きり`, `〜っぱなし`)**
  - `〜きり` menyatakan tidak ada kelanjutan sejak aksi terakhir (`本を友達に貸したきり、まだ返してもらっていない`).
  - `〜っぱなし` menyatakan lupa membereskan/mengembalikan ke keadaan semula (`エアコンをつけっぱなしで外出してしまった`).
- **Kecenderungan & Penuh Sesak (`〜がち`, `〜気味`, `〜だらけ`, `〜まみれ`)**
  - `〜がち` menyatakan kebiasaan/kecenderungan yang sering berulang (`季節の変わり目は体調を崩しがちだ`, `病気がち`).
  - `〜気味` menyatakan sedikit gejala awal yang mulai terasa (`最近少し疲れ気味です`, `風邪気味`).
  - `〜だらけ` dipakai untuk benda/hal negatif yang sangat banyak (`誤字脱字だらけのレポート`, `傷だらけ`, `ゴミだらけ`).
  - `〜まみれ` khusus untuk permukaan tubuh/benda yang berlumuran cairan atau kotoran menempel (`泥まみれ`, `汗まみれ`, `血まみれ`).

## Perbedaan Nuansa Pola Mirip
- **`〜ばかりだ` vs `〜一方だ`**: Keduanya menempel pada kata kerja perubahan (`増える`, `減る`, `悪化する`). `〜ばかりだ` hampir selalu berkonotasi **negatif** (makin buruk), sedangkan `〜一方だ` lebih netral dan kadang bisa dipakai untuk tren positif seperti kemajuan teknologi atau kenaikan omzet (`売上は伸びる一方だ`).
- **`〜がち` vs `〜気味`**: `〜がち` menyatakan **frekuensi berulang** (''sering kali cenderung begitu'', mis. sering sakit, sering lupa), sedangkan `〜気味` menyatakan **gejala ringan yang sedang dirasakan saat ini** (''agak merasa lelah'', ''agak masuk angin'').
- **`〜だらけ` vs `〜まみれ`**: Keduanya sama-sama berarti ''penuh dengan (hal negatif)''. `〜まみれ` khusus untuk zat yang **menempel/melumuri permukaan** seperti lumpur, keringat, debu, darah, atau minyak. Untuk hal abstrak seperti kesalahan ketik (`間違い`) atau utang (`借金`), wajib memakai `〜だらけ` (tidak boleh `間違いまみれ`).', 'Hafalkan batasan kata benda pada 〜まみれ: hanya gunakan untuk cairan atau partikel kotoran yang menempel di permukaan (泥, 汗, 血, ほこり, 油). Jika ingin menyatakan ''penuh kesalahan'', ''penuh luka'', atau ''penuh sampah'', gunakan 〜だらけ. Perhatikan juga bahwa 〜っぱなし hanya bisa dipakai untuk kata kerja yang meninggalkan suatu keadaan (つける, 開ける, 出す), bukan kata kerja seperti 食べる.', '[{"speaker":"A (Budi)","jp":"佐藤さん、大丈夫ですか？少し疲れ気味に見えますよ。","reading":"さとうさん、だいじょうぶですか？すこしつかれぎみにみえますよ。","id":"Sato-san, apakah Anda baik-baik saja? Anda terlihat agak kelelahan lho."},{"speaker":"B (Sato)","jp":"実は最近、仕事が増える一方で、家に帰っても電気をつけっぱなしで寝てしまうことが多いんです。","reading":"じつはさいきん、しごとがふえるいっぽうで、いえにかえってもでんきをつけっぱなしでねてしまうことがおおいんです。","id":"Sebenarnya belakangan ini pekerjaan terus bertambah tanpa henti, sampai-sampai pulang ke rumah pun saya sering ketiduran dengan membiarkan lampu menyala."},{"speaker":"A (Budi)","jp":"季節の変わり目は体調を崩しがちですからね。急いで作業するとミスだらけになりやすいので、無理しないでください。","reading":"きせつのかわりめはたいちょうをくずしがちですからね。いそいでさぎょうするとミスだらけになりやすいので、むりしないでください。","id":"Saat pergantian musim kondisi tubuh cenderung mudah turun. Kalau bekerja terburu-buru juga mudah jadi penuh kesalahan, jadi jangan memaksakan diri ya."},{"speaker":"B (Sato)","jp":"ありがとうございます。でも今週中に終われば来週は休めるので、まだそれだけましだと思って頑張ります。","reading":"ありがとうございます。でもこんしゅうちゅうにおわればらいしゅうはやすめるので、まだそれだけましだとおもってがんばります。","id":"Terima kasih. Tetapi kalau selesai minggu ini, minggu depan bisa istirahat, jadi saya anggap masih untung segitu dan akan bertahan."}]'::jsonb, 'JLPT N2 tata bahasa ばかりだ 一方だ っぱなし がち 気味 だらけ まみれ bahasa indonesia'),
('7586f943-d183-54a0-b695-29b58965297c', '65aba1e4-2936-5a98-983c-ef4b535b3ea4', 'Mempelajari 10 pola tata bahasa N2 untuk menyatakan penuntasan/ketekunan (〜切る, 〜切れない, 〜抜く), penyelesaian ringan, ketiadaan cara, perumpamaan (〜かのようだ), enumerasi contoh (〜やら, 〜なり, 〜といい), dan kutipan pesan resmi.', '## Gambaran Umum
Pelajaran terakhir N2 ini merangkum pola-pola **kata kerja majemuk penyelesaian** (`〜切る`, `〜切れない`, `〜抜く`, `〜て済む`), **ketiadaan cara** (`〜ようがない`), **perumpamaan** (`〜かのようだ`), **tiga pola penyebutan dua hal sekaligus** (`〜やら〜やら`, `〜なり〜なり`, `〜といい〜といい`), dan **penyampaian kabar resmi** (`〜とのことだ`).

## Tabel Ringkasan Pola & Rumus Sambungan
| Pola | Bacaan | Rumus Sambungan | Arti & Fungsi Utama |
| --- | --- | --- | --- |
| 〜切る | 〜きる | V-ます (tanpa ます) + 切る | Melakukan sampai tuntas sepenuhnya / maksimal |
| 〜切れない | 〜きれない | V-ます (tanpa ます) + 切れない | Tidak sanggup menuntaskan semuanya habis |
| 〜抜く | 〜ぬく | V-ます (tanpa ます) + 抜く | Bertahan melakukan dengan gigih sampai akhir |
| 〜て済む | 〜てすむ | V-て／V-ないで + 済む | Cukup selesai hanya dengan cara sederhana |
| 〜ようがない | 〜ようがない | V-ます (tanpa ます) + ようがない（ようもない） | Tidak ada cara lagi untuk melakukannya |
| 〜かのようだ | 〜かのようだ | Bentuk biasa (N/Na-だ→である/な) + かのようだ | Seakan-akan persis seperti keadaan tertentu |
| 〜やら〜やら | 〜やら〜やら | Bentuk biasa／N + やら + Bentuk biasa／N + やら | Entah ini entah itu secara campur aduk |
| 〜なり〜なり | 〜なり〜なり | N／V-辞書形 + なり + N／V-辞書形 + なり | Entah ini atau itu (menawarkan contoh pilihan) |
| 〜といい〜といい | 〜といい〜といい | N1 + といい + N2 + といい | Baik aspek pertama maupun kedua sama-sama... |
| 〜とのことだ | 〜とのことだ | Bentuk biasa + とのことだ | Menurut informasi atau pesan resmi yang diterima |

## Penjelasan Penggunaan & Contoh
- **Penuntasan, Ketekunan, & Penyelesaian (`〜切る`, `〜切れない`, `〜抜く`, `〜て済む`, `〜ようがない`)**
  - `〜切る` berarti menghabiskan/menyelesaikan 100% (`マラソンを最後まで走り切った`) atau tingkat kondisi ekstrem (`疲れ切った`, `分かり切った`).
  - `〜切れない` adalah bentuk ketidakmampuan menuntaskan semuanya karena terlalu banyak (`テーブルに並びきれないほどのごちそう`, `食べきれない`).
  - `〜抜く` menekankan perjuangan dan ketekunan melewati kesulitan hingga akhir (`自分の信念を貫き抜いた`, `考え抜く`).
  - `〜て済む` menyatakan rasa lega bahwa masalah tertangani ringan (`小さなけがで済んだ`, `謝って済む問題ではない`).
  - `〜ようがない` menyatakan benar-benar buntu karena tidak ada cara/alat (`連絡先を知らないので知らせようがない`).
- **Perumpamaan & Kutipan Resmi (`〜かのようだ`, `〜とのことだ`)**
  - `〜かのようだ` sering berpasangan dengan `まるで` untuk perumpamaan yang sangat hidup padahal bukan kenyataan (`まるで昔から住んでいたかのように道に詳しい`).
  - `〜とのことだ` menyampaikan kembali pesan/pengumuman dari orang lain secara formal dalam dunia kerja (`午後の会議は三時に変更とのことです`).
- **Tiga Pola Enumerasi (`〜やら〜やら`, `〜なり〜なり`, `〜といい〜といい`)**
  - `〜やら〜やら` menyebutkan berbagai hal yang campur aduk dan terasa merepotkan/ramai (`荷造りやら掃除やらで休む暇もなかった`).
  - `〜なり〜なり` memberikan beberapa contoh saran agar pendengar bebas memilih (`電話するなりメールするなりして聞いてください`).
  - `〜といい〜といい` menilai dua aspek representatif untuk menyimpulkan keseluruhan (sering untuk pujian atau penilaian utuh) (`料理といい温泉といい、文句のつけようがない`).

## Perbedaan Nuansa Pola Mirip
- **`〜切る` vs `〜抜く`**: Keduanya berarti melakukan sampai tuntas. `〜切る` fokus pada **kelengkapan/habisnya 100%** (habis dimakan, habis dibaca, selesai berlari), sedangkan `〜抜く` fokus pada **daya tahan dan kegigihan melewati rintangan berat** hingga akhir (`やり抜く`, `守り抜く`, `悩み抜く`).
- **`〜やら〜やら` vs `〜なり〜なり` vs `〜といい〜といい`**:
  - `〜やら〜やら`: nuansa **kewalahan/campur aduk** karena banyak hal sekaligus.
  - `〜なり〜なり`: nuansa **memberi saran/pilihan** (selalu diikuti saran/perintah seperti `〜てください`, `〜たほうがいい`).
  - `〜といい〜といい`: nuansa **evaluasi menyeluruh** dari dua sisi yang sama-sama menonjol (keduanya bagus atau keduanya kurang bagus).
- **`〜とのことだ` vs `〜そうだ` (kabar angin)**: `〜とのことだ` jauh lebih formal dan sopan, cocok untuk meneruskan pesan atasan, klien, atau pengumuman resmi, sedangkan `〜そうだ` lebih netral untuk percakapan umum.', 'Perhatikan pola pasangan tetap yang sering muncul di soal N2: まるで〜かのようだ (''persis seakan-akan...'') dan 文句のつけようがない (''sama sekali tidak ada celanya''). Selain itu, ingat perbedaan jelas antara 〜やら〜やら (campur aduk/repot) dan 〜なり〜なり (menawarkan pilihan saran) agar tidak tertukar saat memilih penghubung kalimat.', '[{"speaker":"A (Budi)","jp":"佐藤さん、先ほど課長から連絡があり、午後の会議は三時に変更とのことです。","reading":"さとうさん、さきほどかちょうかられんらくがあり、ごごのかいぎはさんじにへんこうとのことです。","id":"Sato-san, tadi ada kabar dari kepala bagian bahwa rapat sore diubah menjadi pukul tiga."},{"speaker":"B (Sato)","jp":"ありがとうございます。今日は書類作成やら電話対応やらで、朝から休む暇もなかったので助かります。","reading":"ありがとうございます。きょうはしょるいさくせいやらでんわたいおうやらで、あさからやすむひまもなかったのでたすかります。","id":"Terima kasih. Hari ini entah bikin dokumen entah angkat telepon, sejak pagi tidak ada waktu istirahat, jadi ini sangat membantu."},{"speaker":"A (Budi)","jp":"お疲れさまです。もし手が回らなければ、僕に頼むなり他のメンバーに相談するなりしてくださいね。","reading":"おつかれさまです。もしてがまわらなければ、ぼくにたのむなりほかのメンバーにそうだんするなりしてくださいね。","id":"Terima kasih kerja kerasnya. Kalau tidak tertangani sendiri, silakan minta tolong ke saya atau konsultasi dengan anggota lain, ya."},{"speaker":"B (Sato)","jp":"心強いです！今回の企画はデザインといい内容といい自信作なので、最後までしっかりやり抜きますね。","reading":"こころづよいです！こんかいのきかくはデザインといいないようといいじしんさくなので、さいごまでしっかりやりぬきますね。","id":"Melegakan sekali! Proyek kali ini baik desain maupun isinya sangat memuaskan, jadi saya akan menuntaskannya dengan gigih sampai akhir."}]'::jsonb, 'JLPT N2 tata bahasa 切る 切れない 抜く ようがない かのようだ やら なり とのことだ bahasa indonesia'),
('affb30a0-a6c9-5f80-99f0-e2d2d4f8a24c', '0fead75d-96f2-58fb-b15d-2c5ff6987ab7', 'Mempelajari 10 pola tata bahasa N3 yang menyatakan topik, sudut pandang, cara, perbandingan, penambahan, penggantian, serta sebab akibat bernuansa positif maupun negatif.', '## Fungsi Inti
Pada pelajaran pertama level N3 ini, kita mempelajari pola-pola berbasis partikel **に** dan kata benda fungsional (**代わり・おかげ・せい**) yang sangat sering muncul dalam bacaan maupun percakapan sehari-hari. Pola-pola ini membantu Anda menyampaikan hubungan logis secara lebih tepat—mulai dari menentukan topik bahasan, sudut pandang penilaian, perbandingan, hingga alasan yang membawa dampak baik atau buruk.

## Tabel Pola & Rumus Sambungan
| Pola | Cara Baca | Rumus Sambungan | Arti |
| :--- | :--- | :--- | :--- |
| 〜について | 〜について | N + について | tentang, mengenai suatu topik |
| 〜にとって | 〜にとって | N + にとって | bagi, menurut sudut pandang ... |
| 〜によって | 〜によって | N + によって | oleh, tergantung pada, melalui, akibat |
| 〜に対して | 〜にたいして | N + に対して / 普通形 + のに対して | terhadap; berlawanan dengan ... |
| 〜に関して | 〜にかんして | N + に関して | berkaitan dengan, perihal ... (formal) |
| 〜に比べて | 〜にくらべて | N + に比べて | dibandingkan dengan ... |
| 〜に加えて | 〜にくわえて | N + に加えて | ditambah lagi dengan ... |
| 〜代わりに | 〜かわりに | N + の代わりに / V-辞書形 + 代わりに | sebagai pengganti, alih-alih ... |
| 〜おかげで | 〜おかげで | 普通形 / Nの / なAな + おかげで | berkat ... (hasil positif) |
| 〜せいで | 〜せいで | 普通形 / Nの / なAな + せいで | gara-gara ... (hasil negatif) |

## Penjelasan Penggunaan & Contoh
- **〜について** digunakan untuk menyatakan topik yang sedang dibicarakan, diteliti, atau dipikirkan. Jika memodifikasi kata benda di belakangnya, gunakan bentuk **〜についての + N**.
  - 日本の文化について調べています。*(Nihon no bunka ni tsuite shirabete imasu.)* — Saya sedang meneliti tentang budaya Jepang.
- **〜にとって** menunjukkan sudut pandang atau posisi seseorang/kelompok ketika memberikan penilaian. Kalimat di belakangnya umumnya berisi kata sifat penilaian seperti 大切だ, 難しい, 必要だ.
  - 私にとって家族が一番大切です。*(Watashi ni totte kazoku ga ichiban taisetsu desu.)* — Bagi saya, keluarga adalah yang paling penting.
- **〜によって** memiliki empat fungsi utama: (1) pelaku dalam kalimat pasif karya/penemuan, (2) cara/sarana, (3) sebab, dan (4) variasi yang bergantung pada kondisi.
  - 国によって習慣が違います。*(Kuni ni yotte shuukan ga chigaimasu.)* — Kebiasaan berbeda-beda tergantung negaranya.
- **〜に対して** dipakai untuk dua makna: sikap/tindakan yang diarahkan kepada objek tertentu, atau mengontraskan dua hal yang bertolak belakang (pakai **のに対して** setelah kata kerja/sifat).
  - お客さんに対して丁寧な言葉を使います。*(Okyakusan ni taishite teinei na kotoba o tsukaimasu.)* — Menggunakan bahasa yang sopan terhadap pelanggan.
- **〜に関して** adalah bentuk lebih formal dan cakupannya lebih luas dari **〜について**, cocok untuk berita, rapat, dan tulisan resmi.
  - この問題に関して何か意見がありますか。*(Kono mondai ni kanshite nanika iken ga arimasu ka.)* — Apakah ada pendapat berkaitan dengan masalah ini?
- **〜に比べて** membandingkan dua hal secara objektif dari segi jumlah, sifat, atau tingkatannya.
  - 去年に比べて今年は雪が多いです。*(Kyonen ni kurabete kotoshi wa yuki ga ooi desu.)* — Dibandingkan tahun lalu, tahun ini saljunya lebih banyak.
- **〜に加えて** menambahkan fakta atau keadaan lain di atas keadaan yang sudah ada (sering dipadukan dengan partikel も di klausa kedua).
  - 風に加えて雨も強くなってきました。*(Kaze ni kuwaete ame mo tsuyoku natte kimashita.)* — Ditambah lagi dengan angin, hujan pun menjadi semakin deras.
- **〜代わりに** menyatakan penggantian satu hal dengan hal lain, imbal balik (saling membantu), atau kompensasi (ada plus-minusnya).
  - 砂糖の代わりに蜂蜜を入れました。*(Satou no kawari ni hachimitsu o iremashita.)* — Saya memasukkan madu sebagai pengganti gula.
- **〜おかげで** menyatakan sebab yang membawa hasil baik atau patut disyukuri.
  - 先生のおかげで試験に合格できました。*(Sensei no okage de shiken ni goukaku dekimashita.)* — Berkat guru, saya bisa lulus ujian.
- **〜せいで** menyatakan penyebab dari hasil yang buruk, merugikan, atau disesalkan.
  - 寝坊したせいで電車に乗り遅れました。*(Nebou shita sei de densha ni noriokuremashita.)* — Gara-gara kesiangan, saya ketinggalan kereta.

## Perbandingan Pola Mirip
- **〜について vs 〜に関して**: Keduanya berarti "tentang". **〜について** fokus langsung pada inti topik dan umum dipakai sehari-hari, sedangkan **〜に関して** lebih formal serta mencakup hal-hal lain di sekitar topik tersebut.
- **〜おかげで vs 〜せいで**: Rumus sambungannya persis sama, tetapi nuansanya bertolak belakang. Gunakan **おかげで** untuk hasil positif (berkat) dan **せいで** untuk hasil negatif (gara-gara). Catatan: **おかげで** kadang dipakai secara sarkastis saat kesal, tetapi di ujian JLPT N3 selalu dinilai sebagai sebab hasil baik.
- **〜にとって vs 〜に対して**: **にとって** melihat *dari sudut pandang* seseorang ("bagi saya..."), sedangkan **に対して** mengarahkan sikap/tindakan *menuju* objek ("terhadap pelanggan...").', 'Kesalahan paling umum pemula adalah lupa menambahkan の sebelum 代わりに, おかげで, dan せいで saat disambungkan dengan kata benda (yang benar: 砂糖の代わりに, 先生のおかげで, 雨のせいで). Selain itu, jangan gunakan 〜にとって dengan kalimat yang hanya berisi fakta objektif tanpa penilaian pribadi.', '[{"speaker":"A (Budi)","jp":"田中さん、日本の生活について少し聞いてもいいですか。","reading":"たなかさん、にほんのせいかつについてすこしきいてもいいですか。","id":"Tanaka-san, bolehkah saya bertanya sedikit tentang kehidupan di Jepang?"},{"speaker":"B (Tanaka)","jp":"いいですよ。私にとって日本は便利ですが、地域によって物価が違いますね。","reading":"いいですよ。わたしにとってにほんはべんりですが、ちいきによってぶっかがちがいますね。","id":"Boleh. Bagi saya Jepang itu praktis, tapi biaya hidupnya berbeda-beda tergantung daerahnya."},{"speaker":"A (Budi)","jp":"去年に比べて電気代も高くなりましたよね。そのせいで節約しています。","reading":"きょねんにくらべてでんきだいもたかくなりましたよね。そのせいでせつやくしています。","id":"Dibandingkan tahun lalu, biaya listrik juga naik ya. Gara-gara itu saya jadi berhemat."},{"speaker":"B (Tanaka)","jp":"わかります。でも、自炊のおかげで料理が上手になりましたよ。","reading":"わかります。でも、じすいのおかげでりょうりがじょうずになりましたよ。","id":"Saya mengerti. Tapi, berkat memasak sendiri, kemampuan masak saya jadi meningkat lho."}]'::jsonb, 'JLPT N3 tata bahasa について にとって によって おかげで せいで bahasa indonesia'),
('1417a68d-25ce-5fcd-a91f-33ef1c69a6e4', '46065ce9-f089-599b-a191-477af24e0192', 'Menguasai kelompok pola こと dan よう untuk menyatakan keputusan pribadi, ketentuan dari luar, kebiasaan, usaha sadar, perubahan kemampuan, kesan visual, dugaan, serta penambahan.', '## Fungsi Inti
Pelajaran ini mengelompokkan pola **〜こと** (keputusan dan aturan) dengan pola **〜よう** (usaha, perubahan, pesan tidak langsung, dan tampilan visual), ditambah **〜らしい** dan **〜だけでなく**. Memahami perbedaan antara keputusan sendiri vs keputusan luar, serta usaha sadar vs perubahan alami, adalah kunci utama tata bahasa N3.

## Tabel Pola & Rumus Sambungan
| Pola | Cara Baca | Rumus Sambungan | Arti |
| :--- | :--- | :--- | :--- |
| 〜ことにする | 〜ことにする | V-辞書形 / V-ない形 + ことにする | memutuskan sendiri untuk ... |
| 〜ことになる | 〜ことになる | V-辞書形 / V-ない形 + ことになる | telah diputuskan bahwa ... (dari luar) |
| 〜ことにしている | 〜ことにしている | V-辞書形 / V-ない形 + ことにしている | membiasakan diri secara rutin ... |
| 〜ことになっている | 〜ことになっている | V-辞書形 / V-ない形 + ことになっている | sudah diatur / dijadwalkan untuk ... |
| 〜ように言う | 〜ようにいう | V-辞書形 / V-ない形 + ように言う | menyuruh / berpesan agar ... |
| 〜ようにする | 〜ようにする | V-辞書形 / V-ない形 + ようにする | berusaha agar selalu ... |
| 〜ようになる | 〜ようになる | V-辞書形 / V-ない形 + ようになる | berubah menjadi bisa / terbiasa ... |
| 〜ように見える | 〜ようにみえる | 普通形 / なAな / Nの + ように見える | terlihat seolah-olah seperti ... |
| 〜らしい | 〜らしい | 普通形 / N + らしい | katanya ...; memiliki ciri khas ... |
| 〜だけでなく | 〜だけでなく | 普通形 / N / なAな + だけでなく | tidak hanya ... tetapi juga ... |

## Penjelasan Penggunaan & Contoh
- **〜ことにする** menyatakan keputusan yang diambil berdasarkan kehendak pembicara sendiri. Bentuk lampau **〜ことにした** sangat umum dipakai untuk keputusan yang baru diambil.
  - 健康のために毎日走ることにしました。*(Kenkou no tame ni mainichi hashiru koto ni shimashita.)* — Demi kesehatan, saya memutuskan untuk berlari setiap hari.
- **〜ことになる** menyatakan keputusan yang datang dari pihak lain (perusahaan, sekolah, keluarga) atau hasil dari keadaan di luar kendali pembicara.
  - 来月から大阪へ転勤することになりました。*(Raigetsu kara Oosaka e tenkin suru koto ni narimashita.)* — Telah diputuskan bahwa mulai bulan depan saya pindah tugas ke Osaka.
- **〜ことにしている** menunjukkan aturan pribadi atau kebiasaan rutin yang diputuskan sendiri dan terus dijalankan hingga sekarang.
  - 寝る前に必ず本を読むことにしています。*(Neru mae ni kanarazu hon o yomu koto ni shite imasu.)* — Saya membiasakan diri selalu membaca buku sebelum tidur.
- **〜ことになっている** menyatakan peraturan umum, jadwal resmi, atau ketentuan yang sudah berlaku.
  - この部屋では靴を脱ぐことになっています。*(Kono heya de wa kutsu o nugu koto ni natte imasu.)* — Di ruangan ini sudah diatur bahwa kita harus melepas sepatu.
- **〜ように言う** menyampaikan perintah, saran, atau pesan secara tidak langsung (sering juga memakai kata kerja 頼む, 注意する, 伝える).
  - 医者にタバコをやめるように言われました。*(Isha ni tabako o yameru you ni iwaremashita.)* — Saya disuruh dokter agar berhenti merokok.
- **〜ようにする** menyatakan usaha sadar atau upaya untuk membiasakan suatu hal (atau menghindari sesuatu dengan V-ない).
  - 野菜をたくさん食べるようにしています。*(Yasai o takusan taberu you ni shite imasu.)* — Saya berusaha agar makan banyak sayuran.
- **〜ようになる** menyatakan perubahan kemampuan (dari tidak bisa menjadi bisa) atau perubahan kebiasaan secara bertahap. Sering disambungkan dengan kata kerja potensial (話せる, 読める).
  - 練習して日本語が話せるようになりました。*(Renshuu shite Nihongo ga hanaseru you ni narimashita.)* — Setelah berlatih, saya menjadi bisa berbicara bahasa Jepang.
- **〜ように見える** menggambarkan kesan visual dari luar, meskipun kenyataannya belum tentu demikian.
  - 彼はまだ学生のように見えます。*(Kare wa mada gakusei no you ni miemasu.)* — Dia masih terlihat seperti seorang pelajar.
- **〜らしい** punya dua arti: (1) dugaan berdasarkan info/kabar yang didengar ("katanya..."), dan (2) memiliki sifat khas ideal dari suatu kata benda ("khas ...").
  - 今日は春らしい暖かい天気ですね。*(Kyou wa haru rashii atatakai tenki desu ne.)* — Hari ini cuacanya hangat khas musim semi, ya.
- **〜だけでなく** menghubungkan dua informasi untuk menyatakan "tidak hanya A, tetapi juga B" (biasanya diikuti partikel も di klausa kedua).
  - 彼女は英語だけでなく中国語も話せます。*(Kanojo wa Eigo dake de naku Chuugokugo mo hanasemasu.)* — Dia tidak hanya bisa bahasa Inggris, tetapi juga bahasa Mandarin.

## Perbandingan Pola Mirip
- **〜ことにする vs 〜ことになる**: **する** = keputusan dari kemauan sendiri; **なる** = keputusan dari pihak luar/keadaan. Di Jepang, kadang pembicara memakai **ことになる** meski ikut memutuskan agar terdengar lebih rendah hati.
- **〜ことにしている vs 〜ようにしている**: **ことにしている** lebih tegas seperti aturan pribadi yang sudah diputuskan dan rutin dijalankan, sedangkan **ようにしている** menekankan *usaha sadar* agar tercapai (tidak selalu 100% terwujud setiap saat).
- **〜ようになる vs 〜ことになる**: **ようになる** menyatakan perubahan kemampuan/keadaan alami ("jadi bisa berenang"), sedangkan **ことになる** menyatakan keputusan/jadwal ("diputuskan ikut lomba renang").', 'Perhatikan bahwa 〜ようにする dan 〜ことにする hanya bisa disambungkan dengan kata kerja yang bisa dikendalikan oleh kemauan (seperti 食べる, 起きる), sedangkan 〜ようになる sangat cocok untuk kata kerja non-kehendak atau bentuk potensial (seperti わかる, 話せる). Jangan tertukar antara ように見える (terlihat seperti) dan らしい (katanya/khas).', '[{"speaker":"A (Rina)","jp":"佐藤さん、最近すごく元気そうに見えますね。何か始めたんですか。","reading":"さとうさん、さいきんすごくげんきそうにみえますね。なにかはじめたんですか。","id":"Sato-san, akhir-akhir ini kelihatan bugar sekali ya. Apakah mulai melakukan sesuatu?"},{"speaker":"B (Sato)","jp":"実は、医者に運動するように言われて、毎朝ジョギングすることにしたんです。","reading":"じつは、いしゃにうんどうするようにいわれて、まいあさじょぎんぐすることにしたんです。","id":"Sebenarnya, saya disuruh dokter agar berolahraga, jadi saya memutuskan joging setiap pagi."},{"speaker":"A (Rina)","jp":"すごいですね！運動だけでなく食事にも気をつけているんですか。","reading":"すごいですね！うんどうだけでなくしょくじにもきをつけているんですか。","id":"Hebat ya! Tidak hanya olahraga, apakah Anda juga menjaga pola makan?"},{"speaker":"B (Sato)","jp":"はい、野菜を多く食べるようにしています。おかげで早く起きられるようになりました。","reading":"はい、やさいをおおくたべるようにしています。おかげではやくおきられるようになりました。","id":"Ya, saya berusaha makan banyak sayur. Berkat itu, saya jadi bisa bangun lebih pagi."}]'::jsonb, 'JLPT N3 tata bahasa ことにする ことになる ようにする ようになる bahasa indonesia'),
('d3c7d85d-7878-5f2d-b574-f5664c4cccae', 'd98a8b49-c979-5639-9109-ac3e354bb085', 'Mempelajari pola waktu dan frekuensi (selagi, di tengah-tengah, setiap kali, sekalian, begitu..., baru saja) serta pola penekanan tingkat dan kebiasaan negatif.', '## Fungsi Inti
Pelajaran ini membahas ungkapan waktu yang sangat detail dalam bahasa Jepang—kapan tepatnya sebuah kejadian muncul relatif terhadap kejadian lain—serta ungkapan **ばかり** (baru saja / melulu) dan **ほど・くらい** untuk menggambarkan derajat atau skala suatu keadaan secara ekspresif.

## Tabel Pola & Rumus Sambungan
| Pola | Cara Baca | Rumus Sambungan | Arti |
| :--- | :--- | :--- | :--- |
| 〜ばかりでなく | 〜ばかりでなく | 普通形 / N / なAな + ばかりでなく | bukan hanya ... melainkan juga ... |
| 〜うちに | 〜うちに | V-辞書形 / V-ている / V-ない / いA / なAな / Nの + うちに | selagi masih dalam keadaan ... |
| 〜最中に | 〜さいちゅうに | V-ている / Nの + 最中に | tepat di tengah-tengah berlangsungnya ... |
| 〜たびに | 〜たびに | V-辞書形 / Nの + たびに | setiap kali melakukan / terjadi ... |
| 〜ついでに | 〜ついでに | V-辞書形 / V-た形 / Nの + ついでに | sekalian, mumpung sedang ... |
| 〜たとたん | 〜たとたん | V-た形 + とたん(に) | begitu selesai ... langsung terjadi ... |
| 〜たばかり | 〜たばかり | V-た形 + ばかり | baru saja selesai melakukan ... |
| 〜てばかりいる | 〜てばかりいる | V-て形 + ばかりいる | melulu melakukan itu terus (kritik) |
| 〜ほど | 〜ほど | V-辞書形 / V-ない形 / いA / N + ほど | sampai-sampai, setingkat dengan ... |
| 〜くらい | 〜くらい | 普通形 / N + くらい(ぐらい) | kira-kira, sampai taraf ... |

## Penjelasan Penggunaan & Contoh
- **〜ばかりでなく** bermakna sama dengan **〜だけでなく**, tetapi terasa lebih formal dan menekankan besarnya tambahan informasi di klausa kedua.
  - この店は安いばかりでなく味も最高です。*(Kono mise wa yasui bakari de naku aji mo saikou desu.)* — Toko ini bukan hanya murah, melainkan rasanya juga luar biasa.
- **〜うちに** memiliki dua nuansa: (1) melakukan sesuatu *sebelum kondisi berubah* ("selagi masih hangat"), dan (2) perubahan tak disadari terjadi selama kondisi berlangsung ("sambil mendengarkan, tertidur").
  - 温かいうちにスープを飲んでください。*(Atatakai uchi ni suupu o nonde kudasai.)* — Silakan minum supnya selagi masih hangat.
- **〜最中に** menandakan suatu kejadian (sering kali tak terduga atau mengganggu) terjadi tepat di puncak berlangsungnya aktivitas lain.
  - 会議の最中に携帯電話が鳴りました。*(Kaigi no saichuu ni keitai denwa ga narimashita.)* — Tepat di tengah-tengah rapat, ponsel berdering.
- **〜たびに** menyatakan hal yang selalu berulang setiap kali pemicunya terjadi. Tidak digunakan untuk rutinitas harian biasa seperti "setiap pagi".
  - この曲を聴くたびに故郷を思い出します。*(Kono kyoku o kiku tabi ni furusato o omoidashimasu.)* — Setiap kali mendengar lagu ini, saya teringat kampung halaman.
- **〜ついでに** menyatakan tindakan tambahan yang dilakukan memanfaatkan kesempatan dari kegiatan utama.
  - 銀行へ行くついでに手紙を出しました。*(Ginkou e iku tsuide ni tegami o dashimashita.)* — Sekalian pergi ke bank, saya mengirimkan surat.
- **〜たとたん** menyatakan kejadian mendadak yang terjadi seketika setelah tindakan pertama selesai. Klausa kedua bukan tindakan yang disengaja oleh pembicara.
  - 窓を開けたとたん、強い風が入ってきた。*(Mado o aketa totan, tsuyoi kaze ga haitte kita.)* — Begitu jendela dibuka, angin kencang langsung masuk.
- **〜たばかり** menunjukkan tindakan baru saja berlalu menurut *perasaan* pembicara (bisa hitungan menit, bulan, atau bahkan setahun jika terasa masih baru).
  - 日本に来たばかりでまだ慣れていません。*(Nihon ni kita bakari de mada narete imasen.)* — Saya baru saja datang ke Jepang jadi belum terbiasa.
- **〜てばかりいる** dipakai untuk mengkritik atau mengeluhkan seseorang yang terus-menerus melakukan satu hal saja.
  - 弟は勉強しないでゲームをしてばかりいる。*(Otouto wa benkyou shinaide geemu o shite bakari iru.)* — Adik laki-laki saya tidak belajar dan melulu bermain gim terus.
- **〜ほど** menyatakan derajat yang sangat tinggi/ekstrem dengan memberi perumpamaan.
  - 昨日は歩けないほど疲れました。*(Kinou wa arukenai hodo tsukaremashita.)* — Kemarin saya lelah sampai-sampai tidak bisa berjalan.
- **〜くらい** menyatakan perkiraan atau taraf suatu perasaan/keadaan (bisa juga bernuansa meremehkan: "cuma segini saja").
  - 泣きたいくらい嬉しかったです。*(Nakitai kurai ureshikatta desu.)* — Saya senang sampai taraf ingin menangis.

## Perbandingan Pola Mirip
- **〜うちに vs 〜最中に**: **うちに** fokus pada kesempatan *sebelum keadaan berubah* (mis. selagi muda, selagi hangat), sedangkan **最中に** fokus pada *interupsi* tepat di tengah acara yang sedang berjalan (mis. saat rapat berlangsung, telepon berbunyi).
- **〜たばかり vs 〜たところ**: **たばかり** bersifat subjektif (datang ke Jepang 3 bulan lalu masih bisa pakai 来たばかり), sedangkan **たところ** bersifat objektif secara waktu (benar-benar baru beberapa detik/menit lalu).
- **〜ほど vs 〜くらい**: Keduanya bisa berarti "sampai taraf ...". **ほど** cenderung dipakai untuk derajat yang besar/ekstrem dan agak formal, sedangkan **くらい** lebih kasual dan sering dipakai untuk derajat ringan atau meremehkan.', 'Hati-hati saat menggunakan 〜たとたん: bagian belakang kalimat TIDAK boleh berupa kalimat perintah, ajakan, atau niat pembicara (salah: 家に帰ったとたん、寝よう). Bagian belakang harus berupa peristiwa yang terjadi secara spontan atau tidak terduga.', '[{"speaker":"A (Budi)","jp":"あ、コンビニへ行くついでにコーヒーを買ってきてもらえますか。","reading":"あ、こんびにへいくついでにこーひーをかってきてもらえますか。","id":"Eh, sekalian pergi ke minimarket, boleh minta tolong belikan kopi?"},{"speaker":"B (Kenji)","jp":"いいよ。でもさっき外に出たとたん、急に雨が降り出したんだ。","reading":"いいよ。でもさっきそとにでたとたん、きゅうにあめがふりだしたんだ。","id":"Boleh. Tapi tadi begitu aku keluar, hujan langsung turun deras."},{"speaker":"A (Budi)","jp":"えっ、本当？じゃあ雨が強くならないうちに行ったほうがいいね。","reading":"えっ、ほんとう？じゃああめがつよくならないうちにいったほうがいいね。","id":"Hah, serius? Kalau begitu lebih baik pergi selagi hujannya belum semakin deras ya."},{"speaker":"B (Kenji)","jp":"うん。最近は雨ばかり降っていて、部屋で寝てばかりいるよ。","reading":"うん。さいきんはあめばかりふっていて、へやでねてばかりいるよ。","id":"Iya. Akhir-akhir ini hujan terus, jadi aku melulu tidur di kamar."}]'::jsonb, 'JLPT N3 tata bahasa うちに 最中に たとたん たばかり ついでに bahasa indonesia'),
('eeed33be-1601-53f8-981d-cf8e37087d19', '27345b73-92e2-5598-9819-11e81a48ac51', 'Mempelajari pola perbandingan ekstrem, perubahan berbanding lurus/bertahap, serta rangkaian lengkap pola わけ (kesimpulan, penyangkalan parsial, larangan moral, dan kemustahilan) beserta はずがない.', '## Fungsi Inti
Pelajaran ini mencakup tiga pilar penting N3: (1) perbandingan tingkat ekstrem dan perubahan proporsional (**〜くらいなら, 〜ほど〜はない, 〜ば〜ほど**), (2) perubahan bertahap yang menyertai perubahan lain (**〜につれて, 〜にしたがって**), dan (3) keluarga pola **〜わけ** yang sangat sering diujikan di JLPT karena maknanya berubah drastis hanya karena perbedaan akhiran.

## Tabel Pola & Rumus Sambungan
| Pola | Cara Baca | Rumus Sambungan | Arti |
| :--- | :--- | :--- | :--- |
| 〜くらいなら | 〜くらいなら | V-辞書形 + くらいなら | daripada ... lebih baik ... |
| 〜ほど〜はない | 〜ほど〜はない | N + ほど + A/V + もの/人 + はない | tidak ada yang se-... seperti ... |
| 〜ば〜ほど | 〜ば〜ほど | V-ば形 + V-辞書形 + ほど / いAければ + いA + ほど | semakin ... maka semakin ... |
| 〜につれて | 〜につれて | V-辞書形 / N + につれて | seiring dengan perubahan ... |
| 〜にしたがって | 〜にしたがって | V-辞書形 / N + にしたがって | mengikuti, sejalan dengan ... |
| 〜わけだ | 〜わけだ | 普通形 / なAな / Nの + わけだ | pantas saja, berarti secara logis |
| 〜わけではない | 〜わけではない | 普通形 / なAな / Nの + わけではない | bukan berarti sepenuhnya ... |
| 〜わけにはいかない | 〜わけにはいかない | V-辞書形 + わけにはいかない | tidak bisa (karena norma/tanggung jawab) |
| 〜わけがない | 〜わけがない | 普通形 / なAな / Nの + わけがない | mustahil, sama sekali tidak mungkin |
| 〜はずがない | 〜はずがない | 普通形 / なAな / Nの + はずがない | seharusnya tidak mungkin terjadi ... |

## Penjelasan Penggunaan & Contoh
- **〜くらいなら** digunakan ketika pembicara sangat enggan melakukan opsi A, sehingga memilih opsi B yang sebenarnya juga berat/ekstrem.
  - 高いタクシーに乗るくらいなら歩いて帰る。*(Takai takushii ni noru kurai nara aruite kaeru.)* — Daripada naik taksi mahal, lebih baik saya pulang jalan kaki.
- **〜ほど〜はない** menyatakan superlatif (yang paling ...) dengan cara menyebut tidak ada hal lain yang setara dengannya.
  - 健康ほど大切なものはありません。*(Kenkou hodo taisetsu na mono wa arimasen.)* — Tidak ada hal yang sepenting kesehatan.
- **〜ば〜ほど** menyatakan hubungan berbanding lurus: semakin meningkat A, semakin meningkat pula B. Untuk kata sifat-な, gunakan **なAなら + なAな + ほど**.
  - 日本語は勉強すればするほど面白い。*(Nihongo wa benkyou sureba suru hodo omoshiroi.)* — Bahasa Jepang semakin dipelajari semakin menarik.
- **〜につれて** menunjukkan perubahan kedua yang muncul secara alami mengikuti perubahan pertama (satu arah, mis. bertambah tua, waktu berlalu).
  - 年を取るにつれて物忘れが増えた。*(Toshi o toru ni tsurete monowasure ga fueta.)* — Seiring bertambahnya usia, sifat pelupa semakin meningkat.
- **〜にしたがって** punya dua fungsi: (1) sejalan dengan perubahan bertahap (lebih formal dari につれて), dan (2) mematuhi petunjuk/peraturan.
  - 北へ行くにしたがって寒くなります。*(Kita e iku ni shitagatte samuku narimasu.)* — Sejalan dengan pergi ke utara, udara menjadi semakin dingin.
- **〜わけだ** mengungkapkan rasa "oh, pantas saja!" atau kesimpulan logis yang ditarik dari fakta sebelumnya.
  - 雪が降っているから寒いわけだ。*(Yuki ga futte iru kara samui wake da.)* — Karena turun salju, pantas saja dingin.
- **〜わけではない** adalah penyangkalan parsial: meluruskan agar pendengar tidak menarik kesimpulan 100% mutlak.
  - 甘いものが嫌いなわけではありません。*(Amai mono ga kirai na wake de wa arimasen.)* — Bukan berarti saya membenci makanan manis.
- **〜わけにはいかない** menyatakan ketidakmungkinan bukan karena tidak mampu secara fisik, melainkan karena alasan moral, janji, atau aturan sosial. Bentuk **V-ないわけにはいかない** berarti "mau tidak mau harus melakukan".
  - 約束したから行かないわけにはいかない。*(Yakusoku shita kara ikanai wake ni wa ikanai.)* — Karena sudah berjanji, saya tidak bisa tidak pergi.
- **〜わけがない** menyatakan penyangkalan sangat kuat bahwa sesuatu itu mustahil terjadi.
  - あんなに優しい彼が嘘をつくわけがない。*(Anna ni yasashii kare ga uso o tsuku wake ga nai.)* — Mustahil dia yang begitu baik hati berbohong.
- **〜はずがない** menyatakan keyakinan logis berdasarkan alasan/bukti objektif bahwa sesuatu seharusnya tidak mungkin terjadi.
  - 鍵をかけたから誰かが入るはずがない。*(Kagi o kaketa kara dareka ga hairu hazu ga nai.)* — Karena sudah dikunci, seharusnya tidak mungkin ada orang masuk.

## Perbandingan Pola Mirip
- **4 Pola わけ sekaligus**:
  - **わけだ** = pantas saja (kesimpulan logis).
  - **わけではない** = bukan berarti sepenuhnya (penyangkalan sebagian).
  - **わけにはいかない** = tidak boleh/tidak bisa karena tanggung jawab sosial.
  - **わけがない** = mustahil (penyangkalan total).
- **〜わけがない vs 〜はずがない**: Keduanya menyangkal kemungkinan. **わけがない** lebih subjektif dan emosional ("mana mungkin dia bohong!"), sedangkan **はずがない** lebih bertumpu pada penalaran logis/fakta ("karena sudah dikunci, seharusnya tak mungkin masuk").
- **〜につれて vs 〜にしたがって**: Untuk makna perubahan seiring waktu keduanya mirip, tetapi hanya **にしたがって** yang bisa dipakai untuk arti "mengikuti aturan/instruksi" (指示にしたがって).', 'Jangan tertukar antara わけではない (bukan berarti...) dan わけがない (mustahil...). Perbedaan satu partikel では vs が mengubah arti kalimat secara total! Juga ingat, setelah につれて dan にしたがって tidak boleh ada kalimat ajakan/perintah karena perubahannya bersifat alami.', '[{"speaker":"A (Siti)","jp":"試験が近づくにつれて、だんだん緊張してきました。","reading":"しけんがちかづくにつれて、だんだんきんちょうしてきました。","id":"Seiring semakin dekatnya ujian, saya perlahan-lahan jadi tegang."},{"speaker":"B (Yamada)","jp":"大丈夫ですよ。毎日あんなに勉強したんだから、落ちるわけがありません。","reading":"だいじょうぶですよ。まいにちあんなにべんきょうしたんだから、おちるわけがありません。","id":"Tenang saja. Karena kamu sudah belajar segiat itu tiap hari, mustahil tidak lulus."},{"speaker":"A (Siti)","jp":"でも、文法は勉強すればするほど難しく感じるんです。","reading":"でも、ぶんぽうはべんきょうすればするほどむずかしくかんじるんです。","id":"Tapi, tata bahasa itu semakin dipelajari rasanya semakin sulit."},{"speaker":"B (Yamada)","jp":"わかります。でもここまで頑張ったから、諦めるわけにはいきませんよ。","reading":"わかります。でもここまでがんばったから、あきらめるわけにはいきませんよ。","id":"Saya mengerti. Tapi karena sudah berjuang sampai sejauh ini, kamu tidak bisa menyerah begitu saja."}]'::jsonb, 'JLPT N3 tata bahasa わけだ わけではない わけにはいかない わけがない ばほど bahasa indonesia'),
('a1fbb94c-1436-58df-b1a7-9602f2651f70', 'e5269886-c45d-51a6-8cc7-2ad88ba9f023', 'Mempelajari pola keyakinan dan pengecualian (pasti, belum tentu, ada risiko, cenderung), keadaan yang terhenti atau dibiarkan, serta akhiran sifat dan target penggunaan.', '## Fungsi Inti
Pelajaran ini menggabungkan pola untuk menyatakan tingkat keyakinan/risiko (**〜に違いない, 〜に決まっている, 〜とは限らない, 〜おそれがある, 〜傾向がある**) dengan akhiran-akhiran produktif N3 (**〜きり, 〜っぱなし, 〜がち, 〜っぽい, 〜向け**) yang sangat sering muncul baik di percakapan santai maupun teks berita.

## Tabel Pola & Rumus Sambungan
| Pola | Cara Baca | Rumus Sambungan | Arti |
| :--- | :--- | :--- | :--- |
| 〜に違いない | 〜にちがいない | 普通形 / なA / N + に違いない | pasti, tidak diragukan lagi ... |
| 〜に決まっている | 〜にきまっている | 普通形 / なA / N + に決まっている | sudah pasti (keyakinan subjektif) |
| 〜とは限らない | 〜とはかぎらない | 普通形 / なA / N + とは限らない | belum tentu selalu demikian |
| 〜おそれがある | 〜おそれがある | V-辞書形 / Nの + おそれがある | ada risiko / kekhawatiran akan ... |
| 〜傾向がある | 〜けいこうがある | V-辞書形 / Nの + 傾向がある | memiliki kecenderungan untuk ... |
| 〜きり | 〜きり | V-た形 / N + きり | sejak itu tidak lagi; hanya ... |
| 〜っぱなし | 〜っぱなし | V-ます形(hilang ます) + っぱなし | dibiarkan begitu saja tanpa dibereskan |
| 〜がち | 〜がち | V-ます形(hilang ます) / N + がち | cenderung sering mengalami (negatif) |
| 〜っぽい | 〜っぽい | N / V-ます形(hilang ます) / いA(hilang い) + っぽい | terlihat seperti; mudah sekali ... |
| 〜向け | 〜むけ | N + 向け(の/に) | dibuat / ditujukan khusus untuk ... |

## Penjelasan Penggunaan & Contoh
- **〜に違いない** menyatakan keyakinan kuat pembicara berdasarkan dugaan atau petunjuk yang ada. Kata benda dan kata sifat-な langsung disambungkan tanpa だ.
  - 犯人はこの中にいるに違いない。*(Hannin wa kono naka ni iru ni chigainai.)* — Pelakunya pasti ada di dalam sini.
- **〜に決まっている** lebih kasual dan lebih subjektif daripada **に違いない**, dipakai saat pembicara merasa yakin sekali menurut pendapat pribadinya.
  - 一生懸命練習したから勝つに決まっている。*(Isshoukenmei renshuu shita kara katsu ni kimatte iru.)* — Karena sudah berlatih keras, sudah pasti akan menang.
- **〜とは限らない** menyangkal anggapan umum dengan menegaskan bahwa selalu ada pengecualian (sering dipasangkan dengan いつも, 必ずしも, みんな).
  - 高いものがいつも良いとは限らない。*(Takai mono ga itsumo ii to wa kagiranai.)* — Barang yang mahal belum tentu selalu bagus.
- **〜おそれがある** adalah ungkapan formal (sering di berita cuaca/ekonomi) untuk menyatakan risiko terjadinya hal buruk.
  - このままだと川が溢れるおそれがある。*(Kono mama da to kawa ga afureru osore ga aru.)* — Jika dibiarkan begini, ada risiko sungai akan meluap.
- **〜傾向がある** menyatakan tren atau pola kecenderungan yang objektif dan teramati secara umum (bisa positif, netral, maupun negatif).
  - 最近、若い人は本を読まない傾向がある。*(Saikin, wakai hito wa hon o yomanai keikou ga aru.)* — Akhir-akhir ini, anak muda memiliki kecenderungan tidak membaca buku.
- **〜きり** setelah V-た berarti "sejak kejadian itu, keadaan tidak berubah/tidak terjadi lagi"; setelah kata benda/bilangan kecil (一人きり, 二人きり) berarti "hanya berdua/sendirian saja".
  - 彼とは去年会ったきり連絡がない。*(Kare to wa kyonen atta kiri renraku ga nai.)* — Sejak bertemu dengannya tahun lalu, tidak ada kabar lagi.
- **〜っぱなし** menggambarkan suatu kondisi yang dibiarkan begitu saja padahal seharusnya dibereskan (lampu menyala, pintu terbuka, berdiri terus).
  - 部屋の電気をつけっぱなしで出かけた。*(Heya no denki o tsukeppanashi de dekaketa.)* — Saya pergi keluar dengan lampu kamar dibiarkan menyala begitu saja.
- **〜がち** menyatakan kecenderungan sering mengalami atau menjadi kondisi yang kurang baik (mudah sakit, sering lupa, sering mendung).
  - 冬は風邪を引きがちなので気をつけて。*(Fuyu wa kaze o hikigachi na no de ki o tsukete.)* — Musim dingin cenderung mudah masuk angin, jadi berhati-hatilah.
- **〜っぽい** berperilaku seperti kata sifat-い; artinya "terlihat mirip/bernuansa ..." (子供っぽい, 黒っぽい) atau "mudah sekali ..." (忘れっぽい, 怒りっぽい).
  - 彼は大人なのにまだ子供っぽい。*(Kare wa otona na noni mada kodomoppoi.)* — Padahal sudah dewasa, dia masih kekanak-kanakan.
- **〜向け** menunjukkan target audiens atau pengguna yang secara sengaja dituju oleh pembuat produk/layanan.
  - これは初心者向けの日本語の教科書です。*(Kore wa shoshinsha muke no Nihongo no kyoukasho desu.)* — Ini adalah buku pelajaran bahasa Jepang yang ditujukan untuk pemula.

## Perbandingan Pola Mirip
- **〜に違いない vs 〜に決まっている**: **に違いない** lebih logis dan bisa dipakai dalam tulisan/berita, sedangkan **に決まっている** lebih emosional/subjektif dan umum dalam percakapan.
- **〜がち vs 〜傾向がある**: **がち** hampir selalu bernuansa negatif/kurang diinginkan dan bisa dipakai untuk individu maupun umum, sedangkan **傾向がある** bersifat netral/objektif seperti laporan data.
- **〜っぽい vs 〜らしい**: **子供っぽい** (kekanak-kanakan) bernuansa kritik pada orang dewasa, sedangkan **子供らしい** (seperti anak-anak sebagaimana mestinya) bernuansa positif/wajar pada anak kecil.', 'Perhatikan perubahan bentuk kata sifat pada 〜っぽい dan 〜がち: 〜っぽい berfungsi seperti kata sifat-い (子供っぽくない, 子供っぽかった), sedangkan 〜がち berfungsi seperti kata sifat-な (病気がちな人, 遅れがちだ). Selain itu, jangan pakai 〜おそれがある untuk hal yang menyenangkan!', '[{"speaker":"A (Budi)","jp":"あ、またエアコンをつけっぱなしで出てきちゃった！最近忘れっぽくて困るよ。","reading":"あ、またえあこんをつけっぱなしででてきちゃった！さいきんわすれっぽくてこまるよ。","id":"Aduh, aku keluar dengan AC dibiarkan menyala lagi! Akhir-akhir ini aku mudah lupa, repot deh."},{"speaker":"B (Ayu)","jp":"疲れているとミスしがちだよね。今月はずっと残業が続いてるからに違いないよ。","reading":"つかれているとみすしがちだよね。こんげつはずっとざんぎょうがつづいてるからにちがいないよ。","id":"Kalau sedang lelah memang cenderung sering bikin salah ya. Pasti karena bulan ini lembur terus."},{"speaker":"A (Budi)","jp":"そうだね。このままだと体調を崩すおそれがあるから、週末は休むよ。","reading":"そうだね。このままだとたいちょうをくずすおそれがあるから、しゅうまつはやすむよ。","id":"Iya sih. Kalau dibiarkan begini ada risiko kondisi badanku drop, jadi akhir pekan nanti aku mau istirahat."},{"speaker":"B (Ayu)","jp":"それがいいよ。あ、この初心者向けのリラックスヨガの本、貸そうか？","reading":"それがいいよ。あ、このしょしんしゃむけのりらっくすよがのほん、かそうか？","id":"Bagus deh. Eh, mau aku pinjami buku yoga relaksasi khusus pemula ini?"}]'::jsonb, 'JLPT N3 tata bahasa に違いない とは限らない がち っぽい っぱなし bahasa indonesia'),
('5a3c326b-be55-53a8-86cb-217b6b47198d', '4387a0db-2ffd-5569-8b3b-31f781ebb743', 'Mempelajari akhiran sifat dan kondisi (cocok, penuh dengan, agak/mulai gejala), kata kerja majemuk aspek tindakan (setengah jalan, tuntas, tiba-tiba mulai, ulangi), serta ungkapan emosi tak tertahankan.', '## Fungsi Inti
Pelajaran ini membahas tiga kelompok ekspresi yang sangat memperkaya kemampuan deskripsi Anda: (1) akhiran kondisi (**〜向き, 〜だらけ, 〜ぎみ**), (2) kata kerja majemuk penanda fase tindakan (**〜かけ, 〜きる, 〜だす, 〜なおす**), dan (3) ungkapan perasaan atau dorongan yang meluap tak terbendung (**〜てたまらない, 〜てしょうがない, 〜ずにはいられない**).

## Tabel Pola & Rumus Sambungan
| Pola | Cara Baca | Rumus Sambungan | Arti |
| :--- | :--- | :--- | :--- |
| 〜向き | 〜むき | N + 向き(の/だ) | cocok / sesuai secara alami untuk ... |
| 〜だらけ | 〜だらけ | N + だらけ | penuh dengan ... (bernuansa negatif) |
| 〜ぎみ | 〜ぎみ | V-ます形(hilang ます) / N + ぎみ | agak merasa / mulai bergejala ... |
| 〜かけ | 〜かけ | V-ます形(hilang ます) + かけ(の/だ) | masih setengah jalan / baru mulai |
| 〜きる | 〜きる | V-ます形(hilang ます) + きる | melakukan sampai tuntas sepenuhnya |
| 〜だす | 〜だす | V-ます形(hilang ます) + だす | tiba-tiba mulai melakukan ... |
| 〜なおす | 〜なおす | V-ます形(hilang ます) + なおす | mengulangi kembali agar lebih baik |
| 〜てたまらない | 〜てたまらない | V-て形 / いAくて / なAで + たまらない | sangat ... sampai tidak tertahankan |
| 〜てしょうがない | 〜てしょうがない | V-て形 / いAくて / なAで + しょうがない | terlalu ... sampai tak berdaya |
| 〜ずにはいられない | 〜ずにはいられない | V-ない形(hilang ない) + ずにはいられない | tidak tahan untuk tidak ... |

## Penjelasan Penggunaan & Contoh
- **〜向き** menunjukkan kecocokan alami dari suatu benda/tempat bagi kategori tertentu (terlepas dari niat awal pembuatnya).
  - このアパートは一人暮らし向きです。*(Kono apaato wa hitorigurashi muki desu.)* — Apartemen ini cocok untuk tinggal sendirian.
- **〜だらけ** menyatakan sesuatu dipenuhi banyak hal yang kotor, mengganggu, atau tidak diinginkan (kesalahan, lumpur, luka, debu).
  - この作文は間違いだらけです。*(Kono sakubun wa machigai darake desu.)* — Karangan ini penuh dengan kesalahan.
- **〜ぎみ** menunjukkan tanda-tanda ringan atau gejala awal dari kondisi yang umumnya kurang baik (agak capek, agak masuk angin, agak telat).
  - 最近ちょっと疲れぎみです。*(Saikin chotto tsukaregimi desu.)* — Akhir-akhir ini saya agak merasa lelah.
- **〜かけ** menyatakan tindakan yang terhenti di tengah jalan (belum selesai) atau baru mulai terjadi (bisa juga dalam bentuk kata kerja **〜かける**).
  - 机の上に飲みかけのコーヒーがある。*(Tsukue no ue ni nomikake no koohii ga aru.)* — Di atas meja ada kopi yang baru diminum sebagian.
- **〜きる** menyatakan penyelesaian total 100% sampai tuntas atau mencapai batas maksimal (読みきる, 食べきる, 疲れきる).
  - 長い小説を一週間で読みきりました。*(Nagai shousetsu o isshuukan de yomikirimashita.)* — Saya berhasil membaca tuntas novel panjang itu dalam satu minggu.
- **〜だす** menyatakan suatu peristiwa atau tindakan yang muncul secara tiba-tiba (hujan mulai turun, tiba-tiba tertawa, tiba-tiba berlari).
  - 急に雨が降りだしました。*(Kyuu ni ame ga furidashimashita.)* — Tiba-tiba hujan mulai turun.
- **〜なおす** berarti mengulang kembali suatu tindakan dari awal demi memperbaiki hasil sebelumnya (書きなおす, 考えなおす, やりなおす).
  - 字が汚かったので書きなおしました。*(Ji ga kitanakatta no de kakinaoshimashita.)* — Karena tulisannya jelek, saya menulisnya ulang.
- **〜てたまらない** menggambarkan perasaan, keinginan, atau sensasi fisik yang luar biasa kuat hingga tak tertahankan.
  - 家族に会いたくてたまらない。*(Kazoku ni aitakute tamaranai.)* — Saya sangat ingin bertemu keluarga sampai tidak tertahankan.
- **〜てしょうがない** (bentuk formal: **〜てしかたがない**) mirip dengan **たまらない**, menyatakan perasaan yang meluap dan sulit dikendalikan dalam percakapan.
  - 明日の面接が心配でしょうがない。*(Ashita no mensetsu ga shinpai de shou ga nai.)* — Saya terlalu khawatir dengan wawancara besok sampai tak tenang.
- **〜ずにはいられない** menyatakan dorongan emosi atau naluri yang begitu kuat sehingga seseorang tidak bisa menahan diri untuk melakukannya. Perhatikan bentuk khusus: **する → せずにはいられない**.
  - その話を聞いて笑わずにはいられなかった。*(Sono hanashi o kiite warawazu ni wa irarenakatta.)* — Mendengar cerita itu, saya tidak tahan untuk tidak tertawa.

## Perbandingan Pola Mirip
- **〜向け (Lesson 5) vs 〜向き**: **向け** = sengaja dirancang/dibuat untuk target tertentu (子供向けのアニメ). **向き** = sifat alaminya cocok untuk target tersebut (この料理は夏向きだ).
- **〜ぎみ vs 〜がち**: **ぎみ** = baru terasa sedikit gejala saat ini (風邪ぎみ = agak mulai flu). **がち** = sudah menjadi kecenderungan berulang kali (風邪を引きがち = sering/mudah kena flu).
- **〜てたまらない vs 〜てしょうがない**: Keduanya sangat mirip untuk perasaan kuat. **てたまらない** sering dipakai untuk sensasi fisik/keinginan (眠くてたまらない, 会いたくてたまらない), sedangkan **てしょうがない** juga bisa dipakai untuk rasa bosan/kesal (暇でしょうがない).', 'Ingat perubahan khusus sebelum 〜ずにはいられない: kata kerja する berubah menjadi せずにはいられない (bukan しずにはいられない), dan 来る (くる) menjadi こずにはいられない. Selain itu, jangan gunakan 〜だらけ untuk hal positif seperti "penuh kebahagiaan"—itu salah nuansa.', '[{"speaker":"A (Dina)","jp":"さっきからずっと咳をしてるけど、風邪ぎみじゃない？","reading":"さっきからずっとせきをしてるけど、かぜぎみじゃない？","id":"Dari tadi kamu batuk terus, bukannya agak mulai masuk angin?"},{"speaker":"B (Rudi)","jp":"うん、最近レポートを書きなおしてばかりで、眠くてたまらないんだ。","reading":"うん、さいきんれぽーとをかきなおしてばかりで、ねむくてたまらないんだ。","id":"Iya, akhir-akhir ini aku terus-terusan menulis ulang laporan, jadi mengantuk sekali tak tertahankan."},{"speaker":"A (Dina)","jp":"ほら、机の上も飲みかけのコーヒーだらけだよ。早く終わらせて休んだほうがいいよ。","reading":"ほら、つくえのうえものみかけのこーひーだらけだよ。はやくおわらせてやすんだほうがいいよ。","id":"Lihat, di atas meja juga penuh gelas kopi yang baru diminum setengah. Lebih baik cepat selesaikan lalu istirahat."},{"speaker":"B (Rudi)","jp":"ありがとう。今日中に全部やりきって、明日はゆっくり寝るよ。","reading":"ありがとう。きょうじゅうにぜんぶやりきって、あしたはゆっくりねるよ。","id":"Terima kasih. Hari ini bakal aku tuntaskan semuanya, lalu besok tidur nyenyak."}]'::jsonb, 'JLPT N3 tata bahasa 向き だらけ ぎみ かけ きる てたまらない ずにはいられない bahasa indonesia'),
('c3530f51-d9a0-5857-ab6a-f48174abf4cc', '03cde45b-a828-5dee-bebe-43c1704c180b', 'Mempelajari ungkapan keterpaksaan (〜しかない), nasihat dan kebenaran umum (〜ものだ・〜ことだ beserta bentuk negatifnya), serta partikel penekanan kuat (〜ばかりか・〜さえ・〜こそ・〜なんて).', '## Fungsi Inti
Pelajaran ini mengajarkan cara memberi nasihat atau penilaian moral secara alami (**〜ものだ, 〜ものではない, 〜ことだ, 〜ことはない**), menyatakan tidak ada pilihan lain (**〜しかない**), serta memperkuat penekanan emosi maupun contoh ekstrem menggunakan **〜ばかりか, 〜さえ, 〜さえ〜ば, 〜こそ, 〜なんて**.

## Tabel Pola & Rumus Sambungan
| Pola | Cara Baca | Rumus Sambungan | Arti |
| :--- | :--- | :--- | :--- |
| 〜しかない | 〜しかない | V-辞書形 + しかない | tidak ada pilihan lain selain ... |
| 〜ものだ | 〜ものだ | V-辞書形 / V-た形 / A + ものだ | memang sewajarnya; dulu sering ... |
| 〜ものではない | 〜ものではない | V-辞書形 + ものではない | tidak pantas, sebaiknya tidak ... |
| 〜ことだ | 〜ことだ | V-辞書形 / V-ない形 + ことだ | sebaiknya melakukan ... (nasihat) |
| 〜ことはない | 〜ことはない | V-辞書形 + ことはない | tidak perlu sampai melakukan ... |
| 〜ばかりか | 〜ばかりか | 普通形 / N / なAな + ばかりか | jangankan ... bahkan sampai ... |
| 〜さえ | 〜さえ | N + (partikel) + さえ | bahkan ... sekalipun |
| 〜さえ〜ば | 〜さえ〜ば | N + さえ + V-ば形 / V-ます形 + さえすれば | asalkan ... saja sudah cukup |
| 〜こそ | 〜こそ | N / V-て形 + こそ | justru inilah yang paling ... |
| 〜なんて | 〜なんて | 普通形 / N + なんて | hal seperti ... (heran / meremehkan) |

## Penjelasan Penggunaan & Contoh
- **〜しかない** dipakai ketika tidak ada opsi lain yang tersisa selain melakukan tindakan tersebut.
  - 終電を逃したので歩いて帰るしかない。*(Shuuden o nogashita no de aruite kaeru shika nai.)* — Karena ketinggalan kereta terakhir, tidak ada pilihan selain jalan kaki pulang.
- **〜ものだ** punya tiga fungsi utama: (1) kebenaran umum/rasa kagum (時間が経つのは早いものだ), (2) norma/nasihat umum (目上の人には敬語を使うものだ), dan (3) kenangan masa lalu yang sering dilakukan (bentuk V-たものだ: 子供の頃よく遊んだものだ).
  - 時間が経つのは本当に早いものだ。*(Jikan ga tatsu no wa hontou ni hayai mono da.)* — Berlalunya waktu memang sungguh cepat ya.
- **〜ものではない** adalah larangan halus/nasihat berdasarkan etika dan norma umum ("tidak pantas...").
  - 人の悪口を言うものではありません。*(Hito no waruguchi o iu mono de wa arimasen.)* — Tidak pantas membicarakan keburukan orang lain.
- **〜ことだ** digunakan untuk memberi saran konkret atau poin terpenting agar suatu tujuan tercapai.
  - 上達したければ毎日練習することだ。*(Joutatsu shitakereba mainichi renshuu suru koto da.)* — Jika ingin mahir, sebaiknya berlatih setiap hari.
- **〜ことはない** berarti "tidak perlu melakukan itu" karena tidak ada alasannya (berbeda dari larangan).
  - まだ時間があるから急ぐことはない。*(Mada jikan ga aru kara isogu koto wa nai.)* — Masih ada waktu, jadi tidak perlu terburu-buru.
- **〜ばかりか** menekankan peningkatan tingkat: bukan hanya A, bahkan hal B yang lebih besar/mengejutkan pun terjadi.
  - 彼は漢字が読めないばかりか書けもしない。*(Kare wa kanji ga yomenai bakari ka kake mo shinai.)* — Dia jangankan tidak bisa membaca kanji, menulis pun tidak bisa.
- **〜さえ** mengambil satu contoh paling dasar atau ekstrem untuk menyiratkan keseluruhan (menggantikan partikel は, が, を).
  - 忙しくて水を飲む時間さえありません。*(Isogashikute mizu o nomu jikan sae arimasen.)* — Saking sibuknya, bahkan waktu untuk minum air pun tidak ada.
- **〜さえ〜ば** menunjukkan satu syarat minimal yang bila terpenuhi, hasilnya sudah pasti tercapai.
  - 薬を飲みさえすればすぐ治ります。*(Kusuri o nomi sae sureba sugu naorimasu.)* — Asalkan minum obat saja, pasti segera sembuh.
- **〜こそ** memberikan penekanan kuat pada kata sebelumnya ("justru inilah..."). Sangat umum dalam salam dan kalimat motivasi.
  - こちらこそよろしくお願いします。*(Kochira koso yoroshiku onegai shimasu.)* — Justru saya yang mohon kerja samanya.
- **〜なんて** adalah bentuk percakapan dari など atau ということは, dipakai untuk mengekspresikan keterkejutan, ketidakpercayaan, atau merendahkan sesuatu.
  - 彼が結婚するなんて知らなかった。*(Kare ga kekkon suru nante shiranakatta.)* — Saya tidak tahu kalau hal seperti dia menikah akan terjadi.

## Perbandingan Pola Mirip
- **〜ものだ vs 〜ことだ (sebagai nasihat)**: **ものだ** berdasarkan akal sehat atau norma umum masyarakat ("sewajarnya..."), sedangkan **ことだ** adalah saran langsung dari pembicara untuk situasi tertentu ("sebaiknya kamu...").
- **〜ものではない vs 〜ことはない**: **ものではない** = "tidak pantas / jangan lakukan" (larangan moral), sedangkan **ことはない** = "tidak perlu lakukan" (tidak wajib, bukan dilarang).
- **〜ばかりか vs 〜ばかりでなく**: Keduanya berarti "bukan hanya... tetapi juga...". **ばかりか** membawa nuansa keterkejutan lebih kuat karena bagian keduanya jauh di luar dugaan.', 'Perhatikan penempatan partikel pada 〜さえ: partikel は, が, を DIHILANGKAN saat bertemu さえ (bukan 水をさえ, melainkan 水さえ), sedangkan partikel lain seperti に, で, から tetap dipertahankan (子供にさえ). Bedakan juga ことはない (tidak perlu) dengan ことがない (tidak pernah)!', '[{"speaker":"A (Budi)","jp":"試験に落ちたなんて信じられないよ。もう諦めるしかないのかな。","reading":"しけんにおちたなんてしんじられないよ。もうあきらめるしかないのかな。","id":"Tidak menyangka aku bisa gagal ujian. Apa tidak ada pilihan lain selain menyerah ya?"},{"speaker":"B (Sensei)","jp":"そんなに落ち込むことはないですよ。失敗は誰にでもあるものです。","reading":"そんなにおちこむことはないですよ。しっぱいはだれにでもあるものです。","id":"Tidak perlu sampai sedih begitu. Kegagalan adalah hal yang wajar terjadi pada siapa saja."},{"speaker":"A (Budi)","jp":"でも、次のテストまで時間がないんです。","reading":"でも、つぎのてすとまでじかんがないんです。","id":"Tapi, sampai tes berikutnya waktunya tinggal sedikit."},{"speaker":"B (Sensei)","jp":"毎日少しずつ復習しさえすれば大丈夫。今度こそ合格しましょう！","reading":"まいにちすこしずつふくしゅうしさえすればだいじょうぶ。こんどこそごうかくしましょう！","id":"Asalkan mengulas sedikit demi sedikit setiap hari, pasti aman. Kali ini justru harus lulus!"}]'::jsonb, 'JLPT N3 tata bahasa しかない ものだ ことだ さえ こそ なんて bahasa indonesia'),
('e600d344-994a-576f-b3c9-13992739acac', 'a319578d-7ba2-505c-ac2c-22093c88029c', 'Mempelajari ungkapan percakapan kasual (〜っけ・〜って), tekad pembuktian (〜てみせる), serta 7 pola formal berbasis kata benda (berpusat pada, dimulai dari, berdasarkan, berlandaskan, mengikuti jalur, melalui/sepanjang).', '## Fungsi Inti
Pelajaran ini memadukan ekspresi lisan yang sangat natural (**〜っけ, 〜って, 〜てみせる**) dengan rangkaian pola formal bergaya tulisan/berita (**〜を中心に, 〜をはじめ, 〜をもとに, 〜に基づいて, 〜に沿って, 〜を通じて, 〜を通して**) yang wajib dikuasai untuk memahami teks bacaan JLPT N3.

## Tabel Pola & Rumus Sambungan
| Pola | Cara Baca | Rumus Sambungan | Arti |
| :--- | :--- | :--- | :--- |
| 〜っけ | 〜っけ | 普通形 (terutama た形) + っけ | ya kan? (mengingat kembali) |
| 〜って | 〜って | 普通形 / N + って | katanya ...; yang disebut ... (kasual) |
| 〜てみせる | 〜てみせる | V-て形 + みせる | membuktikan dengan melakukan langsung |
| 〜を中心に | 〜をちゅうしんに | N + を中心に(して) | berpusat pada, fokus utama pada ... |
| 〜をはじめ | 〜をはじめ | N + をはじめ(として) | dimulai dari ... (sebagai contoh utama) |
| 〜をもとに | 〜をもとに | N + をもとに(して) | berdasarkan bahan / ide dasar ... |
| 〜に基づいて | 〜にもとづいて | N + に基づいて | berlandaskan fakta, hukum, atau data |
| 〜に沿って | 〜にそって | N + に沿って | mengikuti jalur, rencana, atau kebijakan |
| 〜を通じて | 〜をつうじて | N + を通じて | melalui perantara; sepanjang waktu |
| 〜を通して | 〜をとおして | N + を通して | lewat sarana aktif; selama kurun waktu |

## Penjelasan Penggunaan & Contoh
- **〜っけ** dipakai dalam percakapan santai saat pembicara berusaha mengingat kembali informasi yang pernah diketahui sebelumnya, baik bertanya pada diri sendiri maupun pada teman.
  - 明日の集合時間は何時だったっけ。*(Ashita no shuugou jikan wa nanji datta kke.)* — Jam kumpul besok jam berapa, ya?
- **〜って** adalah bentuk kasual dari と (kutipan/kabar: "katanya"), という, atau というのは (penanda topik: "yang namanya...").
  - 明日は雨が降るって聞いたよ。*(Ashita wa ame ga furu tte kiita yo.)* — Aku dengar katanya besok bakal turun hujan, lho.
- **〜てみせる** menunjukkan tekad kuat pembicara untuk melakukan sesuatu demi membuktikan kemampuannya di hadapan orang lain.
  - 次の試合では必ず勝ってみせます。*(Tsugi no shiai de wa kanarazu katte misemasu.)* — Di pertandingan berikutnya, saya pasti akan membuktikan bisa menang.
- **〜を中心に** menjadikan suatu tempat, orang, atau topik sebagai titik fokus utama dari suatu kegiatan atau fenomena.
  - 東京を中心に地震が起きました。*(Toukyou o chuushin ni jishin ga okimashita.)* — Gempa bumi terjadi berpusat di Tokyo.
- **〜をはじめ** mengangkat satu contoh yang paling terkenal/representatif, lalu menyiratkan masih banyak contoh serupa lainnya.
  - 日本には東京をはじめ大きな都市が多い。*(Nihon ni wa Toukyou o hajime ookina toshi ga ooi.)* — Di Jepang banyak kota besar, dimulai dari Tokyo dan lainnya.
- **〜をもとに** menunjukkan bahan dasar, kisah, atau ide awal yang diolah menjadi suatu karya baru (film, novel, desain).
  - この映画は実話をもとに作られました。*(Kono eiga wa jitsuwa o moto ni tsukuraremashita.)* — Film ini dibuat berdasarkan kisah nyata.
- **〜に基づいて** menunjukkan keputusan, tindakan, atau analisis yang berpegang ketat pada data objektif, hukum, atau aturan resmi.
  - 調査の結果に基づいて計画を立てます。*(Chousa no kekka ni motozuite keikaku o tatemasu.)* — Menyusun rencana berlandaskan hasil survei.
- **〜に沿って** berarti (1) bergerak menyusuri tempat memanjang (sungai, rel, jalan), atau (2) bertindak sesuai dengan rencana/kebijakan/harapan.
  - 川に沿って桜の木が並んでいます。*(Kawa ni sotte sakura no ki ga narande imasu.)* — Pohon sakura berjajar mengikuti aliran sungai.
- **〜を通じて** menyatakan (1) sarana/perantara yang sifatnya alami atau pasif, dan (2) keseluruhan rentang waktu (sepanjang tahun/hidup).
  - ここは一年を通じて温暖な気候です。*(Koko wa ichinen o tsuujite ondan na kikou desu.)* — Tempat ini beriklim hangat sepanjang tahun.
- **〜を通して** mirip dengan **を通じて**, tetapi untuk makna perantara lebih menekankan peran aktif sarana/pengalaman yang dipakai.
  - ボランティアを通して多くの人と出会った。*(Borantia o tooshite ooku no hito to deatta.)* — Lewat kegiatan sukarela, saya bertemu banyak orang.

## Perbandingan Pola Mirip
- **〜をもとに vs 〜に基づいて**: **をもとに** dipakai untuk karya kreatif yang *terinspirasi* dari bahan dasar (novel berdasarkan kisah nyata), sedangkan **に基づいて** dipakai untuk hal yang *patuh secara ketat* pada fakta/hukum/data (keputusan berdasarkan hasil survei).
- **〜を通じて vs 〜を通して**: Untuk makna rentang waktu (一年を通じて / 一年を通して), keduanya hampir selalu bisa saling menggantikan. Untuk makna perantara, **を通して** terasa lebih aktif/langsung ("lewat pengalaman ini saya belajar"), sedangkan **を通じて** lebih netral/formal ("melalui internet berita tersebar").
- **〜てみる (N4) vs 〜てみせる (N3)**: **てみる** = mencoba melakukan, sedangkan **てみせる** = membuktikan/menunjukkan dengan tekad kuat bahwa dirinya bisa melakukannya.', 'Perhatikan partikel penghubung masing-masing pola agar tidak tertukar di soal isian JLPT: を中心に, をはじめ, をもとに, を通じて, を通して semuanya memakai を, sedangkan に基づいて dan に沿って memakai に. Jika memodifikasi kata benda, tambahkan の (contoh: を中心とした, に基づいた, に沿った).', '[{"speaker":"A (Andi)","jp":"あれ、今度の映画祭っていつからだったっけ？","reading":"あれ、こんどのえいがさいっていつからだったっけ？","id":"Eh, festival film nanti mulai kapan ya?"},{"speaker":"B (Mika)","jp":"来週の土曜日からだよ。実話をもとにした作品を中心に上映するんだって。","reading":"らいしゅうのどようびからだよ。じつわをもとにしたさくひんをちゅうしんにじょうえいするんだって。","id":"Mulai Sabtu minggu depan. Katanya fokus menayangkan karya-karya berdasarkan kisah nyata."},{"speaker":"A (Andi)","jp":"面白そうだね！映画を通して日本の歴史も学べそう。","reading":"おもしろそうだね！えいがをとおしてにほんのれきしもまなべそう。","id":"Kelihatannya menarik ya! Lewat film sepertinya kita juga bisa belajar sejarah Jepang."},{"speaker":"B (Mika)","jp":"うん、有名な監督をはじめゲストもたくさん来るらしいよ。","reading":"うん、ゆうめいなかんとくをはじめげすともたくさんくるらしいよ。","id":"Iya, kabarnya bakal banyak tamu yang datang, dimulai dari sutradara terkenal dan lainnya."}]'::jsonb, 'JLPT N3 tata bahasa を中心に をはじめ をもとに に基づいて を通じて を通して bahasa indonesia'),
('7e654123-40a3-56a7-8362-295481fa800e', '5ead78df-3ba0-54c2-b88f-467ca42a311a', 'Mempelajari pola rentang waktu/wilayah (〜にわたって・〜にかけて) serta berbagai pola pertentangan dan kontras dua sisi dengan nuansa formal, netral, hingga nada mengkritik.', '## Fungsi Inti
Pelajaran ini membuka Unit 2 N3 dengan dua pola cakupan rentang (**〜にわたって, 〜にかけて**) dan delapan pola pertentangan/kontras (**〜からといって, 〜にもかかわらず, 〜わりに, 〜くせに, 〜ものの, 〜ながらも, 〜一方で, 〜反面**). Di level N3, Anda tidak cukup hanya tahu arti "walaupun/tetapi", melainkan harus memahami *nuansa sikap pembicara* di balik setiap pola.

## Tabel Pola & Rumus Sambungan
| Pola | Cara Baca | Rumus Sambungan | Arti |
| :--- | :--- | :--- | :--- |
| 〜にわたって | 〜にわたって | N + にわたって | meliputi rentang waktu / area luas |
| 〜にかけて | 〜にかけて | N1 + から + N2 + にかけて | dari suatu waktu/tempat hingga ... |
| 〜からといって | 〜からといって | 普通形 + からといって | meskipun beralasan ... tidak berarti ... |
| 〜にもかかわらず | 〜にもかかわらず | 普通形 / なA / N + にもかかわらず | walaupun demikian, terlepas dari ... |
| 〜わりに | 〜わりに | 普通形 / なAな / Nの + わりに | padahal bila dibanding standarnya ... |
| 〜くせに | 〜くせに | 普通形 / なAな / Nの + くせに | padahal ... (nada menyalahkan/kesal) |
| 〜ものの | 〜ものの | 普通形 / なAな + ものの | memang benar ... namun kenyataannya ... |
| 〜ながらも | 〜ながらも | V-ます形(hilang ます) / いA / なA / N + ながらも | meskipun berada dalam keadaan ... |
| 〜一方で | 〜いっぽうで | 普通形 / なAな / Nの + 一方で | di satu sisi ... di sisi lain ... |
| 〜反面 | 〜はんめん | 普通形 / なAな / Nの + 反面 | di sisi sebaliknya, di lain pihak |

## Penjelasan Penggunaan & Contoh
- **〜にわたって** menekankan betapa luas atau panjangnya suatu rentang waktu, area, jumlah, atau bidang.
  - 会議は三時間にわたって行われた。*(Kaigi wa sanjikan ni watatte okonawareta.)* — Rapat berlangsung meliputi rentang waktu tiga jam.
- **〜にかけて** selalu berpasangan dengan **から** (N1からN2にかけて) untuk menyebut rentang waktu atau wilayah yang batasnya tidak persis tegas (sering dalam prakiraan cuaca).
  - 今夜から明日の朝にかけて雪が降るでしょう。*(Konya kara ashita no asa ni kakete yuki ga furu deshou.)* — Dari malam ini hingga besok pagi mungkin akan turun salju.
- **〜からといって** menyangkal kesimpulan terburu-buru dari suatu alasan (hampir selalu diakhiri bentuk negatif seperti わけではない, とは限らない, ない).
  - お金があるからといって幸せとは限らない。*(Okane ga aru kara to itte shiawase to wa kagiranai.)* — Meskipun punya uang, tidak berarti pasti bahagia.
- **〜にもかかわらず** adalah bentuk formal dari **のに** untuk menyatakan hasil yang sangat bertolak belakang dari dugaan awal.
  - 大雨にもかかわらず試合は行われた。*(Ooame ni mo kakawarazu shiai wa okonawareta.)* — Walaupun hujan lebat, pertandingan tetap dilaksanakan.
- **〜わりに** membandingkan kenyataan dengan standar umum yang biasanya diharapkan dari kategori tersebut ("murah tapi enak", "sudah tua tapi lincah").
  - このレストランは安いわりに美味しい。*(Kono resutoran wa yasui wari ni oishii.)* — Restoran ini enak padahal harganya murah.
- **〜くせに** mengungkapkan rasa kesal, meremehkan, atau mengkritik seseorang yang sikapnya tidak sesuai dengan keadaannya. Jangan gunakan untuk memuji atau untuk atasan!
  - 自分もできないくせに文句ばかり言う。*(Jibun mo dekinai kuse ni monku bakari iu.)* — Padahal diri sendiri juga tidak bisa, malah mengeluh terus.
- **〜ものの** mengakui kebenaran fakta pertama, tetapi langsung diikuti kenyataan kedua yang kurang memuaskan atau tidak sesuai harapan.
  - 春になったものの、まだ寒い日が続く。*(Haru ni natta mono no, mada samui hi ga tsuzuku.)* — Memang sudah masuk musim semi, namun hari-hari dingin masih berlanjut.
- **〜ながらも** menyatakan dua sifat atau kondisi berlawanan yang ada bersamaan pada subjek yang sama (sering dengan kata kerja keadaan seperti 知る, 思う, 言う).
  - 狭いながらも楽しい我が家です。*(Semai nagara mo tanoshii wagaya desu.)* — Meskipun sempit, rumah kami sangat menyenangkan.
- **〜一方で** memaparkan dua sisi berbeda atau dua aktivitas yang berjalan berdampingan dari satu topik/subjek.
  - 便利な一方で、危険な面もあります。*(Benri na ippou de, kiken na men mo arimasu.)* — Di satu sisi praktis, di sisi lain ada juga sisi berbahayanya.
- **〜反面** menyoroti secara tajam dua sifat yang saling bertolak belakang (kelebihan vs kekurangan) pada satu objek yang sama.
  - この仕事は給料が高い反面、とても忙しい。*(Kono shigoto wa kyuuryou ga takai hanmen, totemo isogashii.)* — Pekerjaan ini gajinya tinggi, di sisi sebaliknya sangat sibuk.

## Perbandingan Pola Mirip
- **〜にわたって vs 〜にかけて**: **にわたって** menekankan *keseluruhan rentang luas* (3 jam penuh, seluruh wilayah), sedangkan **にかけて** fokus pada *titik awal hingga akhir* yang kira-kira (dari malam ini sampai besok pagi).
- **〜わりに vs 〜くせに**: **わりに** bernuansa objektif/kagum (bisa positif maupun negatif), sedangkan **くせに** selalu bernuansa kesal/mengkritik orang lain (subjek klausa 1 dan 2 harus orang yang sama).
- **〜一方で vs 〜反面**: **反面** khusus untuk dua sisi yang *berlawanan* (plus dan minus), sedangkan **一方で** lebih luas—bisa dua sisi berlawanan, bisa juga dua hal yang sama-sama positif/paralel ("bekerja di kantor sambil kuliah").', 'Perhatikan pola pasangan wajib! 〜からといって hampir selalu berpasangan dengan akhir kalimat negatif (〜ない, 〜わけではない, 〜とは限らない). Lalu, hati-hati dengan 〜くせに: karena nadanya tajam dan menyalahkan, pola ini tidak pernah dipakai untuk memuji orang lain.', '[{"speaker":"A (Tono)","jp":"今夜から明日の朝にかけて強い雨が降るらしいよ。","reading":"こんやからあしたのあさにかけてつよいあめがふるらしいよ。","id":"Katanya dari malam ini sampai besok pagi bakal turun hujan deras lho."},{"speaker":"B (Hana)","jp":"えっ、明日は大雨にもかかわらずイベントをやるのかな。","reading":"えっ、あしたはおおあめにもかかわらずいべんとをやるのかな。","id":"Hah, apa besok acaranya tetap dilaksanakan walaupun hujan lebat?"},{"speaker":"A (Tono)","jp":"屋内だから開催するみたい。あの会場は狭いながらも駅から近くて便利だよ。","reading":"おくないだからかいさいするみたい。あのかいじょうはせまいながらもえきからちかくてべんりだよ。","id":"Sepertinya tetap jalan karena di dalam ruangan. Gedung itu meskipun sempit, dekat stasiun jadi praktis."},{"speaker":"B (Hana)","jp":"なるほど。便利な一方で、人が多くて混みそうだね。","reading":"なるほど。べんりないっぽうで、ひとがおおくてこみそうだね。","id":"Oh begitu. Di satu sisi praktis, tapi di sisi lain sepertinya bakal ramai penuh orang ya."}]'::jsonb, 'JLPT N3 tata bahasa にわたって にかけて にもかかわらず わりに くせに 反面 bahasa indonesia'),
('973e4580-c849-5cc8-90ae-f4056440e6e1', 'd6c97b70-0a12-5000-b569-27e8e74b3d91', 'Mempelajari pola pengingkaran ekstrem (〜どころか), cakupan dan pengecualian (〜に限らず・〜に限って), ungkapan formal lokasi/isu/perubahan (〜において・〜における・〜をめぐって・〜に伴って), serta pola tahapan waktu (〜上で・〜た上で・〜ところに).', '## Fungsi Inti
Pelajaran ini banyak memuat tata bahasa bergaya resmi yang menjadi langganan bagian membaca (*dokkai*) JLPT N3, seperti **〜において, 〜における, 〜をめぐって, 〜に伴って**, ditambah pola penekanan kontras (**〜どころか**), batasan (**〜に限らず, 〜に限って**), serta urutan tindakan (**〜上で, 〜た上で, 〜ところに**).

## Tabel Pola & Rumus Sambungan
| Pola | Cara Baca | Rumus Sambungan | Arti |
| :--- | :--- | :--- | :--- |
| 〜どころか | 〜どころか | 普通形 / なA / N + どころか | jangankan ... malah jauh sebaliknya |
| 〜に限らず | 〜にかぎらず | N + に限らず | tidak terbatas hanya pada ... saja |
| 〜に限って | 〜にかぎって | N + に限って | khusus pada saat / orang itu saja |
| 〜において | 〜において | N + において | di tempat, bidang, atau situasi (formal) |
| 〜における | 〜における | N1 + における + N2 | yang berada di bidang / tempat ... |
| 〜をめぐって | 〜をめぐって | N + をめぐって | seputar, memperdebatkan suatu isu |
| 〜に伴って | 〜にともなって | V-辞書形 / N + に伴って | seiring terjadinya perubahan besar ... |
| 〜上で | 〜うえで | V-辞書形 / Nの + 上で | dalam hal, demi tujuan ... |
| 〜た上で | 〜たうえで | V-た形 / Nの + 上で | setelah selesai ... barulah melakukan ... |
| 〜ところに | 〜ところに | V-辞書形 / V-ている / V-た形 + ところに | tepat ketika sedang ... hal lain terjadi |

## Penjelasan Penggunaan & Contoh
- **〜どころか** menyangkal keras pernyataan pertama, lalu memaparkan kenyataan kedua yang jauh lebih buruk atau justru bertolak belakang total.
  - 漢字どころかひらがなもまだ書けない。*(Kanji dokoro ka hiragana mo mada kakenai.)* — Jangankan kanji, hiragana saja masih belum bisa menulis.
- **〜に限らず** menyatakan bahwa suatu hal berlaku luas dan tidak dibatasi pada kelompok tertentu saja (biasanya diikuti partikel も di klausa kedua).
  - このアニメは子供に限らず大人にも人気だ。*(Kono anime wa kodomo ni kagirazu otona ni mo ninki da.)* — Anime ini populer tidak terbatas pada anak-anak, tetapi juga orang dewasa.
- **〜に限って** punya dua penggunaan populer: (1) kejadian sial yang kebetulan muncul tepat di saat tertentu ("khusus di hari tidak bawa payung, malah hujan"), dan (2) keyakinan pengecualian terhadap seseorang ("khusus dia, mustahil berbuat begitu").
  - 傘を持たない日に限って雨が降る。*(Kasa o motanai hi ni kagitte ame ga furu.)* — Khusus di hari saya tidak membawa payung, hujan malah turun.
- **〜において** adalah versi formal dari partikel **で** untuk menunjukkan tempat, waktu/era, atau bidang tertentu dalam berita, pengumuman, dan karya tulis.
  - 式は市民ホールにおいて行われます。*(Shiki wa shimin hooru ni oite okonawaremasu.)* — Upacara dilaksanakan di balai warga.
- **〜における** adalah bentuk modifikasi kata benda dari **〜において** (harus langsung diikuti kata benda di belakangnya).
  - 現代社会における教育の役割は大きい。*(Gendai shakai ni okeru kyouiku no yakuwari wa ookii.)* — Peran pendidikan dalam masyarakat modern sangat besar.
- **〜をめぐって** menggambarkan berbagai pihak yang saling berdebat, berselisih, atau bertukar pendapat seputar satu topik/isu tertentu.
  - 新しい法律をめぐって議論が続いている。*(Atarashii houritsu o megutte giron ga tsuzuite iru.)* — Perdebatan terus berlangsung seputar undang-undang baru.
- **〜に伴って** adalah bentuk formal untuk menyatakan perubahan kedua (skala sosial, ekonomi, atau alam) yang menyertai perubahan besar pertama.
  - 人口の増加に伴って住宅が不足している。*(Jinkou no zouka ni tomonatte juutaku ga fusoku shite iru.)* — Seiring meningkatnya populasi, perumahan mengalami kekurangan.
- **〜上で** (dengan V-辞書形 atau Nの) menyatakan konteks atau tujuan yang ingin dicapai ketika menilai pentingnya suatu hal.
  - 健康を保つ上で睡眠はとても重要だ。*(Kenkou o tamotsu ue de suimin wa totemo juuyou da.)* — Dalam hal menjaga kesehatan, tidur sangatlah penting.
- **〜た上で** (dengan V-た形) menyatakan bahwa tindakan pertama diselesaikan dulu sebagai persiapan matang, barulah tindakan kedua dilakukan.
  - 家族とよく相談した上で返事をします。*(Kazoku to yoku soudan shita ue de henji o shimasu.)* — Setelah berdiskusi baik-baik dengan keluarga, baru saya beri jawaban.
- **〜ところに** menyatakan sebuah peristiwa (telepon masuk, tamu datang) terjadi tepat pada momen tertentu (baru mau berangkat, sedang makan, atau baru saja pulang).
  - 出かけようとしたところに電話がかかってきた。*(Dekakeyou to shita tokoro ni denwa ga kakatte kita.)* — Tepat ketika saya hendak keluar, telepon masuk.

## Perbandingan Pola Mirip
- **〜において vs 〜における**: Keduanya sama arti, bedanya hanya posisi tata bahasa! **において** diikuti kata kerja/kalimat (ホールにおいて行われる), sedangkan **における** wajib diikuti kata benda (現代社会における教育).
- **〜上で (V-辞書形) vs 〜た上で (V-た形)**: Perbedaan bentuk kata kerja mengubah maknanya. **V-辞書形 + 上で** = "dalam hal / demi ...", sedangkan **V-た形 + 上で** = "setelah menyelesaikan ... barulah ...".
- **〜どころか vs 〜ばかりか**: **ばかりか** menambahkan hal di arah yang sama ("bukan hanya tidak bisa baca, menulis pun tidak bisa"), sedangkan **どころか** bisa menyangkal total ke arah yang ekstrem berlawanan ("jangankan panas, malah dingin sekali").', 'Di ujian JLPT, pasangan 〜において vs 〜における dan 〜上で vs 〜た上で sangat sering dijadikan soal jebakan. Selalu cek kata tepat setelah titik-titik (jika kata benda pilih における) dan bentuk kata kerja sebelum 上で (kamus vs bentuk た) untuk memastikan maknanya.', '[{"speaker":"A (Budi)","jp":"出かけようとしたところに急にメールが来て、びっくりしたよ。","reading":"でかけようとしたところにきゅうにめーるがきて、びっくりしたよ。","id":"Tepat ketika aku mau berangkat, tiba-tiba ada email masuk, kaget deh."},{"speaker":"B (Sato)","jp":"急いでいる時に限ってそういうことが起きるよね。何のメールだったの？","reading":"いそいでいるときにかぎってそういうことがおきるよね。なんのめーるだったの？","id":"Khusus saat sedang terburu-buru memang sering terjadi hal begitu ya. Email tentang apa?"},{"speaker":"A (Budi)","jp":"新しいプロジェクトをめぐって会議の日程が変わったんだ。資料を確認した上で返信しなきゃ。","reading":"あたらしいぷろじぇくとをめぐってかいぎのにっていがかわったんだ。しりょうをかくにんしたうえでへんしんしなきゃ。","id":"Jadwal rapat seputar proyek baru berubah. Aku harus membalas setelah mengecek dokumennya dulu."},{"speaker":"B (Sato)","jp":"大変だね。でも、仕事を進める上で事前確認は大事だから頑張って！","reading":"たいへんだね。でも、しごとをすすめるうえでじぜんかくにんはだいじだからがんばって！","id":"Repot ya. Tapi dalam hal memajukan pekerjaan, pengecekan awal itu penting, jadi semangat ya!"}]'::jsonb, 'JLPT N3 tata bahasa どころか に限らず に限って において をめぐって た上で bahasa indonesia'),
('f0d92417-34d0-50b4-b5c6-c4290c4541b5', '3e6c3dcc-78d2-51ac-8461-c8c6ac248ba4', 'Mempelajari pola nyaris terjadi (〜ところだった), penyesalan sebab kecil (〜ばかりに), dasar kesimpulan (〜ことから), seruan emosi (〜ことに・〜ことか), penyangkalan ganda & syarat mutlak (〜ないことはない・〜ないことには), serta kemungkinan logis (〜ほかない・〜得る・〜得ない).', '## Fungsi Inti
Pelajaran ini menyajikan pola-pola ekspresif yang kaya nuansa emosi dan logika—mulai dari rasa lega karena nyaris celaka (**〜ところだった**), penyesalan (**〜ばかりに**), seruan kagum/terkejut (**〜ことに, 〜ことか**), hingga pola logika formal seperti pengingkaran ganda (**〜ないことはない**), syarat mutlak (**〜ないことには**), dan kemungkinan objektif (**〜得る, 〜得ない**).

## Tabel Pola & Rumus Sambungan
| Pola | Cara Baca | Rumus Sambungan | Arti |
| :--- | :--- | :--- | :--- |
| 〜ところだった | 〜ところだった | V-辞書形 + ところだった | hampir saja terjadi (untung tidak) |
| 〜ばかりに | 〜ばかりに | 普通形 / なAな + ばかりに | hanya gara-gara satu hal berakibat buruk |
| 〜ことから | 〜ことから | 普通形 / なAな / Nである + ことから | dari fakta tersebut maka disimpulkan ... |
| 〜ことに | 〜ことに | いA / なAな / V-た形 + ことに | sungguh ... (emosi pembicara di awal) |
| 〜ことか | 〜ことか | Kata tanya + 普通形 + ことか | betapa ... sungguh luar biasa (seruan) |
| 〜ないことはない | 〜ないことはない | V-ない形 / いAくない / なAじゃない + ことはない | bukan berarti tidak bisa / mustahil |
| 〜ないことには | 〜ないことには | V-ない形 / いAくない + ことには | kalau tidak ... dulu, tidak akan bisa ... |
| 〜ほかない | 〜ほかない | V-辞書形 + ほか(は)ない | tidak ada jalan lain kecuali ... |
| 〜得る | 〜える / 〜うる | V-ます形(hilang ます) + 得る | mungkin saja terjadi / bisa dilakukan |
| 〜得ない | 〜えない | V-ます形(hilang ます) + 得ない | tidak mungkin terjadi secara logis |

## Penjelasan Penggunaan & Contoh
- **〜ところだった** sering diawali kata **もう少しで** atau **あぶなく** untuk menyatakan nyaris mengalami hal berbahaya/buruk, namun akhirnya selamat tidak terjadi.
  - もう少しで車にぶつかるところだった。*(Mou sukoshi de kuruma ni butsukaru tokoro datta.)* — Sedikit lagi saya hampir saja tertabrak mobil.
- **〜ばかりに** menunjukkan penyesalan mendalam karena satu kesalahan atau sebab kecil yang membawa akibat buruk besar.
  - 一言余計なことを言ったばかりに怒られた。*(Hitokoto yokei na koto o itta bakari ni okorareta.)* — Hanya gara-gara mengucapkan satu kata berlebihan, saya dimarahi.
- **〜ことから** menjelaskan bukti, ciri khas, atau fakta yang menjadi dasar suatu kesimpulan maupun asal-usul penamaan sesuatu.
  - 道が濡れていることから雨が降ったと分かる。*(Michi ga nurete iru koto kara ame ga futta to wakaru.)* — Dari fakta jalanan basah, dapat diketahui bahwa tadi turun hujan.
- **〜ことに** diletakkan di awal kalimat dengan kata sifat/kata kerja emosi (嬉しいことに, 残念なことに, 驚いたことに) untuk langsung menyampaikan perasaan pembicara terhadap fakta yang akan disebut.
  - 驚いたことに、彼は五カ国語が話せる。*(Odoroita koto ni, kare wa gokakokugo ga hanaseru.)* — Sungguh mengejutkan, dia bisa berbicara lima bahasa.
- **〜ことか** selalu dipasangkan dengan kata tanya penekanan seperti **どんなに** (betapa) atau **何度** (berapa kali) sebagai kalimat seruan penuh emosi.
  - 合格したときはどんなに嬉しかったことか。*(Goukaku shita toki wa donna ni ureshikatta koto ka.)* — Betapa senangnya saat saya lulus waktu itu.
- **〜ないことはない** adalah pengingkaran ganda ("tidak berarti tidak...") untuk menyatakan afirmasi secara halus atau bersyarat ("masih mungkin/bisa sih, meski tidak 100%").
  - 辛い料理も食べられないことはない。*(Karai ryouri mo taberarenai koto wa nai.)* — Masakan pedas pun bukan berarti tidak bisa saya makan.
- **〜ないことには** menyatakan syarat mutlak: selama hal A belum dilakukan, hasil B tidak mungkin terwujud (klausa belakang selalu bernuansa negatif).
  - 実際にやってみないことには分からない。*(Jissai ni yatte minai koto ni wa wakaranai.)* — Kalau tidak mencoba langsung, kita tidak akan tahu.
- **〜ほかない** adalah versi sedikit lebih formal/tertulis dari **〜しかない**, digunakan saat terpaksa menerima satu-satunya jalan yang tersisa.
  - 失敗したのだから謝るほかない。*(Shippai shita no da kara ayamaru hoka nai.)* — Karena sudah gagal, tidak ada jalan lain kecuali meminta maaf.
- **〜得る** menyatakan kemungkinan logis bahwa sesuatu bisa terjadi. Bentuk kamusnya bisa dibaca **える** atau **うる**, tetapi bentuk lampau/ます selalu memakai **え** (得た/えた, 得ます/えます).
  - 誰でも間違いは起こり得るものです。*(Dare demo machigai wa okorieru mono desu.)* — Kesalahan adalah hal yang mungkin terjadi pada siapa saja.
- **〜得ない** adalah bentuk negatif dari **〜得る**, hanya dibaca **えない** (bukan うない), menyatakan kemustahilan logis.
  - そんなことは絶対にあり得ない。*(Sonna koto wa zettai ni arienai.)* — Hal seperti itu sama sekali tidak mungkin terjadi.

## Perbandingan Pola Mirip
- **〜ばかりに vs 〜せいで**: Keduanya untuk sebab hasil negatif. **ばかりに** jauh lebih dramatis dan menyesalkan *satu* alasan spesifik/sepele yang berakibat fatal ("hanya gara-gara satu kata...").
- **〜ほかない vs 〜しかない**: Maknanya identik ("tidak ada pilihan lain"). **しかない** umum dipakai sehari-hari, sedangkan **ほかない** lebih formal dan sering muncul dalam teks tulisan.
- **〜得る vs 〜ことができる**: **ことができる** menyatakan kemampuan seseorang, sedangkan **得る** menyatakan *kemungkinan logis* suatu peristiwa terjadi secara umum (事故が起こり得る).', 'Perhatikan bacaan kanji 得る: bentuk kamus boleh dibaca える atau うる (ありえる / ありうる), tetapi bentuk negatifnya WAJIB dibaca えない (ありえない), tidak pernah ありうない! Juga ingat bahwa 〜ないことには selalu diikuti kalimat negatif di bagian belakang.', '[{"speaker":"A (Rina)","jp":"さっき階段で滑って、もう少しで落ちるところだったよ！","reading":"さっきかいだんですべって、もうすこしでおちるところだったよ！","id":"Tadi aku terpeleset di tangga, sedikit lagi hampir saja jatuh!"},{"speaker":"B (Kenji)","jp":"えっ、大丈夫？怪我はなかった？","reading":"えっ、だいじょうぶ？けがはなかった？","id":"Hah, kamu baik-baik saja? Tidak terluka kan?"},{"speaker":"A (Rina)","jp":"幸いなことに怪我はなかったよ。でも、スマホを見ながら歩いたばかりに危ない目に遭った。","reading":"さいわいなことにけがはなかったよ。でも、すまほをみながらあるいたばかりにあぶないめにあった。","id":"Untungnya tidak ada luka. Tapi hanya gara-gara berjalan sambil lihat HP, aku mengalami kejadian berbahaya."},{"speaker":"B (Kenji)","jp":"事故は誰にでも起こり得るからね。気をつけるほかないよ。","reading":"じこはだれにでもおこりえるからね。きをつけるほかないよ。","id":"Kecelakaan memang mungkin terjadi pada siapa saja sih. Tidak ada jalan lain selain berhati-hati."}]'::jsonb, 'JLPT N3 tata bahasa ところだった ばかりに ことから ないことはない 得る 得ない bahasa indonesia'),
('9b5c9267-f080-58d9-b1d6-7c5c45ce880f', '9e8401a2-3779-5c16-a748-b3aeb9c01bef', 'Mempelajari pola kesadaran dan urutan wajib (〜てはじめて・〜てからでないと), hasil percobaan (〜たところ), proses bertahap & kontras (〜つつある・〜つつ), bentuk tanpa melakukan (〜ずに・〜ずに済む), kesesuaian & keadaan tetap (〜とおりに・〜まま), serta sebab sepadan (〜だけに).', '## Fungsi Inti
Pelajaran ini berfokus pada hubungan urutan tindakan, proses perubahan, dan konsistensi keadaan. Anda akan membedakan kapan memakai **〜てはじめて** vs **〜てからでないと**, cara formal menyatakan "tanpa melakukan" dengan **〜ずに / 〜ずに済む**, serta bagaimana **〜だけに** menghubungkan alasan kuat dengan hasil yang makin terasa.

## Tabel Pola & Rumus Sambungan
| Pola | Cara Baca | Rumus Sambungan | Arti |
| :--- | :--- | :--- | :--- |
| 〜てはじめて | 〜てはじめて | V-て形 + はじめて | baru setelah ... akhirnya menyadari |
| 〜てからでないと | 〜てからでないと | V-て形 + からでないと(〜ない) | jika belum selesai ... maka tidak bisa |
| 〜たところ | 〜たところ | V-た形 + ところ | ketika mencoba ... ternyata hasilnya ... |
| 〜つつある | 〜つつある | V-ます形(hilang ます) + つつある | sedang berangsur-angsur berubah menuju |
| 〜つつ | 〜つつ | V-ます形(hilang ます) + つつ(も) | sambil melakukan; meski sadar ... |
| 〜ずに | 〜ずに | V-ない形(hilang ない) + ずに (する→せずに) | tanpa melakukan suatu tindakan (formal) |
| 〜ずに済む | 〜ずにすむ | V-ない形(hilang ない) + ずに済む | berhasil selesai tanpa perlu melakukan ... |
| 〜とおりに | 〜とおりに | V-辞書形 / V-た形 / Nの + とおりに | sesuai persis dengan apa yang ... |
| 〜まま | 〜まま | V-た形 / V-ない形 / いA / なAな / Nの + まま | tetap dalam kondisi semula tanpa diubah |
| 〜だけに | 〜だけに | 普通形 / なAな / N + だけに | justru karena ... maka wajar hasilnya ... |

## Penjelasan Penggunaan & Contoh
- **〜てはじめて** menyatakan bahwa pembicara baru benar-benar menyadari, merasakan, atau memahami sesuatu setelah mengalami peristiwa pertama.
  - 病気になってはじめて健康の大切さが分かった。*(Byouki ni natte hajimete kenkou no taisetsusa ga wakatta.)* — Baru setelah jatuh sakit, saya menyadari pentingnya kesehatan.
- **〜てからでないと** (atau **〜てからでなければ**) menyatakan prasyarat urutan wajib: jika A belum tuntas, B tidak bisa/tidak boleh dilakukan (klausa kedua selalu negatif).
  - 手を洗ってからでないと食べてはいけません。*(Te o aratte kara de nai to tabete wa ikemasen.)* — Jika belum mencuci tangan, tidak boleh makan.
- **〜たところ** (berbeda dengan 〜たところだ "baru saja") berfungsi menghubungkan dua klausa: "ketika mencoba melakukan A, ternyata diketahui hasil B" (sering hasil yang agak mengejutkan).
  - 病院で検査したところ異常はなかった。*(Byouin de kensa shita tokoro ijou wa nakatta.)* — Ketika diperiksa di rumah sakit, ternyata tidak ada kelainan.
- **〜つつある** adalah bentuk formal yang menggambarkan proses perubahan yang sedang berlangsung secara bertahap (sering pada berita: pulih, meningkat, menghilang).
  - 景気は少しずつ回復しつつある。*(Keiki wa sukoshi zutsu kaifuku shitsuutsu aru.)* — Kondisi ekonomi sedang berangsur-angsur pulih sedikit demi sedikit.
- **〜つつ** (atau **〜つつも**) adalah versi formal dari **ながら** untuk dua aksi bersamaan, atau lebih sering untuk kontras batin ("meski sadar A, tetap melakukan B").
  - 体に悪いと知りつつ食べてしまう。*(Karada ni warui to shiritsutsu tabete shimau.)* — Meski tahu tidak baik bagi tubuh, saya tetap memakannya.
- **〜ずに** adalah bentuk formal/tertulis dari **〜ないで** ("tanpa melakukan ..."). Ingat pengecualian: **する → せずに**, **来る → こずに**.
  - 今朝は朝ごはんを食べずに家を出た。*(Kesa wa asagohan o tabezu ni ie o deta.)* — Pagi ini saya keluar rumah tanpa makan sarapan.
- **〜ずに済む** menyatakan rasa lega karena suatu urusan selesai tanpa harus melakukan hal yang merepotkan, mahal, atau tidak diinginkan.
  - 雨がやんだので濡れずに済んだ。*(Ame ga yanda no de nurezu ni sunda.)* — Karena hujan berhenti, saya berhasil tidak kehujanan.
- **〜とおりに** (setelah kata benda langsung tanpa の kadang berubah bunyi menjadi **〜どおりに**, mis. 予定どおりに) berarti mengikuti persis sesuai contoh, rencana, atau perkataan.
  - 説明書のとおりに組み立てました。*(Setsumeisho no toori ni kumitatemashita.)* — Saya merakitnya sesuai persis dengan buku petunjuk.
- **〜まま** menunjukkan kondisi awal tidak berubah sama sekali ketika tindakan kedua terjadi (mis. tidur masih pakai kacamata, sepatu masih dipakai masuk).
  - 眼鏡をかけたまま寝てしまった。*(Megane o kaketa mama nete shimatta.)* — Saya ketiduran dengan kacamata tetap terpasang.
- **〜だけに** menekankan bahwa *justru karena* alasan A, maka hasil B (baik positif maupun negatif) terasa makin wajar atau makin kuat.
  - 期待していただけに終わった時は残念だった。*(Kitai shite ita dake ni owatta toki wa zannen datta.)* — Justru karena sudah berharap banyak, saat berakhir rasanya sangat disayangkan.

## Perbandingan Pola Mirip
- **〜ずに vs 〜ないで**: Maknanya sama ("tanpa ..."). **ないで** dipakai dalam percakapan harian dan bisa diikuti ください (食べないでください), sedangkan **ずに** lebih formal dan TIDAK bisa dipakai dengan ください.
- **〜つつある vs 〜ている**: **ている** bisa untuk aksi biasa (食べている), sedangkan **つつある** khusus untuk kata kerja perubahan bertahap (変わりつつある, 減りつつある) dan bernuansa formal.
- **〜まま vs 〜っぱなし (Lesson 5)**: **まま** bersifat netral (hanya menyatakan kondisi tidak berubah), sedangkan **っぱなし** hampir selalu bernuansa negatif/ceroboh karena membiarkan sesuatu yang seharusnya dibereskan.', 'Jangan lupa pengecualian paling sering muncul di JLPT untuk 〜ずに: kata kerja する selalu menjadi せずに (bukan しずに). Contoh: 準備せずに (tanpa persiapan), 心配せずに済んだ (berhasil lega tanpa perlu khawatir).', '[{"speaker":"A (Dedi)","jp":"昨日、説明書のとおりに家具を組み立てたんだ。","reading":"きのう、せつめいしょのとおりにかぐをくみたてたんだ。","id":"Kemarin aku merakit perabotan persis sesuai buku petunjuk."},{"speaker":"B (Yuki)","jp":"へえ、一人でできたの？すごいね！","reading":"へえ、ひとりでできたの？すごいね！","id":"Wah, bisa sendirian? Hebat ya!"},{"speaker":"A (Dedi)","jp":"やってみてはじめて難しさが分かったよ。でも失敗せずに済んでよかった。","reading":"やってみてはじめてむずかしさがわかったよ。でもしっぱいせずにすんでよかった。","id":"Baru setelah mencoba langsung aku sadar susahnya. Tapi untung bisa selesai tanpa gagal."},{"speaker":"B (Yuki)","jp":"頑張っただけに、完成した時は嬉しかったでしょう？","reading":"がんばっただけに、かんせいしたときはうれしかったでしょう？","id":"Justru karena sudah berusaha keras, pasti senang sekali ya pas selesai?"}]'::jsonb, 'JLPT N3 tata bahasa てはじめて てからでないと つつある ずに済む まま だけに bahasa indonesia'),
('f114ac1e-ea4a-5411-9808-6d0534bb79ed', '1545648d-f44d-588b-ac1b-aa79867dba43', 'Mempelajari pola pujian sesuai reputasi (〜だけあって), momen formal (〜際に・〜にあたって), pengandaian dan konsesi (〜としても・〜としたら・〜にしては・〜にしても・〜にしろ〜にしろ), serta pelurusan ungkapan (〜といっても・〜というより).', '## Fungsi Inti
Pelajaran ini memperkaya kemampuan berargumen dan berbahasa resmi di level N3. Anda akan menguasai pasangan formal waktu (**〜際に, 〜にあたって**), berbagai pola pengandaian dan konsesi berbasis **と** serta **にし** (**〜としても, 〜としたら, 〜にしては, 〜にしても, 〜にしろ〜にしろ**), dan cara meluruskan pernyataan secara halus (**〜といっても, 〜というより**).

## Tabel Pola & Rumus Sambungan
| Pola | Cara Baca | Rumus Sambungan | Arti |
| :--- | :--- | :--- | :--- |
| 〜だけあって | 〜だけあって | 普通形 / なAな / N + だけあって | memang pantas sesuai reputasi/statusnya |
| 〜際に | 〜さいに | V-辞書形 / V-た形 / Nの + 際に | pada saat melakukan ... (formal) |
| 〜にあたって | 〜にあたって | V-辞書形 / N + にあたって | menjelang / dalam rangka memulai ... |
| 〜としても | 〜としても | 普通形 / なA / N + としても | kalaupun dianggap / seandainya pun ... |
| 〜としたら | 〜としたら | 普通形 / なA / N + としたら | andai kata, jika diasumsikan bahwa ... |
| 〜にしては | 〜にしては | 普通形 / N + にしては | untuk ukuran seseorang / sesuatu ... |
| 〜にしても | 〜にしても | 普通形 / N + にしても | sekalipun benar ... tetap saja ... |
| 〜にしろ〜にしろ | 〜にしろ〜にしろ | 普通形 / N + にしろ〜にしろ | baik ... maupun ... hasilnya sama saja |
| 〜といっても | 〜といっても | 普通形 / N + といっても | walaupun disebut ... sebenarnya terbatas |
| 〜というより | 〜というより | 普通形 / N + というより | lebih tepatnya disebut ... daripada ... |

## Penjelasan Penggunaan & Contoh
- **〜だけあって** (bentuk akhir kalimat: **〜だけのことはある**) digunakan untuk memuji atau mengakui kualitas yang memang layak dengan reputasi, pengalaman, atau usaha besar di baliknya.
  - 有名な店だけあって料理が素晴らしい。*(Yuumei na mise dake atte ryouri ga subarashii.)* — Memang pantas toko terkenal, masakannya luar biasa.
- **〜際に** adalah bentuk formal dari **ときに**, sangat umum dalam pengumuman publik, email bisnis, dan buku panduan.
  - お帰りの際は忘れ物にご注意ください。*(Okaeri no sai wa wasuremono ni gochuui kudasai.)* — Pada saat pulang, harap perhatikan barang bawaan yang tertinggal.
- **〜にあたって** dipakai saat menghadapi momen atau tahap baru yang penting dan resmi (pembukaan acara, memulai proyek, kelulusan).
  - 開会にあたって社長から挨拶があります。*(Kaikai ni atatte shachou kara aisatsu ga arimasu.)* — Dalam rangka pembukaan, ada sambutan dari direktur utama.
- **〜としても** mengandaikan situasi tertentu (meski ekstrem atau belum tentu benar), tetapi menegaskan bahwa kesimpulan akhirnya tetap tidak berubah.
  - 今から走ったとしても間に合わないだろう。*(Ima kara hashitta to shite mo ma ni awanai darou.)* — Kalaupun berlari dari sekarang, mungkin tetap tidak akan sempat.
- **〜としたら** (atau **〜とすれば**) mengajukan asumsi atau hipotesis imajinatif ("andai kata ..."), lalu menanyakan atau menjelaskan apa yang akan terjadi.
  - もし宝くじが当たったとしたら何を買う？*(Moshi takarakuji ga atatta to shitara nani o kau?)* — Andai kata menang lotre, apa yang akan kamu beli?
- **〜にしては** menyatakan sesuatu yang di luar dugaan jika dibandingkan dengan standar kategori yang disebut (usia, pengalaman, harga).
  - 彼はまだ小学生にしては背が高い。*(Kare wa mada shougakusei ni shite wa se ga takai.)* — Untuk ukuran anak SD, badan dia termasuk tinggi.
- **〜にしても** mengakui kondisi/alasan pertama, namun tetap berpendapat bahwa ada hal yang kurang pantas atau tetap perlu dilakukan.
  - 忙しいにしても連絡ぐらいできたはずだ。*(Isogashii ni shite mo renraku gurai dekita hazu da.)* — Sekalipun sibuk, seharusnya setidaknya bisa memberi kabar.
- **〜にしろ〜にしろ** (bentuk lebih formal: **〜にせよ〜にせよ**) menyandingkan dua pilihan berlawanan atau paralel untuk menyatakan bahwa pada kedua kondisi tersebut, hasilnya tetap sama.
  - 行くにしろ行かないにしろ早く決めて。*(Iku ni shiro ikanai ni shiro hayaku kimete.)* — Baik pergi maupun tidak pergi, cepat putuskan.
- **〜といっても** meluruskan agar lawan bicara tidak salah membayangkan skalanya terlalu besar ("walaupun dibilang bisa masak, ya cuma telur dadar").
  - 料理ができるといっても卵焼きぐらいです。*(Ryouri ga dekiru to itte mo tamagoyaki gurai desu.)* — Walaupun disebut bisa memasak, sebenarnya hanya sebatas telur dadar.
- **〜というより** membandingkan dua ungkapan dan menyatakan bahwa ungkapan kedua jauh lebih akurat menggambarkan kenyataan daripada ungkapan pertama.
  - 今日は寒いというより涼しい感じです。*(Kyou wa samui to iu yori suzushii kanji desu.)* — Hari ini lebih tepatnya terasa sejuk daripada dingin.

## Perbandingan Pola Mirip
- **〜だけあって vs 〜だけに (Lesson 12)**: **だけあって** hampir selalu bernuansa *positif/memuji* ("memang pantas terkenal, enak sekali"), sedangkan **だけに** bisa positif maupun negatif ("justru karena berharap tinggi, jadi sangat kecewa").
- **〜にしては vs 〜わりに (Lesson 9)**: Keduanya membandingkan dengan standar. **にしては** lebih sering disambungkan dengan kata benda status/kategori (小学生にしては, 初心者にしては), sedangkan **わりに** sangat alami dengan kata sifat (安いわりに, 年齢のわりに).
- **〜としても vs 〜にしても**: **としても** lebih condong ke *pengandaian hipotetis* ("kalaupun benar-benar lari sekarang..."), sedangkan **にしても** sering mengakui *fakta yang memang terjadi* lalu memberi kritik/penilaian ("sekalipun memang sibuk, tetap saja...").', 'Perhatikan agar tidak tertukar antara 〜としたら (pengandaian terbuka: "andai kata A, lalu bagaimana?") dan 〜としても (konsesi: "kalaupun A, hasilnya tetap tidak berubah"). Juga, 〜にあたって hanya dipakai untuk momen resmi/positif ke depan, jangan dipakai untuk kejadian buruk seperti kecelakaan atau sakit.', '[{"speaker":"A (Budi)","jp":"このお店、評判の店だけあって本当に美味しいですね！","reading":"このおみせ、ひょうばんのみせだけあってほんとうにおいしいですね！","id":"Toko ini memang pantas disebut toko terkenal, benar-benar enak ya!"},{"speaker":"B (Sato)","jp":"そうですね。しかも、駅前のお店にしては値段も安いですよ。","reading":"そうですね。しかも、えきまえのおみせにしてはねだんもやすいですよ。","id":"Benar. Lagipula, untuk ukuran toko di depan stasiun, harganya juga murah lho."},{"speaker":"A (Budi)","jp":"安いといっても、高級レストラン並みの味ですよね。美味しいというより感動レベルです。","reading":"やすいといっても、こうきゅうれすとらんなみのあじですよね。おいしいというよりかんどうれべるです。","id":"Walaupun disebut murah, rasanya setara restoran mewah ya. Lebih tepatnya level mengharukan daripada sekadar enak."},{"speaker":"B (Sato)","jp":"気に入ってよかったです。お帰りの際はクーポンをもらうのを忘れないでくださいね。","reading":"きにいってよかったです。おかえりのさいはくーぽんをもらうのをわすれないでくださいね。","id":"Syukurlah kalau suka. Pada saat pulang nanti, jangan lupa ambil kuponnya ya."}]'::jsonb, 'JLPT N3 tata bahasa だけあって 際に にあたって としても にしては といっても というより bahasa indonesia'),
('2837ac7d-c2f9-55df-a024-70b024daad11', 'c56f3e29-a0ec-53d3-96fd-a4b3b0a539bb', 'Mempelajari pola pengalihan topik (〜と言えば), penyangkalan tegas kasual (〜っこない・〜ものか), kewajiban moral (〜べきだ・〜べきではない), penyesalan dan harapan (〜ばよかった・〜といい), perumpamaan (〜かのようだ・〜みたいだ), serta kejadian beruntun seketika (〜か〜ないかのうちに).', '## Fungsi Inti
Pelajaran ini mencakup ungkapan sikap pribadi yang sangat sering terdengar dalam drama, anime, maupun percakapan nyata: asosiasi topik (**〜と言えば**), penolakan kuat (**〜っこない, 〜ものか**), penilaian moral "seharusnya" (**〜べきだ, 〜べきではない**), rasa sesal dan harapan (**〜ばよかった, 〜といい**), perumpamaan (**〜かのようだ, 〜みたいだ**), serta kejadian beruntun hampir bersamaan (**〜か〜ないかのうちに**).

## Tabel Pola & Rumus Sambungan
| Pola | Cara Baca | Rumus Sambungan | Arti |
| :--- | :--- | :--- | :--- |
| 〜と言えば | 〜といえば | N / 普通形 + と言えば | kalau bicara soal ... jadi teringat ... |
| 〜っこない | 〜っこない | V-ます形(hilang ます) + っこない | sama sekali tidak mungkin bisa (kasual) |
| 〜ものか | 〜ものか | 普通形 / なAな / Nな + ものか | mana mungkin! tidak akan pernah! |
| 〜べきだ | 〜べきだ | V-辞書形 + べきだ (する→すべきだ) | seharusnya, sudah sepatutnya ... |
| 〜べきではない | 〜べきではない | V-辞書形 + べきではない | seharusnya tidak boleh dilakukan ... |
| 〜ばよかった | 〜ばよかった | V-ば形 + よかった | seandainya dulu melakukan (penyesalan) |
| 〜といい | 〜といい | V-辞書形 / V-ない形 + といい(なあ/ですね) | alangkah baiknya jika ... (harapan) |
| 〜かのようだ | 〜かのようだ | 普通形 / Nである + かのようだ | seolah-olah nyata padahal bukan |
| 〜みたいだ | 〜みたいだ | 普通形 / なA / N + みたいだ | tampaknya, mirip seperti (kasual) |
| 〜か〜ないかのうちに | 〜か〜ないかのうちに | V-辞書形/V-た形 + か + V-ない形 + かのうちに | belum lagi selesai ... sudah langsung ... |

## Penjelasan Penggunaan & Contoh
- **〜と言えば** mengangkat asosiasi paling khas dari suatu topik, atau dipakai untuk menyambung pembicaraan ke topik terkait yang baru teringat ("ngomong-ngomong soal ...").
  - 京都と言えば古いお寺が有名ですね。*(Kyouto to ieba furui otera ga yuumei desu ne.)* — Kalau bicara soal Kyoto, kuil-kuil tuanya terkenal ya.
- **〜っこない** adalah ungkapan percakapan kasual untuk menolak kemungkinan secara mutlak ("tidak bakal mungkin bisa!").
  - こんなに難しい問題、私に解けっこない。*(Konna ni muzukashii mondai, watashi ni tokekkonai.)* — Soal sesulit ini sama sekali tidak mungkin bisa saya pecahkan.
- **〜ものか** (dalam percakapan sering menjadi **〜もんか**) menyatakan penyangkalan atau tekad penolakan yang penuh emosi ("mana mungkin!", "tidak akan pernah lagi!").
  - あんな店、二度と行くものか。*(Anna mise, nidoto iku mono ka.)* — Toko seperti itu, tidak akan pernah saya datangi lagi!
- **〜べきだ** menyatakan kewajiban moral atau saran kuat berdasarkan akal sehat/etika. Catatan khusus: **する** biasanya menjadi **すべきだ** (atau するべきだ).
  - 約束はきちんと守るべきです。*(Yakusoku wa kichinto mamoru beki desu.)* — Janji seharusnya ditepati dengan baik.
- **〜べきではない** adalah bentuk negatif dari **〜べきだ**, menyatakan bahwa suatu tindakan keliru secara moral atau sangat tidak dianjurkan.
  - 無理をして体を壊すべきではない。*(Muri o shite karada o kowasu beki de wa nai.)* — Seharusnya tidak memaksakan diri sampai merusak kesehatan.
- **〜ばよかった** (juga bisa memakai bentuk negatif **V-なければよかった**) mengungkapkan penyesalan atas keputusan di masa lalu.
  - もっと早く出発すればよかった。*(Motto hayaku shuppatsu sureba yokatta.)* — Seandainya dulu saya berangkat lebih awal.
- **〜といい** menyatakan harapan tulus agar sesuatu berjalan baik (untuk diri sendiri biasanya diakhiri **なあ**, untuk orang lain **ですね**).
  - 明日の遠足、晴れるといいですね。*(Ashita no ensoku, hareru to ii desu ne.)* — Untuk karya wisata besok, alangkah baiknya jika cuacanya cerah ya.
- **〜かのようだ** dipakai untuk perumpamaan dramatis bahwa sesuatu *terlihat persis seolah-olah nyata*, padahal pembicara tahu kenyataannya bukan demikian.
  - 彼は何でも知っているかのように話す。*(Kare wa nan demo shitte iru ka no you ni hanasu.)* — Dia berbicara seolah-olah mengetahui segalanya.
- **〜みたいだ** adalah versi percakapan santai dari **〜ようだ** untuk dugaan ("sepertinya...") maupun perumpamaan ("seperti..."). Tidak memerlukan の setelah kata benda (N + みたいだ).
  - 外はだいぶ寒くなったみたいだね。*(Soto wa daibu samuku natta mitai da ne.)* — Di luar tampaknya sudah menjadi cukup dingin ya.
- **〜か〜ないかのうちに** menggambarkan dua peristiwa terjadi hampir bersamaan secara seketika—begitu peristiwa pertama baru mulai/selesai, peristiwa kedua langsung menyusul.
  - ベルが鳴るか鳴らないかのうちに生徒が飛び出した。*(Beru ga naru ka naranai ka no uchi ni seito ga tobidashita.)* — Belum lagi selesai bel berbunyi, para siswa sudah langsung berlari keluar.

## Perbandingan Pola Mirip
- **〜べきだ vs 〜なければならない**: **なければならない** menekankan kewajiban eksternal/aturan wajib ("harus bayar pajak"), sedangkan **べきだ** menekankan penilaian moral atau saran kuat menurut pembicara ("seharusnya menepati janji"). Hindari memakai **べきだ** langsung kepada atasan karena bisa terdengar menggurui.
- **〜かのようだ vs 〜みたいだ**: **みたいだ** dipakai untuk dugaan wajar maupun perumpamaan santai, sedangkan **かのようだ** lebih formal/sastra dan selalu menegaskan kontras bahwa *kenyataannya tidak demikian* ("seolah-olah tahu segalanya, padahal tidak").
- **〜か〜ないかのうちに vs 〜たとたん (Lesson 3)**: Keduanya menyatakan kejadian langsung menyusul. **か〜ないかのうちに** memberi kesan *lebih cepat lagi* (hampir tumpang tindih sebelum aksi pertama benar-benar selesai).', 'Perhatikan sambungan 〜ものか pada kata benda dan kata sifat-な: gunakan な (bukan の), misalnya 嘘なものか (mana mungkin bohong!). Lalu pada 〜べきだ, jangan pakai untuk hal sepele sehari-hari seperti "saya seharusnya makan siang sekarang"—gunakan hanya untuk hal yang menyangkut prinsip, saran serius, atau tanggung jawab.', '[{"speaker":"A (Tomi)","jp":"ああ、傘を持ってくればよかった！外は雨が降ってきたみたいだよ。","reading":"ああ、かさをもってくればよかった！そとはあめがふってきたみたいだよ。","id":"Aduh, seandainya tadi aku bawa payung! Di luar tampaknya mulai turun hujan deh."},{"speaker":"B (Nadia)","jp":"本当だ。梅雨の時期は毎日天気予報をチェックするべきだよ。","reading":"ほんとうだ。つゆのじきはまいにちてんきよほうをちぇっくするべきだよ。","id":"Benar juga. Saat musim hujan seharusnya kita mengecek prakiraan cuaca setiap hari."},{"speaker":"A (Tomi)","jp":"そうだね。あ、天気と言えば、週末のキャンプは晴れるといいね。","reading":"そうだね。あ、てんきといえば、しゅうまつのきゃんぷははれるといいね。","id":"Iya sih. Eh, ngomong-ngomong soal cuaca, semoga kemah akhir pekan nanti cerah ya."},{"speaker":"B (Nadia)","jp":"うん！せっかく準備したんだから、雨で中止になるなんて絶対に嫌だもん。","reading":"うん！せっかくじゅんびしたんだから、あめでちゅうしになるなんてぜったいにいやだもん。","id":"Iya! Sudah susah-susah persiapan, aku benar-benar tidak mau batal gara-gara hujan."}]'::jsonb, 'JLPT N3 tata bahasa と言えば っこない ものか べきだ ばよかった かのようだ bahasa indonesia'),
('271f98c1-1bb8-5058-ab2d-3161dc5c77d7', 'c8bbe3f6-c3f1-5763-9cbc-a9594b323618', 'Menutup rangkaian tata bahasa N3 dengan dua pola pembatasan penting: 〜にすぎない untuk merendahkan atau menegaskan batas nilai sesuatu, dan 〜だけ untuk menyatakan batas maksimal kemampuan atau keinginan.', '## Fungsi Inti
Sebagai penutup seluruh rangkaian tata bahasa JLPT N3, pelajaran singkat ini membahas dua pola pembatasan yang kontras nuansanya: **〜にすぎない** (menegaskan bahwa sesuatu *hanya sekadar* itu dan tidak lebih besar/penting dari itu) dan **〜だけ** dalam struktur N3 (menyatakan *sebanyak / semaksimal mungkin* sesuai batas kemampuan atau keinginan).

## Tabel Pola & Rumus Sambungan
| Pola | Cara Baca | Rumus Sambungan | Arti |
| :--- | :--- | :--- | :--- |
| 〜にすぎない | 〜にすぎない | 普通形 / N + にすぎない | hanya sekadar ... dan tidak lebih |
| 〜だけ | 〜だけ | V-可能形 / V-辞書形 + だけ | sebanyak / semaksimal mungkin ... |

## Penjelasan Penggunaan & Contoh
- **〜にすぎない** digunakan untuk merendahkan skala, nilai, atau tingkat kepentingan sesuatu ("hanya sekadar ..., tidak lebih dari ..."). Sangat sering muncul bersama kata **単なる** (sekadar), **ただの** (hanya), atau angka kecil dalam teks berita dan esai.
  - これは単なる噂にすぎません。*(Kore wa tannaru uwasa ni sugimasen.)* — Ini hanya sekadar rumor belaka.
  - 私は自分の仕事をしたにすぎない。*(Watashi wa jibun no shigoto o shita ni suginai.)* — Saya hanya sekadar melakukan tugas saya sendiri.
- **〜だけ** (dengan kata kerja potensial atau kata kerja keinginan seperti 好きなだけ, やりたいだけ, できる限り/できるだけ) menyatakan melakukan sesuatu hingga batas maksimal kemampuan atau keinginan yang dimiliki.
  - 食べられるだけ食べてください。*(Taberareru dake tabete kudasai.)* — Silakan makan sebanyak yang bisa Anda makan.
  - できるだけ早く連絡します。*(Dekiru dake hayaku renraku shimasu.)* — Saya akan menghubungi Anda secepat mungkin.

## Perbandingan Pola Mirip
- **〜にすぎない vs 〜だけだ (hanya)**: **〜だけだ** bersifat netral dan umum dalam percakapan ("saya cuma melihat-lihat"), sedangkan **〜にすぎない** lebih formal dan membawa penilaian subjektif bahwa skalanya kecil/tidak seberapa ("ini hanyalah permulaan belaka").
- **〜だけ (N5 "hanya") vs 〜だけ (N3 "sebanyak mungkin")**: Di N5, **N + だけ** berarti "hanya" (水だけ飲む = hanya minum air). Di N3, **V-可能形 + だけ + V yang sama** berarti "semaksimal mungkin" (飲めるだけ飲む = minum sebanyak yang bisa diminum). Perhatikan pengulangan kata kerjanya!', 'Jangan tertukar dengan 〜すぎる (terlalu ...)! Meski memakai kanji 過 (すぎ), 〜にすぎない berarti "tidak melampaui batas ..." sehingga artinya justru "hanya sekadar ...". Untuk 〜だけ bermakna maksimal, perhatikan pola khasnya yang sering mengulang kata kerja yang sama: 食べられるだけ食べる, 泣きたいだけ泣く.', '[{"speaker":"A (Budi)","jp":"N3の文法を全部覚えられたなんて、本当にすごいですね！","reading":"えぬさんのぶんぽうをぜんぶおぼえられたなんて、ほんとうにすごいですね！","id":"Wah, bisa menghafal semua tata bahasa N3, benar-benar hebat ya!"},{"speaker":"B (Sari)","jp":"いえいえ、まだ基礎が終わったにすぎませんよ。これからもっと練習しないと。","reading":"いえいえ、まだきそがおわったにすぎませんよ。これからもっとれんしゅうしないと。","id":"Ah tidak, ini baru sekadar menyelesaikan dasarnya saja kok. Setelah ini harus lebih banyak berlatih."},{"speaker":"A (Budi)","jp":"謙虚ですね。次の試験に向けて、私もできるだけのことを頑張ります！","reading":"けんきょですね。つぎのしけんにむけて、わたしもできるだけのことをがんばります！","id":"Rendah hati sekali ya. Menuju ujian berikutnya, saya juga akan berjuang semaksimal mungkin!"},{"speaker":"B (Sari)","jp":"はい、お互いに悔いのないように、やれるだけやってみましょう！","reading":"はい、おたがいにくいのないように、やれるだけやってみましょう！","id":"Ya, supaya kita berdua tidak menyesal, mari berusaha sebanyak yang kita bisa!"}]'::jsonb, 'JLPT N3 tata bahasa にすぎない だけ できるだけ bahasa indonesia'),
('bb01f1ec-dc09-5dc7-b3a1-a1542de79908', 'c0944652-8843-5750-826a-21c98048d763', 'Mempelajari pola kemampuan (potensial), tingkat kemudahan atau kesulitan, kadar berlebihan, cara melakukan tindakan, serta fase awal, berlanjut, dan selesainya suatu aksi.', '## Gambaran Umum
Pelajaran ini menggabungkan dua kelompok besar tata bahasa JLPT N4 yang sangat produktif dalam percakapan sehari-hari: (1) menyatakan **kemampuan dan sifat tindakan** (`〜ことができる`, `〜(ら)れる`, `〜やすい`, `〜にくい`, `〜すぎる`, `〜かた`), serta (2) menyatakan **tahapan berlangsungnya tindakan** (`〜はじめる`, `〜おわる`, `〜つづける`, `〜だす`). Sebagian besar pola di bab ini menempel pada **bentuk ます tanpa ます (V-ます stem)** sehingga sangat mudah dirangkai begitu Anda hafal bentuk ます kata kerja.

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti Utama |
| :--- | :--- | :--- |
| **〜ことができる** | V-辞書形 + ことができる | bisa / mampu melakukan (formal) |
| **〜(ら)れる（可能）** | V-可能形 (Gol. I: u→eru, Gol. II: る→られる, する→できる, 来る→来られる) | bisa melakukan (bentuk potensial) |
| **〜やすい** | V-ます(tanpa ます) + やすい | mudah dilakukan / cenderung terjadi |
| **〜にくい** | V-ます(tanpa ます) + にくい | sulit dilakukan / tidak mudah terjadi |
| **〜すぎる** | V-ます(tanpa ます) / いAdj(tanpa い) / なAdj + すぎる | terlalu berlebihan |
| **〜かた** | V-ます(tanpa ます) + 方（かた） | cara melakukan sesuatu (menjadi kata benda) |
| **〜はじめる** | V-ます(tanpa ます) + 始める | mulai melakukan / mulai terjadi |
| **〜おわる** | V-ます(tanpa ます) + 終わる | selesai melakukan hingga tuntas |
| **〜つづける** | V-ます(tanpa ます) + 続ける | terus-menerus melakukan |
| **〜だす** | V-ます(tanpa ます) + 出す | tiba-tiba mulai melakukan / terjadi |

## Penjelasan Penggunaan
- **〜ことができる & 〜(ら)れる（可能）**: Keduanya menyatakan kemampuan (bakat/keterampilan) atau kemungkinan situasi. Pada bentuk potensial `〜(ら)れる`, objek yang biasanya memakai partikel **を** umumnya berubah menjadi **が** (contoh: 辛い料理**が**食べられます). Bentuk potensial berubah menjadi kata kerja Golongan II.
- **〜やすい & 〜にくい**: Berfungsi sebagai **Kata Sifat-い**. Selain berarti mudah/sulit secara fisik (このペンは書きやすい), keduanya juga bisa menyatakan kecenderungan (このグラスは割れやすい = gelas ini mudah pecah).
- **〜すぎる**: Menyatakan melewati batas wajar dan biasanya bernuansa negatif/kurang baik. Untuk kata sifat `いい` (baik), bentuknya menjadi **よすぎる** (bukan いすぎる).
- **〜かた（方）**: Mengubah kata kerja menjadi kata benda yang berarti "cara". Jika ada objek sebelumnya, partikel `を` berubah menjadi **の** (contoh: 漢字**の**読み方 = cara membaca kanji).
- **〜はじめる / 〜おわる / 〜つづける / 〜だす**: Keempatnya adalah kata kerja majemuk (複合動詞) untuk menunjukkan fase aksi:
  - 雨が降り**始めました** (Hujan mulai turun).
  - 本を読み**終わりました** (Saya selesai membaca buku).
  - 毎日勉強し**続けています** (Saya terus belajar setiap hari).
  - 赤ちゃんが急に泣き**出しました** (Bayi itu tiba-tiba menangis).

## Perbandingan Nuansa Pola Mirip
- **〜ことができる vs 〜(ら)れる**: `〜ことができる` terdengar lebih resmi, tertulis, atau sopan (sering muncul di pengumuman/buku panduan). `〜(ら)れる` jauh lebih ringkas dan umum dipakai dalam percakapan sehari-hari.
- **〜はじめる vs 〜だす**: `〜はじめる` bersifat netral untuk aksi yang dimulai secara bertahap atau direncanakan (mulai belajar, mulai makan). Sebaliknya, `〜だす` menekankan kemunculan yang **tiba-tiba dan tak terduga** (tiba-tiba hujan turun deras, tiba-tiba tertawa), sehingga sering dipakai bersama kata `急に` (tiba-tiba).', 'Kesalahan paling umum pemula adalah tetap memakai partikel を pada pola 〜かた (salah: 漢字を読み方, benar: 漢字の読み方) serta salah menyambungkan kata sifat いい dengan 〜すぎる (harus menjadi よすぎる). Selain itu, jangan lupa bahwa pada bentuk potensial Golongan I, bunyi akhiran u berubah ke deret e lalu ditambah る (書く→書ける, 読む→読める), bukan ditambah られる.', '[{"speaker":"A (Rina)","jp":"佐藤さん、日本語の新聞が読めますか。私はまだ漢字が難しくて読みにくいんです。","reading":"さとうさん、にほんごの しんぶんが よめますか。わたしは まだ かんじが むずかしくて よみにくいんです。","id":"Sato, apakah kamu bisa membaca koran bahasa Jepang? Bagi saya kanjinya masih susah jadi sulit dibaca."},{"speaker":"B (Sato)","jp":"少しずつ読めるようになりましたよ。毎日読み続けると、だんだん読みやすくなります。","reading":"すこしずつ よめるように なりましたよ。まいにち よみつづけると、だんだん よみやすくなります。","id":"Sedikit demi sedikit saya sudah bisa membacanya, kok. Kalau terus membaca setiap hari, lama-lama akan jadi mudah dibaca."},{"speaker":"A (Rina)","jp":"すごいですね！いい勉強の仕方を教えてください。昨日、頑張りすぎて頭が痛くなりました。","reading":"すごいですね！いい べんきょうの しかたを おしえてください。きのう、がんばりすぎて あたまが いたくなりました。","id":"Hebat ya! Tolong ajari saya cara belajar yang bagus. Kemarin saya belajar terlalu keras sampai kepala saya sakit."},{"speaker":"B (Sato)","jp":"無理はしないで、まず短い記事から読み始めるといいですよ。あ、急に雨が降り出しましたね。","reading":"むりは しないで、まず みじかい きじから よみはじめると いいですよ。あ、きゅうに あめが ふりだしましたね。","id":"Jangan memaksakan diri, sebaiknya mulai membaca dari artikel pendek dulu. Eh, tiba-tiba hujan mulai turun ya."}]'::jsonb, 'JLPT N4 tata bahasa ことができる られる やすい にくい すぎる bahasa indonesia'),
('88ead6cd-a3e8-5fbe-a3d4-c5c25c6de8c5', '09cf5254-9178-542e-a6a2-338919efb4cc', 'Mempelajari kata kerja bantu bentuk て untuk menyatakan mencoba, selesai/tak sengaja, persiapan, kondisi hasil, arah perubahan, serta memberi dan menerima bantuan.', '## Gambaran Umum
Bentuk **V-て形** di level N4 berkembang menjadi berbagai **kata kerja bantu (補助動詞)** yang memperkaya nuansa kalimat. Di pelajaran ini Anda akan menguasai tiga kelompok penting: (1) sikap dan kondisi tindakan (`〜てみる`, `〜てしまう`, `〜ておく`, `〜てある`), (2) arah ruang dan perubahan waktu (`〜てくる`, `〜ていく`), serta (3) hubungan memberi dan menerima bantuan (`〜てあげる`, `〜てくれる`, `〜てもらう`, `〜てやる`).

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti Utama |
| :--- | :--- | :--- |
| **〜てみる** | V-て形 + みる | mencoba melakukan untuk melihat hasilnya |
| **〜てしまう** | V-て形 + しまう | selesai tuntas / terjadi tanpa sengaja (menyesal) |
| **〜ておく** | V-て形 + おく | melakukan terlebih dahulu (persiapan) / membiarkan tetap begitu |
| **〜てある** | V(transitif)-て形 + ある | berada dalam keadaan sudah dilakukan seseorang |
| **〜てくる** | V-て形 + くる | pergi melakukan lalu kembali / mendekat / mulai berubah hingga kini |
| **〜ていく** | V-て形 + いく | melakukan lalu pergi / menjauh / terus berlanjut ke masa depan |
| **〜てあげる** | V-て形 + あげる | melakukan sesuatu untuk orang lain |
| **〜てくれる** | V-て形 + くれる | orang lain melakukan sesuatu untuk saya (atau pihak saya) |
| **〜てもらう** | V-て形 + もらう | menerima bantuan / meminta seseorang melakukan sesuatu |
| **〜てやる** | V-て形 + やる | melakukan untuk adik, anak kecil, hewan, atau tanaman |

## Penjelasan Penggunaan
- **〜てみる**: Dipakai saat mencoba sesuatu yang belum diketahui hasilnya (この靴をはいてみてもいいですか = Bolehkah saya mencoba memakai sepatu ini?).
- **〜てしまう**: Memiliki dua arti: (a) **selesai sepenuhnya** (宿題を全部やってしまった = PR sudah selesai semua), dan (b) **tidak disengaja/menyesal** (傘を忘れてしまった = Tidak sengaja lupa payung). Dalam percakapan kasual sering disingkat menjadi **〜ちゃう / 〜じゃう**.
- **〜ておく**: Menyatakan persiapan sebelum acara/kejadian (ホテルを予約しておく = memesan hotel dulu) atau membiarkan kondisi tetap demikian (窓を開けておいてください = biarkan jendelanya tetap terbuka). Bentuk kasualnya sering disingkat menjadi **〜とく**.
- **〜てある**: Hanya memakai **kata kerja transitif (他動詞)** dan partikel objek `を` biasanya berubah menjadi **が** (料理**が**並べてあります = masakan sudah tertata). Menekankan hasil dari tindakan sengaja seseorang.
- **〜てくる & 〜ていく**: Selain arah fisik (membeli lalu kembali: ちょっと買ってきます), keduanya sangat sering dipakai untuk perubahan waktu: `〜てくる` = perubahan dari masa lalu menuju sekarang (涼しくなってきた = mulai jadi sejuk), sedangkan `〜ていく` = perubahan dari sekarang ke masa depan (これからも勉強していく = akan terus belajar).
- **〜てあげる / 〜てくれる / 〜てもらう / 〜てやる**:
  - Subjek `〜てあげる` adalah pemberi bantuan (私**は**弟**に**自転車を直してあげた).
  - Subjek `〜てくれる` adalah orang lain yang membantu saya/keluarga saya (友達**が**迎えに来てくれた).
  - Subjek `〜てもらう` adalah penerima bantuan, dan pemberi ditandai partikel **に** atau **から** (先生**に**作文を直してもらった).

## Perbandingan Nuansa Pola Mirip
- **〜ておく vs 〜てある**: `〜ておく` berfokus pada **tindakan persiapan** yang dilakukan subjek (Saya memesan hotel lebih dulu). `〜てある` berfokus pada **keadaan hasil yang terlihat sekarang** (Hotel sudah dalam keadaan terpesan / Masakan sudah tertata di meja).
- **〜てくれる vs 〜てもらう**: Keduanya berarti pembicara menerima kebaikan, tetapi sudut pandangnya berbeda. `〜てくれる` menyoroti **inisiatif dan kebaikan si pemberi** (Teman saya berbaik hati menjemput saya), sedangkan `〜てもらう` menyoroti **penerima yang menerima atau meminta bantuan** (Saya dibantu guru mengoreksi karangan).
- **〜てあげる vs 〜てやる**: Hindari memakai `〜てあげる` langsung kepada atasan atau orang yang tidak akrab karena bisa terkesan menggurui/sombong. `〜てやる` hanya dipakai kepada pihak yang lebih rendah (adik kecil, hewan peliharaan, tanaman).', 'Pemula sering tertukar memakai 〜てあげる dan 〜てくれる saat membicarakan bantuan. Ingat aturan emasnya: jika ''saya'' (atau keluarga saya) adalah pihak yang MENERIMA bantuan, jangan pernah pakai 〜てあげる—gunakan 〜てくれる (jika subjeknya pemberi) atau 〜てもらう (jika subjeknya saya).', '[{"speaker":"A (Budi)","jp":"明日パーティーですね。料理はもう作ってありますか。","reading":"あした パーティーですね。りょうりは もう つくってありますか。","id":"Besok pestanya ya. Apakah masakannya sudah dalam keadaan siap dimasak?"},{"speaker":"B (Yuki)","jp":"ええ、材料を買っておきました。田中さんが手伝ってくれるそうですよ。","reading":"ええ、ざいりょうを かっておきました。たなかさんが てつだってくれる そうですよ。","id":"Ya, saya sudah membeli bahan-bahannya terlebih dahulu. Katanya Tanaka mau membantu kita, lho."},{"speaker":"A (Budi)","jp":"それは助かりますね！あ、ジュースを買い忘れてしまいました。今すぐ買ってきます。","reading":"それは たすかりますね！あ、ジュースを かいわすれて しまいました。いますぐ かってきます。","id":"Wah, sangat terbantu ya! Eh, saya tidak sengaja lupa membeli jus. Saya pergi beli sekarang juga lalu kembali."},{"speaker":"B (Yuki)","jp":"ありがとうございます。この新しいケーキも後で食べてみてくださいね。","reading":"ありがとうございます。この あたらしい ケーキも あとで たべてみて くださいね。","id":"Terima kasih. Nanti coba cicipi juga kue baru ini, ya."}]'::jsonb, 'JLPT N4 tata bahasa てみる てしまう ておく てある てあげる てくれる てもらう bahasa indonesia'),
('6f65267a-5307-5b11-887a-ef936355e79a', '1769818f-c97c-565e-bb30-00d3491e7129', 'Mempelajari ungkapan harapan kepada orang lain, rasa syukur, permintaan maaf, aksi tanpa melakukan sesuatu, kebiasaan berlebihan, serta bentuk niat (volisional) dan rencana.', '## Gambaran Umum
Pelajaran ini mencakup dua area utama dalam komunikasi sehari-hari: (1) **ekspresi perasaan dan cara melakukan tindakan** (`〜てほしい`, `〜てよかった`, `〜てすみません`, `〜ないで`, `〜ずに`, `〜てばかりいる`), serta (2) **menyatakan ajakan, niat, upaya, dan rencana** menggunakan bentuk **意向形 (volisional)** (`〜よう`, `〜ようと思う`, `〜ようとする`) dan `〜つもりだ`.

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti Utama |
| :--- | :--- | :--- |
| **〜てほしい** | V-て形 + ほしい (negatif: V-ないでほしい) | ingin orang lain melakukan / tidak melakukan sesuatu |
| **〜てよかった** | V-て形 / Adj-て形 + よかった | syukurlah / lega telah melakukan sesuatu |
| **〜てすみません** | V-て形 / V-なくて + すみません | maaf karena telah / tidak melakukan sesuatu |
| **〜ないで** | V-ない形 + で + V2 | melakukan V2 tanpa melakukan V1 |
| **〜ずに** | V-ない形(tanpa ない) + ずに (する→せずに) | tanpa melakukan (gaya lebih formal/tertulis) |
| **〜てばかりいる** | V-て形 + ばかりいる | terus-menerus hanya melakukan hal itu saja |
| **〜よう（意向形）** | V-意向形 (Gol. I: u→ou, Gol. II: る→よう, する→しよう, 来る→来よう) | ayo ... / mari ... / aku akan ... (kasual) |
| **〜ようと思う** | V-意向形 + と思う / と思っている | berniat / berpikir akan melakukan |
| **〜ようとする** | V-意向形 + とする | berusaha melakukan / tepat hendak terjadi |
| **〜つもりだ** | V-辞書形 / V-ない形 + つもりだ | berencana / bermaksud melakukan |

## Penjelasan Penggunaan
- **〜てほしい**: Menyatakan keinginan pembicara agar **orang lain** bertindak. Pelaku yang diharapkan ditandai partikel **に** (あなた**に**来てほしい = Saya ingin kamu datang). Untuk meminta atasan, pola ini terlalu langsung—gunakan `〜ていただきたいです`.
- **〜てよかった & 〜てすみません**: Bentuk `て` di sini menyatakan penyebab rasa lega atau alasan meminta maaf. Jika alasannya negatif, gunakan `〜なくて` (連絡し**なくて**すみませんでした = Maaf karena tidak menghubungi).
- **〜ないで & 〜ずに**: Menunjukkan kondisi tidak dilakukannya aksi pertama saat aksi kedua terjadi (朝ご飯を食べ**ないで**行った / 辞書を使わ**ずに**読んだ). Perhatikan pengecualian wajib: `する` → **せずに**.
- **〜てばかりいる**: Selalu membawa nuansa **kritik atau keluhan** pembicara terhadap kebiasaan yang berlebihan (弟はゲームをしてばかりいます = Adik main gim melulu).
- **〜よう（意向形）, 〜ようと思う, 〜ようとする, 〜つもりだ**:
  - `〜よう`: Bentuk kasual dari `〜ましょう` (少し休もう = Ayo istirahat sebentar).
  - `〜ようと思う`: Niat yang baru saja diputuskan saat berbicara. Jika sudah dipikirkan sejak lama, pakai **〜ようと思っている**.
  - `〜ようとする`: Bisa berarti **berusaha keras** (何度開けようとしても開かない = seberapa pun dicoba dibuka tidak terbuka) atau **momen tepat sebelum aksi** (家を出ようとしたとき = tepat saat hendak keluar rumah).
  - `〜つもりだ`: Rencana yang sudah cukup mantap (日本で働くつもりです).

## Perbandingan Nuansa Pola Mirip
- **〜ないで vs 〜ずに**: Artinya sama ("tanpa"), tetapi `〜ないで` dipakai dalam percakapan sehari-hari, sedangkan `〜ずに` bernuansa lebih formal, rapi, dan sering muncul dalam bahasa tulisan atau pidato.
- **〜ようと思う vs 〜つもりだ**: `〜ようと思う` lebih lembut dan fleksibel (masih berupa niat di pikiran, bisa berubah), sedangkan `〜つもりだ` menunjukkan **tekad/rencana yang lebih kuat dan pasti**. Selain itu, `〜ようと思う` hanya memakai bentuk volisional, sedangkan `〜つもりだ` memakai bentuk kamus atau bentuk ない.', 'Hati-hati saat membentuk 〜ずに dari kata kerja する: banyak pemula menulis ''しずに'', padahal yang benar mutlak adalah ''せずに'' (contoh: 予約せずに = tanpa reservasi). Juga bedakan 〜たい (ingin melakukan sendiri) dengan 〜てほしい (ingin orang lain yang melakukan).', '[{"speaker":"A (Dina)","jp":"遅れてすみませんでした！急いで家を出ようとしたとき、鍵が見つからなくて。","reading":"おくれて すみませんでした！いそいで いえを でようとしたとき、かぎが みつからなくて。","id":"Maaf saya terlambat! Tepat saat hendak buru-buru keluar rumah, kuncinya tidak ketemu."},{"speaker":"B (Kenji)","jp":"大丈夫ですよ。間に合ってよかったですね。朝ご飯は食べましたか。","reading":"だいじょうぶですよ。まにあって よかったですね。あさごはんは たべましたか。","id":"Tidak apa-apa, kok. Syukurlah kamu sempat ya. Apakah sudah sarapan?"},{"speaker":"A (Dina)","jp":"いいえ、食べないで来ました。後で何か食べようと思っています。","reading":"いいえ、たべないで きました。あとで なにか たべようと おもっています。","id":"Belum, saya datang tanpa sarapan. Nanti saya berniat makan sesuatu."},{"speaker":"B (Kenji)","jp":"じゃあ、会議が終わったら一緒にランチに行こう。それまで頑張ってね。","reading":"じゃあ、かいぎが おわったら いっしょに ランチに いこう。それまで がんばってね。","id":"Kalau begitu, setelah rapat selesai ayo kita makan siang bareng. Semangat sampai saat itu ya."}]'::jsonb, 'JLPT N4 tata bahasa てほしい ないで ずに ようと思う つもりだ bahasa indonesia'),
('143f0612-f6d9-5538-a712-0e39063c65cc', '0ec59c88-56b8-52ba-80a2-095bfe641fb9', 'Mempelajari pola jadwal dan keputusan (sendiri vs pihak luar), pembiasaan serta perubahan kemampuan, hingga ungkapan kewajiban, izin, larangan, dan saran.', '## Gambaran Umum
Pelajaran ini membahas dua topik inti JLPT N4 yang sering keluar dalam soal perbandingan nuansa: (1) **jadwal, keputusan, dan perubahan kebiasaan** (`〜予定だ`, `〜ことにする`, `〜ことになる`, `〜ようにする`, `〜ようになる`), serta (2) **aturan, kewajiban, izin, dan saran** (`〜なければならない`, `〜なくてもいい`, `〜てはいけない`, `〜てもかまわない`, `〜たほうがいい`).

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti Utama |
| :--- | :--- | :--- |
| **〜予定だ** | V-辞書形 / N + の + 予定だ | dijadwalkan / direncanakan |
| **〜ことにする** | V-辞書形 / V-ない形 + ことにする | memutuskan sendiri untuk ... |
| **〜ことになる** | V-辞書形 / V-ない形 + ことになる | telah diputuskan (oleh pihak luar/aturan) |
| **〜ようにする** | V-辞書形 / V-ない形 + ようにする | berusaha membiasakan diri agar ... |
| **〜ようになる** | V-辞書形 / V-可能形 / V-ない形 + ようになる | menjadi bisa / berubah kebiasaan |
| **〜なければならない** | V-ない形(tanpa い) + ければならない | harus / wajib melakukan |
| **〜なくてもいい** | V-ない形(tanpa い) + くてもいい | tidak perlu / tidak harus melakukan |
| **〜てはいけない** | V-て形 + はいけない | dilarang / tidak boleh melakukan |
| **〜てもかまわない** | V-て形 + もかまわない | tidak masalah jika melakukan (izin) |
| **〜たほうがいい** | V-た形 + ほうがいい | sebaiknya melakukan (saran kuat) |

## Penjelasan Penggunaan
- **〜予定だ**: Menyatakan jadwal yang sudah ditetapkan secara konkret (会議は午後三時に始まる予定です = Rapat dijadwalkan mulai pukul 3 sore). Tidak digunakan untuk hal yang sepenuhnya di luar kendali manusia seperti cuaca.
- **〜ことにする & 〜ことになる**:
  - `〜ことにする` = keputusan datang dari **kehendak subjek sendiri** (毎日走ることにしました = Saya memutuskan berlari setiap hari). Bentuk `〜ことにしている` berarti sudah menjadi aturan/kebiasaan pribadi.
  - `〜ことになる` = keputusan datang dari **pihak luar, organisasi, atau keadaan** (大阪で働くことになりました = Diputuskan saya bekerja di Osaka).
- **〜ようにする & 〜ようになる**:
  - `〜ようにする` = **usaha sadar** agar suatu perilaku terjadi (十二時前に寝るようにしています = Saya berusaha tidur sebelum jam 12).
  - `〜ようになる` = **hasil perubahan** dari sebelumnya tidak bisa/tidak melakukannya menjadi bisa/melakukannya (泳げるようになりました = Saya jadi bisa berenang).
- **〜なければならない / 〜なくてもいい / 〜てはいけない / 〜てもかまわない**:
  - `〜なければならない` menyatakan kewajiban (レポートを出さなければなりません). Lawannya adalah `〜なくてもいい` (tidak perlu), **bukan** `〜てはいけない` (dilarang).
  - `〜てもかまわない` memberi izin dengan nuansa "saya tidak keberatan" (ここに荷物を置いてもかまいませんか).
- **〜たほうがいい**: Memberikan saran atau nasihat yang cukup kuat (病院へ行ったほうがいいですよ). Perhatikan bahwa bentuk positifnya memakai **V-た形**, bukan bentuk kamus.

## Perbandingan Nuansa Pola Mirip
- **〜ことにする vs 〜ことになる**: Keduanya sering muncul berpasangan dalam ujian JLPT. Jika Anda sendiri yang memutuskan (misalnya diet, menabung), pakai `〜ことにする`. Jika perusahaan, sekolah, atau hasil rapat yang memutuskan (misalnya mutasi kerja, pembatalan acara), pakai `〜ことになる`.
- **〜ようにする vs 〜ようになる**: `〜ようにする` fokus pada **proses berusaha** (aktif), sedangkan `〜ようになる` fokus pada **perubahan keadaan/kemampuan** (hasil alami setelah berlatih atau seiring waktu).
- **〜なくてもいい vs 〜てはいけない**: `〜なくてもいい` = tidak wajib (boleh dilakukan, boleh tidak). `〜てはいけない` = dilarang keras (sama sekali tidak boleh dilakukan).', 'Kesalahan klasik pemula adalah menyambungkan 〜たほうがいい dengan bentuk kamus (salah: 行くほうがいい, benar: 行ったほうがいい) serta tertukar antara 〜なくてもいい (tidak perlu) dan 〜てはいけない (dilarang). Untuk saran kepada atasan, hindari 〜たほうがいい karena terkesan menggurui—gunakan 〜たらどうですか atau ungkapan yang lebih halus.', '[{"speaker":"A (Andi)","jp":"来月から東京の本社で働くことになりました。","reading":"らいげつから とうきょうの ほんしゃで はたらくことに なりました。","id":"Diputuskan bahwa mulai bulan depan saya akan bekerja di kantor pusat Tokyo."},{"speaker":"B (Mika)","jp":"本当ですか！おめでとうございます。じゃあ、もっと日本語を勉強しなければなりませんね。","reading":"ほんとうですか！おめでとうございます。じゃあ、もっと にほんごを べんきょうしなければ なりませんね。","id":"Benarkah?! Selamat ya! Kalau begitu, kamu harus belajar bahasa Jepang lebih giat lagi ya."},{"speaker":"A (Andi)","jp":"はい。それで、毎日ニュースを聞くようにしています。少しずつ聞き取れるようになりました。","reading":"はい。それで、まいにち ニュースを きくように しています。すこしずつ ききとれるように なりました。","id":"Iya. Karena itu, saya berusaha mendengarkan berita setiap hari. Sedikit demi sedikit saya jadi bisa menyimak dengan jelas."},{"speaker":"B (Mika)","jp":"素晴らしいですね。引っ越しの準備は早めに始めたほうがいいですよ。","reading":"すばらしいですね。ひっこしの じゅんびは はやめに はじめたほうが いいですよ。","id":"Hebat sekali. Persiapan pindahnya sebaiknya mulai dilakukan lebih awal, lho."}]'::jsonb, 'JLPT N4 tata bahasa ことにする ことになる ようにする ようになる たほうがいい bahasa indonesia'),
('34928c6b-adce-5d05-a0e4-c1816a5fee57', 'cca1c630-ddf7-5b0d-aec2-c46db2f5ea85', 'Mempelajari pola saran dan kebutuhan, serta menguasai keempat bentuk pengandaian utama bahasa Jepang (と・ば・たら・なら) beserta bentuk kontras 〜ても.', '## Gambaran Umum
Ini adalah salah satu bab terpenting di JLPT N4 karena membahas **empat pola pengandaian utama** (`〜と`, `〜ば`, `〜たら`, `〜なら`) yang sering membingungkan pembelajar bahasa Indonesia karena semuanya bisa diterjemahkan "kalau/jika". Selain itu, bab ini juga melengkapi ungkapan saran (`〜ないほうがいい`, `〜必要がある`, `〜たらどうですか`, `〜ばいい`) serta konsesi (`〜ても`, `もし〜たら`).

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti Utama |
| :--- | :--- | :--- |
| **〜ないほうがいい** | V-ない形 + ほうがいい | sebaiknya tidak melakukan |
| **〜必要がある** | V-辞書形 + 必要がある | perlu melakukan (kebutuhan objektif) |
| **〜たらどうですか** | V-たら形 + どうですか | bagaimana kalau ...? (usulan ringan) |
| **〜と** | V-辞書形 / V-ない形 + と | kalau / setiap kali ... pasti terjadi |
| **〜ば** | V-ば形 / いAdj(tanpa い)ければ / なAdj・N + なら | jika syarat terpenuhi, maka ... |
| **〜たら** | V-た形 / いAdj-かった / なAdj・N-だった + ら | kalau sudah / apabila ... |
| **〜なら** | Bentuk biasa (tanpa だ) + なら | kalau memang soal ... (menanggapi topik) |
| **〜ばいい** | V-ば形 + いい | cukup melakukan / sebaiknya ... |
| **〜ても** | V-て形 / いAdj-くて / なAdj・N-で + も | meskipun / walaupun ... |
| **もし〜たら** | もし + Kalimat + たら / ば | seandainya / jika saja ... |

## Penjelasan Penggunaan
- **〜ないほうがいい / 〜必要がある / 〜たらどうですか / 〜ばいい**:
  - `〜ないほうがいい`: Nasihat agar menghindari aksi (夜遅くにコーヒーを飲まないほうがいいです).
  - `〜必要がある`: Kebutuhan faktual/objektif (もっと詳しく調べる必要があります).
  - `〜たらどうですか`: Usulan yang lebih ringan dan tidak memaksa (先生に聞いたらどうですか).
  - `〜ばいい`: Menunjukkan syarat minimal yang sudah cukup, atau dipakai dalam kalimat tanya untuk meminta saran (何時に行けばいいですか = Sebaiknya pergi jam berapa?).
- **〜と**: Menyatakan akibat **otomatis/pasti terjadi** (hukum alam, mesin, petunjuk jalan, kebiasaan). Kalimat di belakang `と` **tidak boleh** berisi ajakan, perintah, permintaan, atau keinginan.
- **〜ば**: Menekankan **syarat hipotesis umum** (安く買えれば欲しいです). Jika klausa depan dan belakang memakai subjek yang sama, klausa belakang umumnya tidak berisi perintah/ajakan kecuali predikat depan berupa kata sifat atau kata kerja keadaan.
- **〜たら**: Bentuk pengandaian **paling fleksibel**. Bisa diikuti perintah, permintaan, ajakan, keinginan, dan juga menyatakan urutan waktu "kalau sudah selesai" (駅に着いたら、電話をください).
- **〜なら**: Dipakai untuk **menanggapi topik atau informasi dari lawan bicara** (A: 日本料理を食べたいです。B: 日本料理なら、お寿司がいいですよ).
- **〜ても & もし〜たら**: `〜ても` menyatakan hasil yang tetap sama meski ada hambatan (雨が降っても行きます). `もし` ditambahkan di awal untuk menekankan bahwa syaratnya masih berupa **pengandaian** yang belum tentu terjadi.

## Perbandingan Nuansa 4 Pengandaian (と・ば・たら・なら)
- **〜と**: Akibat otomatis/pasti (tombol ditekan → kembalian keluar; musim semi tiba → sakura mekar). **Tidak boleh** diikuti perintah/ajakan.
- **〜ば**: Syarat umum atau peribahasa (jika syarat A terpenuhi, hasil B tercapai).
- **〜たら**: Paling aman untuk kejadian satu kali di masa depan, urutan waktu, dan boleh diikuti permintaan/ajakan.
- **〜なら**: Menanggapi pernyataan lawan bicara atau memberikan saran berdasarkan kondisi yang sudah diangkat.', 'Aturan cepat agar tidak salah di ujian JLPT: jangan pernah menaruh perintah (〜てください), ajakan (〜ましょう), atau keinginan (〜たい) setelah 〜と! Jika kalimat belakangnya berupa permintaan atau ajakan (seperti ''Kalau sampai, telepon saya ya''), gunakan 〜たら.', '[{"speaker":"A (Taro)","jp":"京都へ旅行に行きたいんですが、いつ行けばいいですか。","reading":"きょうとへ りょこうに いきたいんですが、いつ いけば いいですか。","id":"Saya ingin berwisata ke Kyoto, sebaiknya pergi kapan ya?"},{"speaker":"B (Siti)","jp":"京都なら、秋が一番きれいですよ。でも、人気があるから早めにホテルを予約する必要がありますね。","reading":"きょうとなら、あきが いちばん きれいですよ。でも、にんきが あるから はやめに ホテルを よやくする ひつようが ありますね。","id":"Kalau Kyoto, musim gugur yang paling indah, lho. Tapi karena populer, perlu memesan hotel lebih awal ya."},{"speaker":"A (Taro)","jp":"そうですか。もし雨が降っても楽しめますか。","reading":"そうですか。もし あめが ふっても たのしめますか。","id":"Begitu ya. Seandainya turun hujan pun, apakah tetap bisa dinikmati?"},{"speaker":"B (Siti)","jp":"ええ、雨のお寺もすてきですよ。ただ、歩きやすい靴で行ったほうがいいし、重い荷物は持って行かないほうがいいですよ。","reading":"ええ、あめの おてらも すてきですよ。ただ、あるきやすい くつで いったほうが いいし、おもい にもつは もっていかないほうが いいですよ。","id":"Ya, kuil saat hujan juga indah. Hanya saja, sebaiknya pergi dengan sepatu yang nyaman dipakai jalan, dan sebaiknya tidak membawa barang berat."}]'::jsonb, 'JLPT N4 perbedaan と ば たら なら pengandaian bahasa jepang bahasa indonesia'),
('1a1ad98c-4197-537e-bf90-25038bd52cb7', '9670ad2d-6481-5bf3-88f5-9cfc17e13edd', 'Mempelajari pola penekanan konsesi, perbandingan berbanding lurus, tujuan, penyampaian pesan tidak langsung, serta ragam pola sebab-akibat dan kontras.', '## Gambaran Umum
Pelajaran ini melatih Anda menghubungkan dua klausa secara logis dengan nuansa yang tepat: menyatakan **usaha sia-sia** (`いくら〜ても`), **hubungan berbanding lurus** (`〜ば〜ほど`), **tujuan** (`〜ために`, `〜ように`), **pesan tidak langsung** (`〜ように言う`), serta **sebab-akibat dan kontras** (`〜ので`, `〜のに`, `〜し`, `〜のおかげで`, `〜のせいで`).

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti Utama |
| :--- | :--- | :--- |
| **いくら〜ても** | いくら + V-て形 / Adj-くて + も | seberapa pun ... tetap ... |
| **〜ば〜ほど** | V-ば形 + V-辞書形 + ほど / Adj-ければ + Adj + ほど | semakin ... semakin ... |
| **〜ために** | V-辞書形 / N + の + ために | demi / untuk (tujuan sengaja) |
| **〜ように（目的）** | V-可能形 / V-ない形 / V(non-kehendak) + ように | agar / supaya (keadaan yang diharapkan) |
| **〜ように言う** | V-辞書形 / V-ない形 + ように言う / 頼む / 注意する | menyuruh / berpesan agar ... |
| **〜ので** | V・いAdj(biasa) + ので / なAdj・N + なので | karena (objektif, sopan) |
| **〜のに** | V・いAdj(biasa) + のに / なAdj・N + なのに | padahal / meskipun (kecewa/heran) |
| **〜し** | Bentuk biasa + し | selain ... juga ... (menyebut banyak alasan) |
| **〜のおかげで** | V・いAdj(biasa) / なAdj+な / N+の + おかげで | berkat ... (hasil positif) |
| **〜のせいで** | V・いAdj(biasa) / なAdj+な / N+の + せいで | gara-gara ... (hasil negatif) |

## Penjelasan Penggunaan
- **いくら〜ても**: Memperkuat pola `〜ても` untuk menegaskan bahwa usaha atau tingkat sebesar apa pun tidak mengubah hasil (いくら考えても分からない = Seberapa pun dipikirkan tetap tidak tahu).
- **〜ば〜ほど**: Kata kerja atau kata sifat yang sama diulang dalam bentuk `ば` lalu bentuk kamus + `ほど` (勉強すれば勉強するほど面白くなる = Semakin dipelajari semakin menarik). Bentuk singkatnya boleh menghilangkan kata pertama (勉強するほど面白くなる).
- **〜ために & 〜ように（目的）**: Keduanya berarti "agar/untuk", tetapi jenis kata kerjanya berbeda (lihat perbandingan di bawah).
- **〜ように言う**: Dipakai untuk melaporkan perintah, peringatan, atau permintaan seseorang secara tidak langsung (医者に薬を飲むように言われました = Saya disuruh dokter agar minum obat).
- **〜ので & 〜のに**: Hati-hati dengan sambungan kata benda dan kata sifat-な—keduanya wajib memakai **な** (`なので` / `なのに`).
- **〜し**: Dipakai untuk menderetkan beberapa alasan atau sifat (安いし、美味しいし、よく来ます). Bisa juga dipakai sekali saja untuk memberi kesan "masih ada alasan lain lagi".
- **〜のおかげで & 〜のせいで**: Keduanya menunjukkan penyebab utama, namun `〜のおかげで` membawa rasa syukur (hasil baik), sedangkan `〜のせいで` menyalahkan penyebabnya (hasil buruk).

## Perbandingan Nuansa Pola Mirip
- **〜ために vs 〜ように（目的）**:
  - `〜ために` memakai **kata kerja berkehendak** (意志動詞: 買う, 行く, 勉強する) dan subjek klausa depan-belakang harus sama (車を買うために貯金する).
  - `〜ように` memakai **kata kerja non-kehendak**, **bentuk potensial**, atau **bentuk negatif 〜ない** (遅刻しないように, 日本語が話せるように).
- **〜ので vs 〜から**: `〜ので` terasa lebih objektif, lembut, dan sopan—sangat cocok untuk meminta izin atau menyampaikan alasan kepada atasan. `〜から` lebih subjektif dan kuat.
- **〜のに vs 〜ても**: `〜のに` selalu digunakan untuk fakta yang sudah terjadi dan disertai **perasaan kecewa, heran, atau tidak puas** dari pembicara. `〜ても` lebih netral dan bisa untuk pengandaian masa depan.', 'Perbedaan 〜ために dan 〜ように adalah langganan soal JLPT N4! Trik cepatnya: jika sebelum titik-titik ada bentuk potensial (〜られる/〜える) atau bentuk negatif (〜ない), jawabannya hampir pasti 〜ように (contoh: 忘れないように, 聞こえるように), bukan 〜ために.', '[{"speaker":"A (Rizal)","jp":"先生のおかげで、JLPT N4に合格できました！","reading":"せんせいの おかげで、JLPT N4に ごうかくできました！","id":"Berkat Sensei, saya berhasil lulus JLPT N4!"},{"speaker":"B (Sensei)","jp":"おめでとうございます！リザルさんが毎日一生懸命勉強したからですよ。","reading":"おめでとうございます！リザルさんが まいにち いっしょうけんめい べんきょうしたからですよ。","id":"Selamat ya! Itu karena Rizal belajar dengan sungguh-sungguh setiap hari, kok."},{"speaker":"A (Rizal)","jp":"いいえ、最初はいくら覚えても忘れてしまったのに、練習すればするほど楽しくなりました。","reading":"いいえ、さいしょは いくら おぼえても わすれてしまったのに、れんしゅうすれば するほど たのしくなりました。","id":"Tidak, awalnya padahal seberapa pun saya hafalkan tetap lupa, tapi semakin berlatih malah semakin menyenangkan."},{"speaker":"B (Sensei)","jp":"次はN3に合格するために、漢字もたくさん読めるように頑張りましょうね。","reading":"つぎは N3に ごうかくするために、かんじも たくさん よめるように がんばりましょうね。","id":"Selanjutnya, untuk lulus N3, mari berjuang agar bisa membaca banyak kanji juga ya."}]'::jsonb, 'JLPT N4 perbedaan ために dan ように ので のに おかげで せいで bahasa indonesia'),
('0754bb93-b1b6-5169-9fbe-7255ccb0c806', '83b0f54e-df49-5abb-9b35-763b08d40d7f', 'Mempelajari pola sebab emosi (〜て), fungsi/kegunaan (〜のに), topik (〜について), aksi bersamaan (〜ながら), kondisi tetap (〜まま), rentang waktu (〜あいだ・うちに), dan aspek waktu (〜ところだ).', '## Gambaran Umum
Pelajaran ini memperkaya kemampuan Anda menjelaskan **hubungan waktu, keadaan yang bertahan, topik, dan kegunaan**. Pola-pola seperti `〜あいだ` vs `〜あいだに` vs `〜うちに` serta seri `〜ところだ` sangat penting untuk mendeskripsikan kronologi peristiwa secara akurat.

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti Utama |
| :--- | :--- | :--- |
| **〜て（原因）** | V-て形 / Adj-て形 / N-で + (emosi/akibat) | karena ... (menyebabkan perasaan/kondisi) |
| **〜のに（用途）** | V-辞書形 + のに + 使う / 便利だ / 時間がかかる | untuk (kegunaan, biaya, atau waktu) |
| **〜について** | N + について / についての + N | tentang / mengenai |
| **〜ながら** | V-ます(tanpa ます) + ながら + V2 | sambil melakukan V1, melakukan V2 |
| **〜まま** | V-た形 / V-ない形 / N+の / いAdj / なAdj+な + まま | tetap dalam keadaan semula tanpa berubah |
| **〜あいだに** | V-ている / Adj / N+の + 間に | di sela waktu ketika ... (aksi selesai di satu titik) |
| **〜あいだ** | V-ている / Adj / N+の + 間 | sepanjang seluruh rentang waktu ... |
| **〜うちに** | V-辞書形 / V-ている / V-ない形 / Adj / N+の + うちに | selagi / mumpung keadaan belum berubah |
| **〜るところだ** | V-辞書形 + ところだ | baru akan tepat memulai |
| **〜ているところだ** | V-ている形 + ところだ | sedang tepat berada di tengah prosesnya |

## Penjelasan Penggunaan
- **〜て（原因）**: Menyatakan penyebab yang menimbulkan **perasaan** (びっくりする, 安心する, うれしい) atau **kondisi tak disengaja** (遅れてすみません, 頭が痛くて勉強できない). Tidak boleh diikuti kalimat perintah atau ajakan.
- **〜のに（用途）**: Berbeda dari `〜のに` (padahal)! Di sini `の` mengubah kata kerja menjadi kata benda + partikel `に` (tujuan/fungsi). Selalu diikuti kata seperti `使う` (memakai), `便利だ` (praktis), `必要だ` (perlu), atau `時間がかかる` (memakan waktu).
- **〜について**: Menunjukkan topik bahasan, diskusi, atau penelitian (日本の文化について調べています). Jika menerangkan kata benda, berubah menjadi **〜についての + N** (日本文化についての本).
- **〜ながら**: Dua tindakan dilakukan serentak oleh **subjek yang sama**. Tindakan yang lebih utama selalu diletakkan di belakang (音楽を聞きながら、掃除をします = fokus utamanya bersih-bersih).
- **〜まま**: Menunjukkan suatu keadaan dibiarkan tidak berubah, sering kali bernuansa kurang lazim atau tak disengaja (テレビをつけたまま寝てしまった = ketiduran dengan TV tetap menyala).
- **〜るところだ & 〜ているところだ**: `ところ` secara harfiah berarti "titik/momen". `今から食べるところです` = tepat sesaat sebelum mulai makan; `今コピーしているところです` = tepat sedang berlangsung sekarang.

## Perbandingan Nuansa Pola Mirip
- **〜あいだ vs 〜あいだに vs 〜うちに**:
  - `〜あいだ` (tanpa に): Aksi di belakang berlangsung **terus-menerus sepanjang rentang waktu** tersebut (夏休みの間、ずっと実家にいました).
  - `〜あいだに` (dengan に): Aksi di belakang terjadi/selesai **di satu titik di dalam rentang waktu** itu (子供が寝ている間に、晩ご飯を作りました).
  - `〜うちに`: Mengandung nuansa **"mumpung masih..."**—sebaiknya dilakukan sekarang sebelum kondisinya berubah (温かいうちに召し上がってください = makanlah selagi masih hangat; 忘れないうちにメモします = mencatat sebelum lupa).', 'Jangan tertukar antara 〜のに (padahal) dan 〜のに (untuk kegunaan)! Cek predikat di belakangnya: jika belakangnya adalah 便利だ, 役に立つ, 使う, かかる, atau 必要だ, maka artinya adalah ''untuk (fungsi/keperluan)''. Juga ingat: 〜まま memakai bentuk lampau V-た形 (つけたまま), bukan bentuk kamus.', '[{"speaker":"A (Hana)","jp":"今、何をしているところですか。","reading":"いま、なにを しているところですか。","id":"Sekarang kamu sedang melakukan apa?"},{"speaker":"B (Dedi)","jp":"日本の祭りについて調べているところです。このサイトは調べるのにとても便利ですよ。","reading":"にほんの まつりに ついて しらべているところです。この サイトは しらべるのに とても べんりですよ。","id":"Saya sedang meneliti tentang festival Jepang. Situs ini sangat praktis untuk mencari informasi, lho."},{"speaker":"A (Hana)","jp":"へえ、いいですね。私は昨日、電気をつけたまま寝てしまって、朝びっくりしました。","reading":"へえ、いいですね。わたしは きのう、でんきを つけたまま ねてしまって、あさ びっくりしました。","id":"Wah, bagus ya. Kemarin saya ketiduran dengan lampu tetap menyala, pagi-pagi kaget sekali."},{"speaker":"B (Dedi)","jp":"疲れていたんですね。コーヒーを入れましたから、温かいうちに飲んでください。","reading":"つかれていたんですね。コーヒーを いれましたから、あたたかいうちに のんでください。","id":"Pasti lelah sekali ya. Saya sudah menyeduh kopi, silakan diminum selagi masih hangat."}]'::jsonb, 'JLPT N4 perbedaan あいだ あいだに うちに まま ところだ bahasa indonesia'),
('4a0c8878-fd83-52b7-8f9d-09bf1f803e54', '9cd9fddf-46c8-55fd-aa7c-47fa81f93146', 'Mempelajari ungkapan baru saja selesai, syarat urutan wajib, serta berbagai tingkat dugaan, kabar dari orang lain, dan kemungkinan dalam bahasa Jepang.', '## Gambaran Umum
Pelajaran ini menuntaskan seri waktu (`〜たところだ`, `〜たばかり`, `〜てからでないと`) lalu memperkenalkan salah satu inti tata bahasa JLPT N4: **pola dugaan dan penyampaian informasi** (`〜そうだ` tampak vs kabarnya, `〜ようだ`, `〜みたいだ`, `〜らしい`, `〜かもしれない`, `〜でしょう`). Memahami perbedaan sumber bukti di balik tiap pola adalah kunci menguasai bab ini.

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti Utama |
| :--- | :--- | :--- |
| **〜たところだ** | V-た形 + ところだ | baru saja selesai (secara faktual barusan) |
| **〜たばかり** | V-た形 + ばかりだ | baru saja (menurut perasaan pembicara) |
| **〜てからでないと** | V-て形 + からでないと + (negatif) | jika belum selesai ..., maka belum bisa ... |
| **〜そうだ（様態）** | V-ます(tanpa ます) / いAdj(tanpa い) / なAdj + そうだ | kelihatannya / tampaknya akan ... |
| **〜そうだ（伝聞）** | Bentuk biasa + そうだ | kabarnya / katanya (dari sumber lain) |
| **〜ようだ** | V・いAdj(biasa) / なAdj+な / N+の + ようだ | sepertinya (dugaan dari bukti pancaindra) |
| **〜みたいだ** | V・いAdj(biasa) / なAdj / N + みたいだ | seperti / kelihatannya (gaya kasual dari ようだ) |
| **〜らしい** | V・いAdj(biasa) / なAdj / N + らしい | konon / sepertinya (info luar) atau "khas" |
| **〜かもしれない** | V・いAdj(biasa) / なAdj / N + かもしれない | mungkin / barangkali |
| **〜でしょう** | V・いAdj(biasa) / なAdj / N + でしょう | sepertinya / kira-kira (dugaan sopan) |

## Penjelasan Penggunaan
- **〜たところだ & 〜たばかり**: Keduanya berarti "baru saja", namun berbeda rentang waktunya (lihat perbandingan di bawah).
- **〜てからでないと**: Menyatakan syarat urutan mutlak sebelum aksi berikutnya diizinkan atau bisa terjadi. Klausa belakangnya **selalu negatif** (宿題が終わってからでないと、遊べません = Kalau PR belum selesai, tidak bisa bermain).
- **〜そうだ（様態 / Tampak）**: Kesan langsung dari penglihatan mata. Pengecualian wajib: `いい` → **よさそうだ**, `ない` → **なさそうだ**. Contoh: 雨が降りそうです (Tampaknya mau hujan), このケーキはおいしそうです (Kue ini kelihatannya enak).
- **〜そうだ（伝聞 / Kabar）**: Menyampaikan berita/ucapan yang didengar dari orang lain atau media. Sering berpasangan dengan `〜によると` (天気予報によると、明日は晴れるそうです).
- **〜ようだ & 〜みたいだ**: Dugaan subjektif pembicara berdasarkan apa yang dilihat, didengar, atau dicium (部屋が静かだ。誰もいないようだ). `〜みたいだ` lebih kasual dan langsung menempel pada kata benda/kata sifat-な tanpa `の/な`.
- **〜らしい**: Menyatakan dugaan berdasarkan informasi tidak langsung/rumor (田中さんは結婚するらしい). Jika menempel pada kata benda, juga bisa berarti "memiliki ciri khas" (今日は春らしい天気ですね = Hari ini cuacanya khas musim semi).
- **〜かもしれない & 〜でしょう**: `〜かもしれない` menyatakan kemungkinan sekitar 30–50% (遅れるかもしれません = mungkin terlambat). `〜でしょう` menyatakan dugaan yang lebih yakin (~70–80%) atau meminta persetujuan jika intonasinya naik.

## Perbandingan Nuansa Pola Mirip
- **〜たところだ vs 〜たばかり**: `〜たところだ` hanya untuk hal yang **benar-benar baru terjadi beberapa detik/menit lalu** (たった今帰ったところです). `〜たばかり` bersifat **subjektif**—bisa dipakai untuk kejadian bulan lalu atau tahun lalu selama pembicara merasa masih baru (先月日本に来たばかりです).
- **〜そうだ（様態） vs 〜そうだ（伝聞）**: Perhatikan rumus sambungannya! `おいしい` + そうだ（様態） = **おいしそうだ** (kelihatannya enak, belum makan). `おいしい` + そうだ（伝聞） = **おいしいそうだ** (katanya enak, dengar dari orang).
- **〜ようだ vs 〜らしい**: `〜ようだ` berdasar bukti langsung dari pancaindra pembicara sendiri; `〜らしい` berdasar informasi yang didengar/dibaca dari pihak luar.', 'Perhatikan baik-baik perbedaan sambungan 〜そうだ (tampak) vs 〜そうだ (kabarnya)! Jika huruf い pada kata sifat-い HILANG (おいしそうだ, さむそうだ), artinya ''kelihatannya''. Jika huruf い TETAP ADA (おいしいそうだ, さむいそうだ), artinya ''katanya/kabarnya''.', '[{"speaker":"A (Nadia)","jp":"空が暗くなってきましたね。もうすぐ雨が降りそうですよ。","reading":"そらが くらくなって きましたね。もうすぐ あめが ふりそうですよ。","id":"Langitnya mulai gelap ya. Tampaknya sebentar lagi akan turun hujan."},{"speaker":"B (Ken)","jp":"本当ですね。天気予報によると、夕方から強くなるそうです。","reading":"ほんとうですね。てんきよほうによると、ゆうがたから つよくなる そうです。","id":"Benar juga. Menurut prakiraan cuaca, kabarnya mulai sore akan semakin deras."},{"speaker":"A (Nadia)","jp":"傘を持ってきませんでした。帰るときに濡れるかもしれません。","reading":"かさを もってきませんでした。かえるときに ぬれるかも しれません。","id":"Saya tidak membawa payung. Saat pulang nanti mungkin saya akan kehujanan."},{"speaker":"B (Ken)","jp":"私は先月買ったばかりの折りたたみ傘がありますから、一緒に使いましょう。","reading":"わたしは せんげつ かったばかりの おりたたみがさが ありますから、いっしょに つかいましょう。","id":"Saya punya payung lipat yang baru saja dibeli bulan lalu, jadi mari kita pakai bersama."}]'::jsonb, 'JLPT N4 perbedaan そうだ ようだ みたいだ らしい たところ たばかり bahasa indonesia'),
('10e946e3-b30f-53a8-be86-13c30a4a8a73', '378539e1-7e38-522d-8207-45c848febd58', 'Mempelajari pola keyakinan logis dan sumber informasi, cara mengungkapkan perasaan/keinginan orang ketiga, menyisipkan kalimat tanya, serta memperkenalkan istilah.', '## Gambaran Umum
Memasuki Unit 2 Tata Bahasa N4, pelajaran ini melatih Anda mengekspresikan **keyakinan kuat** (`〜はずだ`, `〜はずがない`, `〜にちがいない`) dan **mengutip sumber** (`〜によると`), **mendeskripsikan emosi orang lain** (`〜がる`, `〜たがる`), **menyisipkan pertanyaan ke dalam kalimat** (`〜かどうか`, `〜疑問詞〜か`), serta **menyebutkan nama dan definisi** (`〜という`, `〜というのは〜のことだ`).

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti Utama |
| :--- | :--- | :--- |
| **〜はずだ** | V・いAdj(biasa) / なAdj+な / N+の + はずだ | seharusnya ... (berdasarkan alasan logis) |
| **〜はずがない** | V・いAdj(biasa) / なAdj+な / N+の + はずがない | tidak mungkin ... (menurut logika) |
| **〜によると** | N + によると + 〜そうだ / 〜らしい | menurut (sumber informasi) |
| **〜にちがいない** | V・いAdj(biasa) / なAdj / N + にちがいない | pasti / tidak salah lagi |
| **〜がる** | いAdj(tanpa い) / なAdj + がる | tampak merasakan (emosi orang ketiga) |
| **〜たがる** | V-ます(tanpa ます) + たがる | tampak ingin melakukan (orang ketiga) |
| **〜かどうか** | V・いAdj(biasa) / なAdj / N + かどうか | apakah ... atau tidak |
| **〜（疑問詞）〜か** | Kata tanya + ... + bentuk biasa(tanpa だ) + か | menyisipkan kalimat tanya (siapa/kapan/di mana/dll.) |
| **〜という** | N1 + という + N2 | N2 yang bernama / disebut N1 |
| **〜というのは〜のことだ** | N + というのは + penjelasan + のことだ | yang dimaksud dengan N adalah ... |

## Penjelasan Penggunaan
- **〜はずだ & 〜はずがない**: Menyatakan kesimpulan logis yang didasari bukti, jadwal, atau pengetahuan (彼女はもう会社に着いているはずです = Dia seharusnya sudah tiba di kantor; あの人が嘘をつくはずがありません = Dia tidak mungkin berbohong).
- **〜によると**: Menyebutkan sumber berita, laporan, atau cerita. Akhir kalimatnya **wajib** memakai bentuk penyampaian kabar seperti `〜そうだ`, `〜らしい`, atau `〜ということだ`.
- **〜にちがいない**: Keyakinan sangat kuat (hampir 100%) dari penilaian pembicara (鍵はかばんの中にあるにちがいありません = Kuncinya pasti ada di dalam tas).
- **〜がる & 〜たがる**: Dalam bahasa Jepang, kata sifat perasaan (嬉しい, 寂しい, 欲しい) dan `〜たい` tidak boleh dipakai langsung untuk orang ketiga sebagai fakta mutlak. Ubahlah menjadi kata kerja Golongan I dengan `〜がる / 〜たがる` (sering dalam bentuk `〜がっている` = tampak sedang merasakan/menginginkan). Catatan: untuk `〜たがる`, partikel objek memakai **を** (新しいスマホ**を**買いたがっています).
- **〜かどうか & 〜（疑問詞）〜か**: Keduanya menyisipkan pertanyaan sebagai klausa di dalam kalimat utama (diikuti `分かります`, `知っています`, `調べます`, dll.). Gunakan `〜かどうか` untuk pertanyaan Ya/Tidak, dan `〜疑問詞〜か` untuk pertanyaan dengan kata tanya (いつ, どこ, だれ, なに, どう).
- **〜という & 〜というのは〜のことだ**: `〜という` memperkenalkan nama yang belum dikenal lawan bicara (「さくら」という喫茶店). `〜というのは〜のことだ` menjelaskan definisi suatu istilah (「お盆」というのは、夏の伝統的な休みのことです).

## Perbandingan Nuansa Pola Mirip
- **〜はずだ vs 〜にちがいない**: `〜はずだ` menekankan **alasan objektif/logis** (karena jadwalnya jam 9, seharusnya sudah sampai). `〜にちがいない` menekankan **keyakinan kuat/intuisi subjektif** pembicara ("pasti begitu, tak salah lagi!").
- **〜たい vs 〜たがる**: `〜たい` dipakai untuk diri sendiri (私は日本へ行きたい) atau bertanya langsung ke lawan bicara (日本へ行きたいですか). `〜たがる` dipakai untuk **orang ketiga** (妹は日本へ行きたがっています).', 'Kesalahan sangat umum pada pola 〜かどうか dan 〜疑問詞〜か adalah membiarkan kopula だ sebelum か untuk kata benda/kata sifat-な (salah: 彼が学生だかどうか, benar: 彼が学生かどうか). Selain itu, jangan lupa bahwa kalimat yang diawali 〜によると harus ditutup dengan 〜そうだ atau 〜らしい, bukan 〜と思います.', '[{"speaker":"A (Fajar)","jp":"ニュースによると、明日「はるか」という台風が近づくそうですよ。","reading":"ニュースによると、あした「はるか」という たいふうが ちかづく そうですよ。","id":"Menurut berita, kabarnya besok topan bernama ''Haruka'' akan mendekat, lho."},{"speaker":"B (Yuna)","jp":"えっ、明日の試合が行われるかどうか分かりませんね。","reading":"えっ、あしたの しあいが おこなわれるかどうか わかりませんね。","id":"Hah, kita jadi tidak tahu apakah pertandingan besok akan dilaksanakan atau tidak ya."},{"speaker":"A (Fajar)","jp":"こんなに風が強いなら、中止になるにちがいありません。でも、弟はすごく行きたがっているんです。","reading":"こんなに かぜが つよいなら、ちゅうしに なるに ちがいありません。でも、おとうとは すごく いきたがっているんです。","id":"Kalau anginnya sekencang ini, pasti akan dibatalkan. Tapi adik laki-laki saya tampak ingin sekali pergi."},{"speaker":"B (Yuna)","jp":"夕方までには公式サイトにお知らせが出るはずですから、いつ発表されるか確認しましょう。","reading":"ゆうがたまでには こうしきサイトに おしらせが でるはずですから、いつ はっぴょうされるか かくにんしましょう。","id":"Menjelang sore seharusnya ada pengumuman di situs resmi, jadi mari kita cek kapan diumumkannya."}]'::jsonb, 'JLPT N4 tata bahasa はずだ にちがいない がる たがる かどうか という bahasa indonesia'),
('7d34da90-8a50-5d0b-924d-15659fad25b2', '5ee26b22-6b15-5470-848a-40c15fb7e3af', 'Mempelajari pola perbandingan negatif, perumpamaan, batasan dan penekanan, contoh kasual, pembentukan kata benda sifat, variasi berdasarkan faktor, serta bentuk pasif (受身形).', '## Gambaran Umum
Pelajaran ini menggabungkan berbagai ekspresi perbandingan, pembatasan, dan deskripsi yang sangat sering muncul dalam bacaan maupun percakapan N4 (`〜ほど〜ない`, `〜ように`, `〜しか〜ない`, `〜ばかり`, `〜でも`, `〜とか〜とか`, `〜さ`, `〜によって`, `〜なかなか〜ない`), serta memperkenalkan **bentuk pasif (`〜(ら)れる（受身）`)** yang menjadi fondasi tata bahasa menengah.

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti Utama |
| :--- | :--- | :--- |
| **〜ほど〜ない** | N + ほど + Adj/V(negatif) | tidak se-... (pembanding) |
| **〜ように（例え）** | N + のように (+ V/Adj) / のような (+ N) | seperti / bagaikan (perumpamaan/contoh) |
| **〜しか〜ない** | N + しか + V/Adj(negatif) | hanya ... (nuansa sedikit/kurang) |
| **〜ばかり** | N + ばかり | hanya itu-itu saja / melulu |
| **〜でも（例示）** | N + でも | ... atau semacamnya (saran ringan) |
| **〜とか〜とか** | N1 / V1 + とか + N2 / V2 + とか | seperti ... dan ... (kasual) |
| **〜さ** | いAdj(tanpa い) / なAdj + さ | ukuran/tingkat sifat (menjadi kata benda) |
| **〜によって** | N + によって / による (+ N) | tergantung pada / oleh (pelaku pasif) |
| **〜なかなか〜ない** | なかなか + V(negatif) | tidak kunjung ... / sulit sekali ... |
| **〜(ら)れる（受身）** | V-受身形 (Gol. I: u→areru, Gol. II: る→られる, する→される, 来る→来られる) | di-... / terkena aksi (bentuk pasif) |

## Penjelasan Penggunaan
- **〜ほど〜ない**: Membandingkan dua hal dengan menyatakan subjek tidak mencapai level pembandingnya (今年の冬は去年ほど寒くありません = Musim dingin tahun ini tidak sedingin tahun lalu).
- **〜ように（例え）**: Menyatakan kemiripan sifat atau contoh. Pakai **〜のように** jika menerangkan kata kerja/kata sifat (スポーツ選手のように速い), dan **〜のような** jika menerangkan kata benda (あなたのような人 = orang sepertimu).
- **〜しか〜ない & 〜ばかり**: `〜しか` selalu wajib ditutup dengan bentuk negatif (五百円しかありません = cuma ada 500 yen). `〜ばかり` menyoroti dominasi satu hal secara berlebihan (甘い物ばかり食べる = makan makanan manis melulu).
- **〜でも（例示） & 〜とか〜とか**: `〜でも` memberi satu contoh santai saat mengajak (お茶でも飲みませんか = mau minum teh atau semacamnya?). `〜とか〜とか` adalah versi kasual dari `〜や〜など` yang bisa dipakai baik untuk kata benda maupun kata kerja.
- **〜さ**: Mengubah kata sifat menjadi kata benda ukuran (高い→高さ = ketinggian, 長い→長さ = panjang, 親切→親切さ = kebaikan hati). Pengecualian: `いい` → **よさ**.
- **〜によって**: Di N4 paling sering berarti **"tergantung pada"** (国によって習慣が違う = tergantung negaranya, kebiasaannya berbeda) atau **"oleh"** dalam kalimat pasif untuk karya/penemuan (この本は夏目漱石によって書かれました).
- **〜なかなか〜ない**: Jika diikuti bentuk negatif, `なかなか` berarti "tidak kunjung / sulit terjadi" (バスがなかなか来ません = busnya tidak kunjung datang). *(Jika diikuti bentuk positif, artinya berbeda: "lumayan/cukup bagus".)*
- **〜(ら)れる（受身）**: Menyatakan subjek dikenai tindakan. Pelaku ditandai partikel **に** (私は先生**に**褒められました = Saya dipuji guru). Dalam bahasa Jepang ada juga **pasif merugikan (迷惑の受身)** seperti 雨に降られました (Saya kehujanan).

## Perbandingan Nuansa Pola Mirip
- **〜しか〜ない vs 〜だけ**: Keduanya berarti "hanya", tetapi `〜だけ` bersifat netral (500 yen saja sudah cukup: 五百円だけでいい), sedangkan `〜しか〜ない` membawa **nuansa kurang/sedikit/kecewa** dari pembicara (五百円しかない = cuma ada 500 yen!).
- **〜(ら)れる（受身） vs 〜(ら)れる（可能）**: Bentuk Golongan II (`食べられる`, `見られる`) dan `来られる` persis sama untuk pasif maupun potensial! Bedakan dari konteks dan partikel pelakunya: jika ada pelaku bertanda **に** (犬**に**食べられた = dimakan anjing), itu bentuk **pasif**.', 'Waspadai dua jebakan umum di bab ini: pertama, jangan menggabungkan 〜しか dengan kalimat positif (salah: 五百円しかあります, benar: 五百円しかありません). Kedua, untuk kata kerja Golongan I berakhiran う (seperti 買う, 言う), bentuk pasifnya berubah menjadi わ + れる (買われる, 言われる), bukan あれる!', '[{"speaker":"A (Putri)","jp":"待っていますが、バスがなかなか来ませんね。少し寒いし、喫茶店でコーヒーでも飲みませんか。","reading":"まっていますが、バスが なかなか きませんね。すこし さむいし、きっさてんで コーヒーでも のみませんか。","id":"Sudah ditunggu, tapi busnya tidak kunjung datang ya. Agak dingin juga, mau minum kopi atau semacamnya di kedai kopi?"},{"speaker":"B (Satoshi)","jp":"いいですね！でも、財布に三百円しか入っていません。今日は去年ほど寒くないから、歩きましょうか。","reading":"いいですね！でも、さいふに さんびゃくえんしか はいっていません。きょうは きょねんほど さむくないから、あるきましょうか。","id":"Boleh juga! Tapi di dompet saya hanya ada 300 yen. Hari ini tidak sedingin tahun lalu, bagaimana kalau kita jalan kaki saja?"},{"speaker":"A (Putri)","jp":"そうですね。あ、私、さっき知らない人に道を聞かれたんですよ。","reading":"そうですね。あ、わたし、さっき しらない ひとに みちを きかれたんですよ。","id":"Betul juga. Oh ya, tadi saya ditanya jalan oleh orang yang tidak saya kenal, lho."},{"speaker":"B (Satoshi)","jp":"へえ、プトリさんは日本人のように日本語が上手ですからね。休みの日は映画を見るとか買い物するとか、よく出かけますか。","reading":"へえ、プトリさんは にほんじんのように にほんごが じょうずですからね。やすみの ひは えいがを みるとか かいものするとか、よく でかけますか。","id":"Wah, soalnya Putri pintar bahasa Jepang seperti orang Jepang sih. Di hari libur, apakah kamu sering keluar seperti nonton film atau belanja?"}]'::jsonb, 'JLPT N4 tata bahasa ほどない しかない によって なかなか 受身形 pasif bahasa indonesia'),
('dd729224-4e24-5f46-9929-772431d02417', 'b861700b-5002-58e9-a4e6-d4665b2ec853', 'Mempelajari bentuk kausatif (menyuruh/mengizinkan), kausatif-pasif (terpaksa), permintaan izin sopan, serta pengantar bahasa hormat (Keigo: Sonkeigo dan Kenjougo).', '## Gambaran Umum
Pelajaran ini membahas dua tonggak penting di akhir level N4: (1) **bentuk kausatif (`〜(さ)せる`) dan kausatif-pasif (`〜(さ)せられる`)** beserta bentuk izin sopannya (`〜(さ)せてください`), dan (2) **dasar-dasar Keigo (敬語 / bahasa sopan-hormat)** meliputi pola umum (`お〜になる`, `お〜する`, `お〜ください`, `ご〜ください`) serta kata kerja khusus Sonkeigo (`いらっしゃる`, `おっしゃる`, `召し上がる`).

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti Utama |
| :--- | :--- | :--- |
| **〜(さ)せる（使役）** | V-使役形 (Gol. I: u→aseru, Gol. II: る→させる, する→させる, 来る→来させる) | menyuruh / membiarkan / mengizinkan |
| **〜(さ)せられる（使役受身）** | V-使役受身形 (Gol. I: u→aserareru / asareru, Gol. II: る→させられる) | dipaksa / terpaksa melakukan |
| **〜(さ)せてください** | V-使役て形 + ください | izinkan saya melakukan ... (sopan) |
| **お〜になる** | お + V-ます(tanpa ます) + になる | Sonkeigo umum (meninggikan aksi orang lain) |
| **お〜する** | お + V-ます(tanpa ます) + する | Kenjougo umum (merendahkan aksi sendiri) |
| **お〜ください** | お + V-ます(tanpa ます) + ください | silakan ... (permintaan sopan kata kerja asli) |
| **ご〜ください** | ご + N(kata kerja する) + ください | silakan ... (permintaan sopan kata Sino-Jepang) |
| **いらっしゃる** | Sonkeigo dari 行く / 来る / いる | pergi / datang / berada (hormat) |
| **おっしゃる** | Sonkeigo dari 言う | berkata / mengatakan (hormat) |
| **召し上がる** | Sonkeigo dari 食べる / 飲む | makan / minum (hormat) |

## Penjelasan Penggunaan
- **〜(さ)せる（使役 / Kausatif）**: Mempunyai dua arti tergantung konteks: **menyuruh** (母は私に野菜を食べさせます = Ibu menyuruh saya makan sayur) atau **mengizinkan/membiarkan** (子供に好きなことをさせます = Membiarkan anak melakukan hal yang disukainya). Untuk kata kerja intransitif, orang yang disuruh memakai partikel **を** atau **に**; untuk kata kerja transitif (sudah ada `を`), orang yang disuruh wajib memakai partikel **に**.
- **〜(さ)せられる（使役受身）**: Menyatakan subjek **terpaksa/disuruh** melakukan sesuatu. Pada Golongan I (kecuali yang berakhiran す), bentuk pendek `〜される` jauh lebih sering dipakai dalam percakapan (飲む→飲まされる, 待つ→待たされる).
- **〜(さ)せてください**: Sangat sopan untuk meminta izin melakukan sesuatu demi keperluan pribadi (今日は早退させてください = Izinkan saya pulang lebih awal hari ini).
- **Konsep Dasar Keigo (Sonkeigo vs Kenjougo)**:
  - **Sonkeigo (尊敬語 / Bahasa Meninggikan)**: Dipakai **hanya untuk tindakan atasan, guru, tamu, atau orang yang dihormati** (`お〜になる`, `お〜ください`, `いらっしゃる`, `おっしゃる`, `召し上がる`). **Jangan pernah dipakai untuk diri sendiri!**
  - **Kenjougo (謙譲語 / Bahasa Merendahkan)**: Dipakai **hanya untuk tindakan diri sendiri** (atau keluarga/perusahaan sendiri) yang ditujukan kepada orang yang dihormati (`お〜する`: お荷物をお持ちします = Biar saya bawakan barang Anda).

## Perbandingan Nuansa Pola Mirip
- **お〜ください vs ご〜ください**: `お〜ください` menempel pada **kata kerja asli Jepang (和語)** dalam bentuk V-ます tanpa ます (お座りください, お待ちください). `ご〜ください` menempel pada **kata benda Sino-Jepang (漢語)** yang biasanya digabung dengan `する` (ご注意ください, ご確認(かくにん)ください).
- **〜てもいいですか vs 〜(さ)せてください**: `〜てもいいですか` adalah meminta izin secara umum (Bolehkah saya...?). `〜(さ)せてください` lebih hormat dan formal (Mohon izinkan saya...), sering dipakai di lingkungan kerja atau kampus.', 'Perhatikan konjugasi bentuk ます dari いらっしゃる dan おっしゃる! Meski berakhiran る, bentuk sopannya tidak memakai り, melainkan い: いらっしゃいます (bukan いらっしゃります) dan おっしゃいます (bukan おっしゃります). Dan ingat aturan mutlak Keigo: jangan pernah memakai Sonkeigo (seperti お帰りになる atau 召し上がる) untuk diri sendiri!', '[{"speaker":"A (Budi)","jp":"すみません、山田部長はいらっしゃいますか。","reading":"すみません、やまだぶちょうは いらっしゃいますか。","id":"Permisi, apakah Kepala Bagian Yamada ada di tempat?"},{"speaker":"B (Resepsionis)","jp":"ただいま会議中でございます。どうぞこちらの椅子にお座りください。お茶をお持ちします。","reading":"ただいま かいぎちゅうで ございます。どうぞ こちらの いすに おすわりください。おちゃを おもちします。","id":"Saat ini beliau sedang dalam rapat. Silakan duduk di kursi sebelah sini. Biar saya bawakan teh untuk Anda."},{"speaker":"A (Budi)","jp":"ありがとうございます。部長がお帰りになったら、一言お話しさせてください。","reading":"ありがとうございます。ぶちょうが おかえりになったら、ひとこと おはなしさせて ください。","id":"Terima kasih. Kalau Kepala Bagian sudah kembali, mohon izinkan saya berbicara sepatah dua patah kata."},{"speaker":"B (Resepsionis)","jp":"承知いたしました。部長が「少し遅れる」とおっしゃっていましたので、どうぞお茶を召し上がってお待ちください。","reading":"しょうちいたしました。ぶちょうが「すこし おくれる」と おっしゃっていましたので、どうぞ おちゃを めしあがって おまちください。","id":"Baik, saya mengerti. Karena Kepala Bagian tadi mengatakan akan sedikit terlambat, silakan nikmati tehnya sambil menunggu."}]'::jsonb, 'JLPT N4 tata bahasa 使役形 使役受身 敬語 sonkeigo kenjougo bahasa indonesia'),
('6cbc52ca-bb08-50d3-8c99-ef925ead3cfe', '8ae5cef4-f7cf-5916-859d-a025805c5ee8', 'Melengkapi kosakata khusus Keigo tingkat N4, baik kata kerja hormat (Sonkeigo) maupun kata kerja merendah (Kenjougo) yang wajib dikuasai untuk situasi formal dan dunia kerja.', '## Gambaran Umum
Melanjutkan pelajaran Keigo sebelumnya, bab ini merangkum **kata kerja khusus Sonkeigo dan Kenjougo** yang bentuknya berubah total (tidak memakai pola umum `お〜になる` atau `お〜する`). Menguasai pasangan kata kerja ini sangat krusial untuk lulus JLPT N4 maupun berkomunikasi sopan di Jepang.

## Ringkasan Pola & Rumus Sambungan
| Pola | Jenis Keigo | Padanan Kata Kerja Biasa | Arti Utama |
| :--- | :--- | :--- | :--- |
| **ご覧になる** | Sonkeigo | 見る | melihat / menonton (hormat) |
| **なさる** | Sonkeigo | する | melakukan (hormat) |
| **くださる** | Sonkeigo | くれる | memberi kepada saya (hormat) |
| **〜てくださる** | Sonkeigo | 〜てくれる | berkenan melakukan bantuan untuk saya |
| **いたす** | Kenjougo | する | melakukan (merendah) |
| **まいる** | Kenjougo | 行く / 来る | pergi / datang (merendah) |
| **申す（もうす）** | Kenjougo | 言う | mengatakan / bernama (merendah) |
| **いただく** | Kenjougo | もらう / 食べる / 飲む | menerima / makan / minum (merendah) |
| **〜ていただく** | Kenjougo | 〜てもらう | menerima / memohon bantuan atasan |
| **おる** | Kenjougo | いる / 〜ている | berada / sedang melakukan (merendah) |

## Penjelasan Penggunaan
- **Sonkeigo (untuk tindakan atasan, guru, tamu)**:
  - `ご覧になる`: Dipakai saat menanyakan atau mempersilakan tamu melihat sesuatu (こちらの資料をご覧になりましたか = Apakah Anda sudah melihat dokumen ini?). Bentuk permintaannya adalah **ご覧ください**.
  - `なさる`: Sama seperti `いらっしゃる`, bentuk sopannya berakhiran **います** → **なさいます** (休日は何をなさいますか = Hari libur Anda melakukan apa?).
  - `くださる` & `〜てくださる`: Bentuk sopannya adalah **くださいます** (先生が推薦状をくださいました / 社長が送ってくださいました).
- **Kenjougo (untuk tindakan diri sendiri)**:
  - `いたす`: Bentuk merendah dari `する`, sangat sering dipakai bersama kata benda Sino-Jepang (確認いたします = saya akan memeriksa; 連絡いたします = saya akan menghubungi).
  - `まいる`: Bentuk merendah dari `行く` dan `来る` (明日十時にそちらへまいります = Besok jam 10 saya akan datang ke tempat Anda).
  - `申す`: Bentuk merendah dari `言う`, paling terkenal saat memperkenalkan diri secara resmi (田中と申します = Nama saya Tanaka).
  - `いただく` & `〜ていただく`: Dipakai saat menerima sesuatu atau bantuan dari orang yang dihormati (部長からお土産をいただきました / 先生に教えていただいています). Juga menjadi asal ungkapan **いただきます** sebelum makan.
  - `おる`: Bentuk merendah dari `いる`, sering digabung dengan bentuk `て` menjadi **〜ております** (ただいま担当者を探しております = Saat ini saya sedang mencari penanggung jawabnya).

## Perbandingan Nuansa Pola Mirip
- **くださる vs いただく（〜てくださる vs 〜ていただく）**:
  - Jika **atasan/guru adalah subjek** (`先生が`), wajib pakai Sonkeigo: **〜てくださる** (先生が教えてくださいました).
  - Jika **saya adalah subjek** (`私は先生に`), wajib pakai Kenjougo: **〜ていただく** (私は先生に教えていただきました).
- **いらっしゃる vs まいる・おる**: Untuk `行く/来る/いる`, jika pelakunya orang yang dihormati pakai `いらっしゃる`; jika pelakunya diri sendiri, pakai `まいる` (pergi/datang) atau `おる` (berada/sedang).', 'Cara termudah agar tidak tertukar di soal Keigo JLPT adalah selalu cek SIAPA SUBJEK kalimatnya terlebih dahulu! Jika subjeknya atasan/guru/tamu → pilih Sonkeigo (ご覧になる, なさる, くださる). Jika subjeknya ''saya'' atau pihak perusahaan sendiri → pilih Kenjougo (いたす, まいる, 申す, いただく, おる). Jangan lupa bentuk ます dari なさる dan くださる adalah なさいます dan くださいます.', '[{"speaker":"A (Raka)","jp":"初めまして、ラカと申します。本日、東京からまいりました。","reading":"はじめまして、ラカと もうします。ほんじつ、とうきょうから まいりました。","id":"Perkenalkan, nama saya Raka. Hari ini saya datang dari Tokyo."},{"speaker":"B (Klien)","jp":"よくいらっしゃいました。お送りした資料はもうご覧になりましたか。","reading":"よく いらっしゃいました。おおくりした しりょうは もう ごらんに なりましたか。","id":"Selamat datang. Apakah Anda sudah melihat dokumen yang saya kirimkan?"},{"speaker":"A (Raka)","jp":"はい、確認いたしました。先ほど佐藤部長にも詳しく教えていただきました。","reading":"はい、かくにんいたしました。さきほど さとうぶちょうにも くわしく おしえていただきました。","id":"Ya, saya sudah memeriksanya. Tadi saya juga sudah diajari secara rinci oleh Kepala Bagian Sato."},{"speaker":"B (Klien)","jp":"それはよかったです。では、会議室へご案内いたします。","reading":"それは よかったです。では、かいぎしつへ ごあんないいたします。","id":"Syukurlah kalau begitu. Baik, saya akan mengantar Anda ke ruang rapat."}]'::jsonb, 'JLPT N4 keigo khusus ご覧になる なさる くださる いたす まいる 申す いただく おる bahasa indonesia'),
('8ff6b589-e19e-5423-9db9-666aef3216eb', 'bbd7ffc6-4e40-57c4-9eb4-eae2fa978435', 'Menuntaskan materi Keigo N4 dengan bentuk hormat untuk ''mengetahui'' (ご存じだ) serta bentuk sangat sopan dari kopula です (〜でございます).', '## Gambaran Umum
Sebagai penutup seluruh rangkaian tata bahasa JLPT N4, pelajaran singkat ini memperkenalkan dua ungkapan kesopanan tingkat tinggi yang sangat sering Anda dengar dalam pelayanan pelanggan (toko, hotel, restoran), pengumuman stasiun/bandara, serta percakapan bisnis di Jepang: **ご存じだ** (Sonkeigo dari 知っている) dan **〜でございます** (Teineigo tingkat tinggi dari です).

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Jenis Keigo | Arti Utama |
| :--- | :--- | :--- | :--- |
| **ご存じだ** | N + を + ご存じです / ご存じですか | Sonkeigo (untuk 知っている) | mengetahui (bentuk hormat) |
| **〜でございます** | N / なAdj + でございます | Teineigo tingkat tinggi (untuk です) | adalah / merupakan (sangat sopan) |

## Penjelasan Penggunaan
- **ご存じだ（ご存じです）**: Merupakan bentuk hormat (Sonkeigo) untuk **知っている** (mengetahui), sehingga **hanya dipakai untuk menanyakan atau menyebut pengetahuan orang yang dihormati** (山田さんの連絡先をご存じですか = Apakah Anda mengetahui kontak saudara Yamada?). Untuk menyatakan diri sendiri tahu/tidak tahu secara merendah (Kenjougo), gunakan **存じております** (saya mengetahui) atau **存じません** (saya tidak mengetahui).
- **〜でございます**: Merupakan bentuk sangat sopan (丁寧語 tingkat tinggi) dari **です** (dan bentuk sopan dari `ある` adalah **ございます**). Dipakai oleh staf layanan pelanggan, resepsionis, pembawa acara, atau saat berbicara resmi kepada klien (こちらが受付でございます = Sebelah sini adalah meja resepsionis; お待たせいたしました、コーヒーでございます = Terima kasih sudah menunggu, ini kopinya).

## Perbandingan Nuansa Pola Mirip
- **ご存じですか vs 知っていますか**: `知っていますか` adalah bentuk sopan standar untuk teman, rekan sejawat, atau percakapan biasa. Saat bertanya kepada guru, atasan, atau tamu, gunakan **ご存じですか** agar terdengar hormat dan profesional.
- **ご存じです vs 存じております**: Hati-hati! Keduanya memakai kanji `存`, tetapi **ご存じです** adalah Sonkeigo (untuk lawan bicara/atasan), sedangkan **存じております / 存じません** adalah Kenjougo (untuk diri sendiri). Jangan pernah menjawab pertanyaan dengan 「はい、ご存じです」!
- **〜です vs 〜でございます**: `〜です` sopan untuk percakapan umum sehari-hari, sedangkan `〜でございます` memberikan kesan sangat resmi, halus, dan penuh pelayanan.', 'Kesalahan paling klasik pada ご存じだ adalah memakainya untuk diri sendiri saat menjawab pertanyaan (salah: はい、ご存じです). Jika ditanya ''〜をご存じですか'', jawablah dengan ''はい、存じております'' (Ya, saya tahu) atau ''いいえ、存じません'' (Tidak, saya tidak tahu) dalam situasi formal, atau cukup ''はい、知っています'' dalam situasi semi-formal.', '[{"speaker":"A (Tamu)","jp":"すみません、こちらの近くに郵便局があるかご存じですか。","reading":"すみません、こちらの ちかくに ゆうびんきょくが あるか ごぞんじですか。","id":"Permisi, apakah Anda tahu apakah ada kantor pos di dekat sini?"},{"speaker":"B (Staf Hotel)","jp":"はい、存じております。ホテルを出て右へ三分ほど歩いたところにございます。","reading":"はい、ぞんじております。ホテルを でて みぎへ さんぷんほど あるいた ところに ございます。","id":"Ya, saya tahu. Letaknya sekitar tiga menit berjalan kaki ke kanan setelah keluar dari hotel."},{"speaker":"A (Tamu)","jp":"ありがとうございます。あと、チェックアウトは何時までですか。","reading":"ありがとうございます。あと、チェックアウトは なんじまでですか。","id":"Terima kasih. Lalu, check-out sampai jam berapa ya?"},{"speaker":"B (Staf Hotel)","jp":"チェックアウトは午前十一時まででございます。ほかに何かご質問はございますか。","reading":"チェックアウトは ごぜん じゅういちじまでで ございます。ほかに なにか ごしつもんは ございますか。","id":"Check-out sampai pukul sebelas pagi. Apakah ada pertanyaan lain?"}]'::jsonb, 'JLPT N4 keigo ご存じです でございます 存じております bahasa indonesia'),
('a674501d-8420-575d-860e-2ed22bc5b41c', 'be103c1f-855a-5c5c-946e-aa31e222f9ad', 'Mempelajari fondasi kalimat nomina sopan bahasa Jepang (bentuk positif, negatif, lampau), partikel akhir kalimat untuk bertanya dan memberi nuansa, serta kata tunjuk benda dan tempat (ko-so-a).', '## Fungsi Inti Pelajaran
Pelajaran pertama ini adalah pintu gerbang membentuk kalimat dasar bahasa Jepang dengan sopan (*teineigo*). Anda akan belajar cara memperkenalkan diri atau menyatakan fakta menggunakan kopula **です**, mengubahnya ke bentuk negatif dan lampau, menambahkan nuansa percakapan di akhir kalimat (**か・ね・よ**), serta menunjuk benda dan lokasi berdasarkan jarak.

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti / Fungsi |
| --- | --- | --- |
| **〜は〜です** | `N1 + は + N2 + です` | A adalah B (positif sopan) |
| **〜ではありません** | `N / な-Adj + ではありません` | bukan ... (negatif sopan; lisan: `じゃありません`) |
| **〜でした** | `N / な-Adj + でした` | dulu adalah ... (lampau positif sopan) |
| **〜ではありませんでした** | `N / な-Adj + ではありませんでした` | dulu bukan ... (lampau negatif sopan) |
| **〜か** | `Kalimat sopan + か` | apakah ...? (penanda kalimat tanya) |
| **〜ね** | `Kalimat + ね` | ... ya / ... kan (mencari persetujuan) |
| **〜よ** | `Kalimat + よ` | ... lho (memberi informasi baru / penekanan) |
| **これ / それ / あれ** | `これ・それ・あれ + は + N + です` | ini / itu / itu di sana (berdiri sendiri) |
| **この / その / あの** | `この・その・あの + N` | ... ini / itu / itu di sana (diikuti kata benda) |
| **ここ / そこ / あそこ** | `ここ・そこ・あそこ + は + Tempat + です` | di sini / di situ / di sana (lokasi) |

## Penjelasan Penggunaan
- **4 Bentuk Kopula です**: Digunakan pada kata benda (N) dan kata sifat-な. Bentuk `ではありません` lebih formal/tulisan, sedangkan `じゃありません` lebih sering terdengar dalam percakapan sehari-hari.
  - *Contoh*: 私は学生です。(Saya adalah pelajar.) / 昨日は雨ではありませんでした。(Kemarin tidak hujan.)
- **Partikel Akhir Kalimat (か・ね・よ)**:
  - `〜か`: Cukup tambahkan `か` di akhir kalimat sopan tanpa perlu tanda tanya (`?`) dalam penulisan baku. *Contoh*: あなたは日本人ですか。(Apakah Anda orang Jepang?)
  - `〜ね`: Mengajak lawan bicara sepakat atas hal yang sama-sama diketahui/dirasakan. *Contoh*: 今日はいい天気ですね。(Hari ini cuacanya bagus, ya.)
  - `〜よ`: Menekankan informasi yang menurut pembicara belum diketahui lawan bicara. *Contoh*: この映画はとても面白いですよ。(Film ini sangat menarik, lho.)
- **Sistem Jarak Ko-So-A (こ・そ・あ)**:
  - **こ-** (`これ / この / ここ`): dekat dengan pembicara.
  - **そ-** (`それ / その / そこ`): dekat dengan lawan bicara.
  - **あ-** (`あれ / あの / あそこ`): jauh dari keduanya.

## Perbandingan Pola Mirip
- **これ / それ / あれ** vs **この / その / あの**:
  - `これ・それ・あれ` adalah kata ganti utuh yang **tidak boleh** langsung diikuti kata benda (*Benar*: これは本です。 *Salah*: ~~これ本です~~).
  - `この・その・あの` **wajib** diikuti kata benda di belakangnya (*Benar*: この本は私のです。 *Salah*: ~~このは本です~~).
- **〜ね** vs **〜よ**:
  - Gunakan `ね` saat berbagi perasaan/konfirmasi (*"Enak ya!"*), dan gunakan `よ` saat memberi tahu atau meyakinkan (*"Ini enak lho, coba deh!"*).', 'Kesalahan paling sering pemula adalah membaca partikel topik は sebagai ''ha'' padahal harus dibaca ''wa'', serta mencampurkan これ dengan kata benda langsung (seharusnya この + benda). Ingat juga bahwa dalam bahasa Jepang sopan, kalimat tanya dengan か sudah jelas bersifat pertanyaan sehingga tidak perlu mengubah urutan kata seperti dalam bahasa Inggris.', '[{"speaker":"A (Budi)","jp":"すみません、ここは図書館ですか。","reading":"すみません、ここはとしょかんですか。","id":"Permisi, apakah di sini perpustakaan?"},{"speaker":"B (Sato)","jp":"いいえ、ここは図書館ではありません。あそこですよ。","reading":"いいえ、ここはとしょかんではありません。あそこですよ。","id":"Bukan, di sini bukan perpustakaan. Di sana itu, lho."},{"speaker":"A (Budi)","jp":"そうですか。あの大きい建物ですね。ありがとうございます！","reading":"そうですか。あのおおきいたてものですね。ありがとうございます！","id":"Oh begitu. Gedung besar yang di sana itu, ya. Terima kasih banyak!"},{"speaker":"B (Sato)","jp":"はい、そうです。昨日までは休みでしたが、今日は開いていますよ。","reading":"はい、そうです。きのうまではやすみでしたが、きょうはあいていますよ。","id":"Ya, betul. Sampai kemarin memang tutup, tapi hari ini buka, lho."}]'::jsonb, 'belajar tata bahasa jepang JLPT N5 desu dewa arimasen kore sore are bahasa indonesia'),
('c831fa5a-c86b-578f-b7d4-28fd65ed919e', '071807cd-1582-5521-a064-4cf86d02f332', 'Menguasai kata tunjuk arah sopan (kochira/sochira/achira) serta partikel-partikel inti bahasa Jepang (は, が, の, も, を, に, へ, で) untuk menyusun kalimat aktivitas yang lengkap.', '## Fungsi Inti Pelajaran
Partikel adalah "lem" yang menentukan peran setiap kata dalam kalimat bahasa Jepang. Pada pelajaran ini, Anda akan mempelajari bentuk sopan penunjuk arah/orang (**こちら・そちら・あちら**) serta delapan fungsi partikel utama yang hampir selalu muncul di setiap percakapan maupun soal JLPT N5.

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti / Fungsi |
| --- | --- | --- |
| **こちら / そちら / あちら** | `こちら・そちら・あちら + は + N + です` | sebelah sini / situ / sana (sopan; juga untuk memperkenalkan orang) |
| **は** | `N + は` | penanda topik utama kalimat (dibaca *wa*) |
| **が** | `N + が` | penanda subjek, fokus informasi baru, atau objek kata sifat |
| **の** | `N1 + の + N2` | milik / dari / keterangan penghubung dua kata benda |
| **も** | `N + も` | juga / pun (menggantikan `は / が / を`) |
| **を** | `N + を + V-transitif` | penanda objek langsung kata kerja (dibaca *o*) |
| **に（時間）** | `Waktu spesifik + に` | pada (jam, hari, tanggal, bulan, tahun) |
| **に（目的地）** | `Tempat + に + 行く・来る・帰る` | ke / menuju (titik tujuan perpindahan) |
| **へ** | `Tempat + へ + 行く・来る・帰る` | ke arah (menekankan arah perjalanan; dibaca *e*) |
| **で（場所）** | `Tempat + で + V` | di (lokasi terjadinya suatu aktivitas) |

## Penjelasan Penggunaan
- **こちら・そちら・あちら**: Selain berarti "sebelah sini/situ/sana", bentuk ini adalah cara sopan menggantikan `ここ・そこ・あそこ` dan digunakan saat memperkenalkan seseorang. *Contoh*: こちらは佐藤さんです。(Perkenalkan, ini Pak Sato.)
- **Partikel の & も**:
  - `N1 の N2`: N1 menerangkan N2 (urutan terbalik dari bahasa Indonesia). *Contoh*: 日本語の辞書 (kamus bahasa Jepang).
  - `も`: Langsung menggantikan `は`, `が`, atau `を` (jangan ditulis `はも` atau `をも`). *Contoh*: 私もコーヒーを飲みます。(Saya juga minum kopi.)
- **Partikel を**: Menandai benda yang dikenai tindakan langsung. *Contoh*: 毎朝パンを食べます。(Setiap pagi saya makan roti.)
- **Partikel に（時間）**: Hanya dipakai pada waktu yang memiliki angka/nama spesifik (七時に, 月曜日に, 三月に). **Tidak dipakai** untuk kata waktu relatif seperti 今日 (hari ini), 明日 (besok), 毎日 (setiap hari), atau 来年 (tahun depan).

## Perbandingan Pola Mirip
- **は** vs **が**:
  - `は` menandai **topik** yang sudah diketahui bersama (fokus kalimat ada di bagian *belakang* `は`). *Contoh*: 明日は休みです。(Kalau besok, libur.)
  - `が` menyoroti **subjek / informasi baru** atau fenomena alam (fokus ada di *depan* `が`). *Contoh*: 雨が降っています。(Hujan sedang turun.)
- **に（目的地）** vs **へ**:
  - Keduanya dipakai bersama `行く・来る・帰る`. `に` lebih menekankan titik tujuan akhir (*sampai ke Jepang*), sedangkan `へ` menekankan arah pergerakan (*menuju ke arah sekolah*). Dalam percakapan N5, keduanya sering dapat saling menggantikan.
- **に** vs **で（場所）**:
  - `で` digunakan jika di tempat itu terjadi **aksi/aktivitas** (*Contoh*: 図書館で勉強します — belajar di perpustakaan).
  - `に` digunakan untuk **keberadaan** (`あります/います`) atau **tujuan** (`行きます`). Jangan pakai `に` untuk aktivitas aktif seperti makan atau belajar!', 'Kesalahan klasik pemula adalah memakai partikel に pada kata waktu relatif (salah: ~~明日に~~, benar: 明日) dan tertukar antara に dan で untuk tempat. Ingat rumus cepat: jika ada aksi/kegiatan yang dilakukan di tempat itu, gunakan で; jika hanya menunjukkan tujuan pergi atau letak keberadaan, gunakan に.', '[{"speaker":"A (Rina)","jp":"佐藤さん、明日はどこへ行きますか。","reading":"さとうさん、あしたはどこへいきますか。","id":"Pak Sato, besok mau pergi ke mana?"},{"speaker":"B (Sato)","jp":"午前十時に大学の図書館に行きます。図書館で日本語の本を読みます。","reading":"ごぜんじゅうじにだいがくのとしょかんにいきます。としょかんでにほんごのほんをよみます。","id":"Pukul sepuluh pagi saya pergi ke perpustakaan kampus. Saya akan membaca buku bahasa Jepang di perpustakaan."},{"speaker":"A (Rina)","jp":"いいですね！私も図書館へ行きます。あ、こちらは友達のケンさんです。","reading":"いいですね！わたしもとしょかんへいきます。あ、こちらはともだちのケンさんです。","id":"Bagus ya! Saya juga pergi ke perpustakaan. Oh, perkenalkan ini teman saya, Ken."},{"speaker":"B (Sato)","jp":"はじめまして、佐藤です。ケンさんも大学生ですか。","reading":"はじめまして、さとうです。ケンさんもだいがくせいですか。","id":"Perkenalkan, saya Sato. Apakah Ken juga mahasiswa?"}]'::jsonb, 'belajar partikel bahasa jepang N5 wa ga no mo wo ni e de bahasa indonesia'),
('9e9ceb8a-9721-5e7b-9543-0f46e00772e3', '5d143cf3-d702-563c-9d50-60cbf45587e9', 'Mempelajari partikel alat/cara (で), penghubung kata benda (と, や〜など, か), rentang waktu/tempat (から〜まで), penanda batasan dan perkiraan (だけ, ぐらい, ごろ), pronomina の, serta pola keberadaan benda mati (〜があります).', '## Fungsi Inti Pelajaran
Pelajaran ini memperkaya kalimat Anda dengan keterangan tambahan yang sangat praktis: alat atau transportasi yang dipakai, teman melakukan aktivitas, cara menyebutkan daftar atau pilihan, batas waktu dan perkiraan durasi/jam, hingga menyatakan keberadaan benda di suatu tempat.

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti / Fungsi |
| --- | --- | --- |
| **で（手段・道具）** | `Alat / Transportasi / Bahasa + で + V` | dengan / menggunakan (sarana atau cara) |
| **と（並列・相手）** | `N1 + と + N2` / `Orang + と + V` | dan (daftar lengkap) / bersama (partner kegiatan) |
| **や〜など** | `N1 + や + N2 + など` | ... dan ... dan lain-lain (contoh sebagian) |
| **〜か〜** | `N1 + か + N2` | A atau B (pilihan kata benda) |
| **から〜まで** | `N1 + から + N2 + まで` | dari ... sampai ... (waktu atau tempat) |
| **だけ** | `N / Bilangan + だけ` | hanya / cuma (membatasi jumlah/lingkup) |
| **ぐらい / くらい** | `Bilangan / Durasi + ぐらい` | kira-kira / sekitar (jumlah atau durasi) |
| **ごろ** | `Titik waktu + ごろ` | sekitar (jam, tanggal, bulan, tahun) |
| **〜の（代名詞）** | `い-Adj / な-Adjな / Nの + の` | yang ... (pengganti kata benda agar tidak diulang) |
| **〜があります** | `Tempat + に + Benda + が + あります` | ada (khusus benda mati, tumbuhan, atau acara) |

## Penjelasan Penggunaan
- **で（手段・道具）**: Dipakai untuk transportasi (`電車で` — dengan kereta), alat (`はしで` — dengan sumpit), dan bahasa (`日本語で` — dengan bahasa Jepang). *Catatan*: "berjalan kaki" tidak memakai `で`, melainkan `歩いて`.
- **から〜まで**: Bisa dipakai berpasangan maupun terpisah. *Contoh*: 仕事は九時から五時までです。(Kerja dari jam 9 sampai jam 5.)
- **だけ**: Diletakkan tepat setelah kata benda atau bilangan. *Contoh*: 水だけ飲みました。(Saya hanya minum air saja.)
- **〜の（代名詞）**: Menggantikan kata benda yang sudah disebut sebelumnya agar kalimat ringkas. *Contoh*: 大きいりんごより小さいのが好きです。(Dibanding apel besar, saya lebih suka yang kecil.)
- **〜があります**: Digunakan untuk benda mati, tanaman, bangunan, serta jadwal/acara (seperti pesta atau ujian). Lokasi ditandai `に`, benda ditandai `が`. *Contoh*: 部屋に大きいテレビがあります。(Di kamar ada televisi besar.)

## Perbandingan Pola Mirip
- **と** vs **や〜など**:
  - `A と B` menyiratkan daftar **lengkap** (hanya A dan B saja). *Contoh*: パンと卵を食べます (makan roti dan telur).
  - `A や B など` hanya menyebut **beberapa contoh** dari banyak benda lain. *Contoh*: 机の上に本やペンなどがあります (Di atas meja ada buku, pena, dll.).
- **ぐらい / くらい** vs **ごろ**:
  - `ぐらい` dipakai untuk **durasi / jumlah** (*Contoh*: 十分ぐらい — sekitar 10 menit; 三人ぐらい — sekitar 3 orang).
  - `ごろ` dipakai khusus untuk **titik waktu** (*Contoh*: 十一時ごろ — sekitar pukul 11; 五月ごろ — sekitar bulan Mei).
  - Jangan tertukar: *Benar*: 七時ごろ寝ます。 *Salah*: ~~七時ぐらい寝ます~~ (kurang alami untuk titik jam).', 'Banyak pemula tertukar antara ぐらい dan ごろ. Cara mudah mengingatnya: kalau bisa dihitung lama waktunya atau jumlah bendanya (durasi 10 menit, 2 jam, 5 buah) pakai ぐらい; kalau menunjuk jarum jam atau tanggal (jam 7, bulan Agustus) pakai ごろ. Selain itu, jangan pakai で untuk ''berjalan kaki''—cukup katakan 歩いて行きます.', '[{"speaker":"A (Budi)","jp":"山田さんは毎日どうやって会社へ行きますか。","reading":"やまださんはまいにちどうやってかいしゃへいきますか。","id":"Pak Yamada, setiap hari bagaimana Anda pergi ke kantor?"},{"speaker":"B (Yamada)","jp":"いつも電車で行きます。家から会社まで三十分ぐらいかかります。","reading":"いつもでんしゃでいきます。いえからかいしゃまでさんじゅっぷんぐらいかかります。","id":"Saya biasanya naik kereta. Dari rumah ke kantor butuh waktu sekitar 30 menit."},{"speaker":"A (Budi)","jp":"仕事は何時から何時までですか。","reading":"しごとはなんじからなんじまでですか。","id":"Kerjanya dari jam berapa sampai jam berapa?"},{"speaker":"B (Yamada)","jp":"九時から五時ごろまでです。会社の近くにカフェやレストランなどがありますよ。","reading":"くじからごじごろまでです。かいしゃのちかくにカフェやレストランなどがありますよ。","id":"Dari jam 9 sampai sekitar jam 5. Di dekat kantor ada kafe, restoran, dan lain-lain, lho."}]'::jsonb, 'belajar tata bahasa jepang N5 to ya nado kara made gurai goro arimasu bahasa indonesia'),
('69c4d2eb-4e45-5b18-b217-7b57d522671d', '4fc93920-94d4-569f-8d5a-83597c358669', 'Mempelajari pola keberadaan makhluk hidup (〜がいます), penyebutan lokasi topik, konjugasi lengkap kata sifat-い dan kata sifat-な, cara menyambung kata sifat, serta pengenalan bentuk sopan kata kerja (〜ます / 〜ません).', '## Fungsi Inti Pelajaran
Di pelajaran ini Anda akan melengkapi pola keberadaan dengan **います**, menguasai perubahan bentuk (konjugasi) dua golongan kata sifat bahasa Jepang (**い-Adjective** dan **な-Adjective**), cara menggabungkan dua kata sifat dalam satu kalimat, serta mulai menggunakan kata kerja bentuk sopan (**〜ます** dan **〜ません**).

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti / Fungsi |
| --- | --- | --- |
| **〜がいます** | `Tempat + に + Orang/Hewan + が + います` | ada (untuk manusia & hewan) |
| **〜は〜にあります / います** | `Subjek + は + Tempat + に + あります/います` | ... berada di ... (fokus pada lokasi) |
| **〜くないです** | `い-Adj (buang い) + くないです` | tidak ... (negatif sopan sifat-い) |
| **〜かったです** | `い-Adj (buang い) + かったです` | dulu ... (lampau positif sifat-い) |
| **〜くなかったです** | `い-Adj (buang い) + くなかったです` | dulu tidak ... (lampau negatif sifat-い) |
| **〜な + 名詞** | `な-Adj + な + N` | kata sifat-な yang menerangkan kata benda |
| **〜くて** | `い-Adj (buang い) + くて + Adj/Kalimat` | ... dan ... (sambungan sifat-い) |
| **〜で（形容詞・名詞）** | `な-Adj / N + で + Adj/Kalimat` | ... dan ... (sambungan sifat-な / nomina) |
| **〜ます** | `V-ます形` | melakukan ... (sopan kini / kebiasaan / masa depan) |
| **〜ません** | `V-ます (ます → ません)` | tidak melakukan ... (negatif sopan kini / masa depan) |

## Penjelasan Penggunaan
- **Konjugasi Kata Sifat-い**: Cukup buang huruf `い` terakhir, lalu ganti dengan akhiran sesuai waktu/negasi.
  - *Pengecualian penting*: Kata `いい` (bagus) berubah dari bentuk asalnya `よい` → `よくないです` / `よかったです` / `よくなかったです` (bukan ~~いくないです~~!).
- **Kata Sifat-な sebelum Kata Benda**: Wajib menyisipkan `な` di depan kata benda (*Contoh*: 静かな町 — kota yang tenang), sedangkan kata sifat-い langsung menempel (*Contoh*: 大きい町). Hati-hati dengan kata sifat-な yang berakhiran bunyi *-i* seperti **きれい** (cantik/bersih) dan **有名** (terkenal) — keduanya tetap golongan な (`きれいな部屋`, bukan ~~きれいくない~~).
- **Menyambung Dua Kata Sifat**:
  - Sifat-い → `〜くて`: このかばんは軽くて便利です。(Tas ini ringan dan praktis.)
  - Sifat-な / Nomina → `〜で`: 田中さんは親切で優しいです。(Pak Tanaka ramah dan baik hati.)
- **Kata Kerja Sopan (〜ます / 〜ません)**: Menyatakan kebiasaan sehari-hari atau rencana masa depan. *Contoh*: 毎日日本語を勉強します。(Setiap hari saya belajar bahasa Jepang.) / 私はお酒を飲みません。(Saya tidak minum alkohol.)

## Perbandingan Pola Mirip
- **Tempat に Benda/Orang が あります/います** vs **Benda/Orang は Tempat に あります/います**:
  - Pola pertama (`公園に犬がいます`) menjawab pertanyaan *"Di taman ada apa?"* (topiknya adalah tempat).
  - Pola kedua (`銀行は駅の前にあります`) menjawab pertanyaan *"Bank ada di mana?"* (topiknya adalah benda/orang yang dicari).
- **〜あります** vs **〜います**:
  - `あります` untuk benda mati/tumbuhan; `います` untuk manusia dan hewan yang dapat bergerak sendiri.', 'Dua jebakan paling terkenal di N5: pertama, kata sifat いい berubah menjadi よくないです / よかったです (jangan pernah menulis いくないです); kedua, kata きれい (bersih/cantik) dan 有名 (terkenal) termasuk kata sifat-な meski berakhir dengan huruf い, sehingga bentuk negatifnya adalah きれいではありません, bukan きれいくないです.', '[{"speaker":"A (Rina)","jp":"すみません、銀行はどこにありますか。","reading":"すみません、ぎんこうはどこにありますか。","id":"Permisi, bank berada di mana ya?"},{"speaker":"B (Tanaka)","jp":"銀行は駅の前にありますよ。近くに静かな公園もあります。","reading":"ぎんこうはえきのまえにありますよ。ちかくにしずかなこうえんもあります。","id":"Bank ada di depan stasiun, lho. Di dekatnya ada taman yang tenang juga."},{"speaker":"A (Rina)","jp":"そうですか。その公園に犬や猫がいますか。","reading":"そうですか。そのこうえんにいぬやねこがいますか。","id":"Oh begitu. Apakah di taman itu ada anjing atau kucing?"},{"speaker":"B (Tanaka)","jp":"はい、かわいい犬がたくさんいます。今日は暑くなくて気持ちいいですよ。","reading":"はい、かわいいいぬがたくさんいます。きょうはあつくなくてきもちいいですよ。","id":"Ya, ada banyak anjing lucu. Hari ini tidak panas dan udaranya nyaman, lho."}]'::jsonb, 'belajar kata sifat i dan na bahasa jepang N5 kunai katta kute arimasu imasu bahasa indonesia'),
('b8c96091-1cb7-5684-ac1a-c8a0b46ddf76', 'bb70e971-82e0-5394-8c7a-b3510862e711', 'Mempelajari bentuk lampau kata kerja (〜ました・〜ませんでした), kalimat ajakan dan tawaran (〜ませんか・〜ましょう・〜ましょうか), tujuan bepergian (〜に行く), serta penggunaan penting bentuk-て (urutan aksi, permintaan, larangan halus, dan sedang berlangsung).', '## Fungsi Inti Pelajaran
Pelajaran ini membawa Anda ke inti penguasaan kata kerja N5: menceritakan kegiatan masa lalu, mengajak atau menawarkan bantuan dengan sopan, menyatakan tujuan kepergian, serta memanfaatkan **Bentuk-て (て形)** untuk merangkai urutan tindakan, meminta tolong, melarang secara sopan, dan menyatakan aksi yang sedang berlangsung.

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti / Fungsi |
| --- | --- | --- |
| **〜ました** | `V-ます (ます → ました)` | sudah melakukan ... (lampau positif sopan) |
| **〜ませんでした** | `V-ます (ます → ませんでした)` | tidak melakukan ... (lampau negatif sopan) |
| **〜ませんか** | `V-ます (ます → ませんか)` | maukah ...? (ajakan halus) |
| **〜ましょう** | `V-ます (ます → ましょう)` | ayo / mari kita ... (ajakan langsung / setuju) |
| **〜ましょうか** | `V-ます (ます → ましょうか)` | bolehkah saya bantu ...? / bagaimana kalau ...? |
| **〜に行く / 〜に来る** | `V-ます(buang ます) / N + に + 行く・来る` | pergi / datang untuk melakukan ... |
| **〜て〜** | `V1-て形 + V2` | melakukan V1 lalu V2 (urutan kejadian) |
| **〜てください** | `V-て形 + ください` | tolong lakukan ... (permintaan sopan) |
| **〜ないでください** | `V-ない形 + でください` | tolong jangan melakukan ... (larangan halus) |
| **〜ています（進行）** | `V-て形 + います` | sedang melakukan ... (aksi berlangsung saat ini) |

## Penjelasan Penggunaan
- **Lampau Kata Kerja**: Ubah akhiran `ます` menjadi `ました` (positif) atau `ませんでした` (negatif). *Contoh*: 昨日新しい靴を買いました。(Kemarin saya membeli sepatu baru.) / 今朝は朝ごはんを食べませんでした。(Tadi pagi saya tidak sarapan.)
- **〜に行く / 〜に来る**: Menggabungkan akar `V-ます` (tanpa `ます`) atau kata benda kegiatan + `に` + kata kerja perpindahan. *Contoh*: デパートへ靴を買いに行きます。(Saya pergi ke toserba untuk membeli sepatu.)
- **Rangkaian Bentuk-て**:
  - `V1-て、V2`: Aksi terjadi berurutan dari kiri ke kanan; kala (tense) seluruh kalimat ditentukan oleh kata kerja terakhir. *Contoh*: 朝起きて、顔を洗います。(Pagi bangun lalu cuci muka.)
  - `〜てください` & `〜ないでください`: Pasangan sopan untuk meminta dan mencegah sesuatu. *Contoh*: ここに名前を書いてください。(Tolong tulis nama di sini.) / ここでタバコを吸わないでください。(Tolong jangan merokok di sini.)
  - `〜ています（進行）`: Menunjukkan aktivitas yang sedang berjalan sekarang. *Contoh*: 今、母は料理を作っています。(Sekarang ibu sedang memasak.)

## Perbandingan Pola Mirip
- **〜ませんか** vs **〜ましょう** vs **〜ましょうか**:
  - `〜ませんか`: Ajakan paling **halus** karena memberi ruang bagi lawan bicara untuk menolak (*"Maukah makan siang bersama?"*).
  - `〜ましょう`: Ajakan lebih **langsung/antusias** atau jawaban setuju atas ajakan `〜ませんか` (*"Ayo!"*).
  - `〜ましょうか`: Menawarkan **bantuan** kepada lawan bicara (*Contoh*: 荷物を持ちましょうか — *Bolehkah saya bawakan barangnya?*) atau mengusulkan ide secara lembut.', 'Perhatikan perbedaan besar antara 〜てください (pakai bentuk-て) dan 〜ないでください (pakai bentuk-ない + でください). Banyak pemula keliru membuat bentuk negatif permintaan menjadi ~~食べなくてくだい~~ — bentuk yang benar adalah 食べないでください. Biasakan juga melatih perubahan bentuk-て dan bentuk-ない untuk kata kerja golongan 1, 2, dan 3.', '[{"speaker":"A (Budi)","jp":"佐藤さん、今、何をしていますか。","reading":"さとうさん、いま、なにをしていますか。","id":"Pak Sato, sekarang sedang melakukan apa?"},{"speaker":"B (Sato)","jp":"レポートを書いています。今朝は忙しくて、朝ごはんを食べませんでした。","reading":"レポートをかいています。けさはいそがしくて、あさごはんをたべませんでした。","id":"Saya sedang menulis laporan. Tadi pagi sibuk, jadi saya tidak sempat sarapan."},{"speaker":"A (Budi)","jp":"大変ですね。一緒にレストランへ昼ごはんを食べに行きませんか。","reading":"たいへんですね。いっしょにレストランへひるごはんをたべにいきませんか。","id":"Kasihan ya. Maukah pergi makan siang bersama ke restoran?"},{"speaker":"B (Sato)","jp":"はい、行きましょう！少し待ってくださいね。","reading":"はい、いきましょう！すこしまってくださいね。","id":"Ya, ayo pergi! Tolong tunggu sebentar ya."}]'::jsonb, 'belajar kata kerja bentuk te bahasa jepang N5 masenka mashou te kudasai te imasu bahasa indonesia'),
('5c3ff10a-7cc0-570f-9424-88b5c429ca8f', '3f1b9239-70c2-5acd-b0cd-6e5524b07036', 'Menguasai fungsi lanjutan bentuk-て (keadaan/kebiasaan, izin, larangan, urutan ketat), kewajiban dan ketiadaan kewajiban, serta pola menyatakan keinginan (〜たい・〜がほしい), rencana (〜つもり), dan kemampuan (〜ことができます).', '## Fungsi Inti Pelajaran
Pelajaran ini mencakup pola-pola yang paling sering diuji pada JLPT N5: aturan sosial (boleh, dilarang, harus, tidak perlu), menjelaskan status/kebiasaan dengan **〜ています**, serta mengungkapkan isi hati seperti keinginan, rencana masa depan, dan kemampuan.

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti / Fungsi |
| --- | --- | --- |
| **〜ています（状態・習慣）** | `V-て形 + います` | dalam keadaan ... (hasil) / rutin melakukan |
| **〜てもいいです** | `V-て形 + もいいです` | boleh melakukan ... (izin) |
| **〜てはいけません** | `V-て形 + はいけません` | tidak boleh melakukan ... (larangan) |
| **〜なければなりません** | `V-ない形(buang い) + ければなりません` | harus melakukan ... (kewajiban) |
| **〜なくてもいいです** | `V-ない形(buang い) + くてもいいです` | tidak perlu / tidak harus melakukan ... |
| **〜てから** | `V1-て形 + から + V2` | setelah selesai V1, baru melakukan V2 |
| **〜たいです** | `V-ます(buang ます) + たいです` | ingin melakukan suatu tindakan |
| **〜がほしいです** | `N + が + ほしいです` | ingin memiliki suatu benda |
| **〜つもりです** | `V-辞書形 / V-ない形 + つもりです` | berencana / berniat melakukan (atau tidak) |
| **〜ことができます** | `V-辞書形 + ことができます` | bisa / mampu melakukan sesuatu |

## Penjelasan Penggunaan
- **〜ています（状態・習慣）**: Selain "sedang", pola ini menyatakan kondisi hasil perubahan yang masih berlaku (tinggal `住んでいます`, menikah `結婚しています`, tahu `知っています`) serta pekerjaan/kebiasaan rutin (*Contoh*: 私は東京に住んでいます — Saya tinggal di Tokyo).
- **〜てから**: Menekankan bahwa V1 harus benar-benar tuntas sebelum V2 dimulai. *Contoh*: 手を洗ってからご飯を食べます。(Setelah mencuci tangan, baru makan.)
- **〜つもりです**: Menyatakan niat/rencana pembicara sendiri. Bisa memakai bentuk negatif (`行かないつもりです` — berencana tidak pergi). *Contoh*: 夏休みに国へ帰るつもりです。(Saya berencana pulang ke negara asal saat libur musim panas.)
- **〜ことができます**: Mengubah kata kerja bentuk kamus menjadi kemampuan atau kemungkinan. *Contoh*: 私は少し日本語を話すことができます。(Saya bisa sedikit berbicara bahasa Jepang.)

## Perbandingan Pola Mirip
- **4 Pola Aturan (Izin, Larangan, Wajib, Tidak Wajib)**:
  - Boleh: `〜てもいいです` (*写真を撮ってもいいですか*)
  - Dilarang: `〜てはいけません` (*走ってはいけません*)
  - Harus: `〜なければなりません` (*レポートを出さなければなりません*)
  - Tidak perlu: `〜なくてもいいです` (*早く起きなくてもいいです*)
  - *Catatan penting*: Jawaban negatif dari pertanyaan `〜なければなりませんか` (Apakah saya harus...?) adalah `いいえ、〜なくてもいいです` (Tidak perlu...), **bukan** `〜てはいけません` (Dilarang...).
- **〜たいです** vs **〜がほしいです**:
  - `〜たいです` digunakan untuk **ingin melakukan kata kerja** (`温泉に入りたいです` — ingin masuk onsen) dan berkonjugasi seperti kata sifat-い (`食べたくないです`).
  - `〜がほしいです` digunakan untuk **ingin memiliki kata benda** (`パソコンがほしいです` — ingin punya komputer). Keduanya dipakai untuk keinginan diri sendiri (atau bertanya kepada lawan bicara).', 'Hati-hati saat menjawab pertanyaan ''〜てもいいですか'' (Bolehkah...?) atau ''〜なければなりませんか'' (Haruskah...?). Jika ingin menolak izin secara sopan kepada orang lain, hindari memakai 〜てはいけません secara langsung karena terdengar sangat keras/memerintah—lebih sopan menggunakan ''すみません、ちょっと…''. Selain itu, ingat bahwa ''tahu'' dalam bahasa Jepang adalah 知っています, sedangkan ''tidak tahu'' adalah 知りません (bukan 知っていません).', '[{"speaker":"A (Rina)","jp":"すみません、ここで写真を撮ってもいいですか。","reading":"すみません、ここでしゃしんをとってもいいですか。","id":"Permisi, bolehkah saya mengambil foto di sini?"},{"speaker":"B (Petugas)","jp":"いいえ、この部屋では写真を撮ってはいけません。ロビーでは撮ることができますよ。","reading":"いいえ、このへやではしゃしんをとってはいけません。ロビーではとることができますよ。","id":"Tidak, di ruangan ini tidak boleh mengambil foto. Di lobi Anda bisa mengambil foto, lho."},{"speaker":"A (Rina)","jp":"分かりました。あ、荷物はロッカーに入れなければなりませんか。","reading":"わかりました。あ、にもつはロッカーにいれなければなりませんか。","id":"Saya mengerti. Oh, apakah barang bawaan harus dimasukkan ke loker?"},{"speaker":"B (Petugas)","jp":"小さいかばんなら入れなくてもいいです。ゆっくり見てくださいね。","reading":"ちいさいかばんならいれなくてもいいです。ゆっくりみてくださいね。","id":"Kalau tas kecil tidak perlu dimasukkan. Silakan melihat-lihat dengan santai ya."}]'::jsonb, 'belajar tata bahasa jepang N5 te mo ii te wa ikemasen nakereba narimasen tai hoshii bahasa indonesia'),
('b0345233-ab9e-5ab3-873a-257d539ba744', '4db7c0a6-75f8-52b6-9b92-801c7b43628c', 'Mempelajari pola pengalaman (〜たことがあります), nominalisasi hobi dan keahlian (〜のが好き/上手/下手), keterangan waktu (〜前に, 〜後で, 〜とき, 〜ながら), daftar aktivitas tidak berurutan (〜たり〜たりする), serta frekuensi (〜に〜回).', '## Fungsi Inti Pelajaran
Pelajaran ini membuat cerita Anda jauh lebih hidup dan alami. Anda akan belajar menceritakan pengalaman hidup, membicarakan hobi serta keahlian, menjelaskan hubungan waktu antar kejadian (sebelum, sesudah, saat, sambil), menyebutkan contoh aktivitas akhir pekan, dan menyatakan seberapa sering Anda melakukan sesuatu.

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti / Fungsi |
| --- | --- | --- |
| **〜たことがあります** | `V-た形 + ことがあります` | pernah melakukan sesuatu (pengalaman) |
| **〜のが好きです** | `V-辞書形 + のが好きです` | suka melakukan sesuatu |
| **〜のが上手です** | `V-辞書形 + のが上手です` | pandai / mahir melakukan sesuatu |
| **〜のが下手です** | `V-辞書形 + のが下手です` | kurang pandai / tidak mahir melakukan sesuatu |
| **〜前に** | `V-辞書形 / Nの / Durasi + 前に` | sebelum melakukan ... / ... yang lalu |
| **〜後で** | `V-た形 / Nの + 後で` | setelah melakukan ... |
| **〜とき** | `V-普通形 / い-Adj / な-Adjな / Nの + とき` | ketika / pada saat ... |
| **〜ながら** | `V1-ます(buang ます) + ながら + V2` | sambil melakukan V1 (V2 adalah aksi utama) |
| **〜たり〜たりする** | `V1-た形+り + V2-た形+り + する` | melakukan ini, itu, dan sebagainya |
| **〜に〜回** | `Periode waktu + に + Jumlah回` | berapa kali dalam jangka waktu tertentu |

## Penjelasan Penggunaan
- **〜たことがあります**: Menyatakan pengalaman yang pernah terjadi setidaknya sekali sepanjang hidup (tidak dipakai untuk kejadian rutin kemarin). *Contoh*: 富士山に登ったことがあります。(Saya pernah mendaki Gunung Fuji.)
- **Nominalisasi dengan の (`〜のが好き / 上手 / 下手`)**: Menambahkan `の` setelah kata kerja bentuk kamus mengubahnya menjadi kata benda ("melakukan ..."). *Contoh*: 音楽を聞くのが好きです。(Saya suka mendengarkan musik.) / 私は歌を歌うのが下手です。(Saya kurang pandai bernyanyi.)
- **〜ながら**: Dua kegiatan dilakukan bersamaan oleh subjek yang sama; kegiatan **utama** diletakkan di belakang (`V2`). *Contoh*: 音楽を聞きながら勉強します。(Belajar sambil mendengarkan musik.)
- **〜たり〜たりする**: Menyebutkan beberapa contoh kegiatan tanpa urutan tetap. Ingat untuk **selalu** menutupnya dengan `します / しました`. *Contoh*: 週末は掃除をしたり、買い物をしたりします。(Saat akhir pekan saya bersih-bersih, berbelanja, dll.)
- **〜に〜回**: Menyatakan frekuensi rutin. *Contoh*: 一週間に二回ジムへ行きます。(Saya pergi ke gym dua kali seminggu.)

## Perbandingan Pola Mirip
- **〜前に** vs **〜後で**:
  - `〜前に` **selalu** memakai **V-辞書形 (bentuk kamus)** meskipun kalimat utamanya berbentuk lampau! (*Benar*: 寝る前に本を読みました。 *Salah*: ~~寝た前に~~).
  - `〜後で` **selalu** memakai **V-た形 (bentuk lampau)** meskipun kalimat utamanya berbentuk masa depan! (*Benar*: 食べた後で歯を磨きます。 *Salah*: ~~食べる後で~~).
- **〜後で** vs **〜てから**:
  - Keduanya berarti "setelah". `〜てから` lebih menekankan urutan ketat "selesai A baru langsung B" dan hanya menyambung kata kerja, sedangkan `〜後で` bisa dipakai untuk kata benda (`仕事の後で`) dan terasa lebih netral sebagai keterangan waktu.', 'Aturan emas yang wajib dihafal untuk ujian JLPT N5: sebelum 前に SELALU bentuk kamus (寝る前に), sedangkan sebelum 後で SELALU bentuk た (食べた後で)—jangan pernah terpengaruh oleh waktu lampau atau masa depan di akhir kalimat! Juga jangan memuji diri sendiri dengan 上手です karena dalam budaya Jepang terkesan sombong; gunakan 上手です untuk memuji orang lain.', '[{"speaker":"A (Budi)","jp":"山田さんは休みのとき、いつも何をしますか。","reading":"やまださんはやすみのとき、いつもなにをしますか。","id":"Pak Yamada, saat hari libur biasanya melakukan apa?"},{"speaker":"B (Yamada)","jp":"音楽を聞きながら料理をしたり、絵を描いたりします。一週間に一回ぐらいジムにも行きますよ。","reading":"おんがくをききながらりょうりをしたり、えをかいたりします。いっしゅうかんにいっかいぐらいジムにもいきますよ。","id":"Saya memasak sambil mendengarkan musik, menggambar, dan sebagainya. Sekitar seminggu sekali saya juga pergi ke gym, lho."},{"speaker":"A (Budi)","jp":"すごいですね！山田さんは料理を作るのが上手ですね。","reading":"すごいですね！やまださんはりょうりをつくるのがじょうずですね。","id":"Hebat ya! Pak Yamada pandai memasak ya."},{"speaker":"B (Yamada)","jp":"いえいえ、まだ下手です。ブディさんは日本料理を作ったことがありますか。","reading":"いえいえ、まだへたです。ブディさんはにほんりょうりをつくったことがありますか。","id":"Ah tidak, saya masih kurang mahir. Apakah Budi pernah membuat masakan Jepang?"}]'::jsonb, 'belajar tata bahasa jepang N5 ta koto ga aru mae ni ato de nagara tari tari suru bahasa indonesia'),
('044791d8-4f81-5b6d-96f7-96d92821deaa', '92f6b400-d6ab-525f-8bee-d7a6622da28e', 'Mempelajari keterangan status selesai/belum (もう・まだ), penguat kalimat negatif (あまり〜ない・ぜんぜん〜ない), pola perbandingan komparatif dan superlatif (より・のほうが・どちら・いちばん), serta perubahan keadaan dengan 〜になる.', '## Fungsi Inti Pelajaran
Pelajaran ini mengajarkan cara menyatakan progres suatu kegiatan (sudah, belum, masih), memperhalus atau menegaskan kalimat negatif, membandingkan dua hal atau memilih yang paling unggul dalam suatu kelompok, serta menyatakan perubahan kondisi menjadi sesuatu.

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti / Fungsi |
| --- | --- | --- |
| **もう〜ました** | `もう + V-ました` | sudah selesai melakukan sesuatu |
| **まだ〜ていません** | `まだ + V-て形 + いません` | belum melakukan / belum selesai |
| **まだ〜です** | `まだ + N / Adj + です` | masih ... (keadaan berlanjut) |
| **あまり〜ない** | `あまり + Bentuk negatif` | tidak terlalu ... (negatif lunak) |
| **ぜんぜん〜ない** | `ぜんぜん + Bentuk negatif` | sama sekali tidak ... (negatif total) |
| **〜より〜のほうが** | `N1 + より + N2 + のほうが + Adj` | N2 lebih ... daripada N1 |
| **〜と〜とどちらが** | `N1 + と + N2 + と + どちらが + Adj + ですか` | antara N1 dan N2, mana yang lebih ...? |
| **〜のほうが〜** | `N + のほうが + Adj` | N lebih ... (jawaban perbandingan) |
| **〜の中で〜がいちばん** | `Kategori + の中で + N + がいちばん + Adj` | di antara ..., N yang paling ... |
| **〜になる** | `N / な-Adj + に + なる` | menjadi ... (perubahan nomina / sifat-な) |

## Penjelasan Penggunaan
- **もう vs まだ**:
  - Pertanyaan: `もう昼ごはんを食べましたか。` (Apakah sudah makan siang?)
  - Jika sudah: `はい、もう食べました。` (Ya, sudah makan.)
  - Jika belum: `いいえ、まだ食べていません。` (Belum, saya belum makan.) — *Jangan dijawab* ~~まだ食べませんでした~~!
  - `まだ + N/Adj + です`: Menyatakan keadaan yang masih berlangsung (*Contoh*: 外はまだ暗いです — Di luar masih gelap).
- **Perbandingan (Komparatif & Superlatif)**:
  - Membandingkan 2 benda: `バスより電車のほうが速いです。` (Kereta lebih cepat daripada bus.)
  - Bertanya pilihan 2 benda: `夏と冬とどちらが好きですか。` → Jawab: `冬のほうが好きです。` (Jika keduanya sama: `どちらも好きです。`)
  - Paling unggul (3 benda atau lebih): `果物の中でいちごがいちばん好きです。` (Di antara buah-buahan, saya paling suka stroberi.)
- **〜になる**: Menyatakan perubahan kondisi secara alami untuk kata benda atau kata sifat-な. *Contoh*: 部屋がきれいになりました。(Kamarnya menjadi bersih.) / 来年二十歳になります。(Tahun depan menjadi 20 tahun.)

## Perbandingan Pola Mirip
- **あまり〜ない** vs **ぜんぜん〜ない**:
  - Keduanya **wajib** berpasangan dengan bentuk negatif (`〜ません / 〜くないです / 〜ではありません`).
  - `あまり〜ない` melunakkan penyangkalan (*tidak terlalu / jarang*): 私はあまりテレビを見ません。
  - `ぜんぜん〜ない` menegaskan penyangkalan total (*sama sekali tidak*): 昨日はぜんぜん寝ませんでした。
- **〜より〜のほうが**: Pastikan tidak terbalik! Kata di depan `より` adalah yang **kalah / pembanding** ("daripada ..."), sedangkan kata di depan `のほうが` adalah yang **lebih unggul**.', 'Ada dua jebakan besar di pelajaran ini: pertama, saat menjawab pertanyaan ''もう〜ましたか'' secara negatif, selalu gunakan ''いいえ、まだ〜ていません'' (bukan まだ〜ませんでした). Kedua, kata あまり dan ぜんぜん dalam bahasa Jepang baku N5 selalu menuntut akhiran kalimat negatif—jangan lupa mengubah kata kerja atau kata sifat di akhir kalimat menjadi bentuk negatif!', '[{"speaker":"A (Sato)","jp":"リナさん、もう宿題が終わりましたか。","reading":"リナさん、もうしゅくだいがおわりましたか。","id":"Rina, apakah PR-nya sudah selesai?"},{"speaker":"B (Rina)","jp":"いいえ、まだ終わっていません。漢字が難しくて、ぜんぜん進みません。","reading":"いいえ、まだおわっていません。かんじがむずかしくて、ぜんぜんすすみません。","id":"Belum, saya belum menyelesaikannya. Kanjinya sulit, jadi sama sekali tidak maju."},{"speaker":"A (Sato)","jp":"そうですか。漢字と文法とどちらが難しいですか。","reading":"そうですか。かんじとぶんぽうとどちらがむずかしいですか。","id":"Begitu ya. Antara kanji dan tata bahasa, mana yang lebih sulit?"},{"speaker":"B (Rina)","jp":"文法より漢字のほうが難しいです。でも、前より少し上手になりましたよ。","reading":"ぶんぽうよりかんじのほうがむずかしいです。でも、まえよりすこしじょうずになりましたよ。","id":"Kanji lebih sulit daripada tata bahasa. Tapi dibanding dulu, saya sudah menjadi sedikit lebih mahir, lho."}]'::jsonb, 'belajar tata bahasa jepang N5 mou mada amari zenzen yori no hou ga ichiban ni naru bahasa indonesia'),
('4bdbf8d1-9152-5096-be48-8084b69b1952', '112eb820-85a6-5490-a040-4fc1c4fb739b', 'Mempelajari perubahan kata sifat-い (〜くなる), pola memilih/memutuskan (〜にする), kata hubung sebab-akibat dan pertentangan (〜から, 〜ので, だから, 〜が, 〜けど), dugaan sopan (〜でしょう), serta mengutip pendapat dan ucapan (〜と思います, 〜と言います).', '## Fungsi Inti Pelajaran
Pelajaran ini memperkaya kemampuan Anda membangun kalimat majemuk dan menyampaikan pendapat. Anda akan mempelajari cara menyatakan perubahan sifat-い, menentukan pilihan, menjelaskan alasan dengan tingkat kesopanan berbeda, menghubungkan dua ide yang berlawanan, membuat perkiraan, serta mengutip pikiran dan ucapan orang lain.

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti / Fungsi |
| --- | --- | --- |
| **〜くなる** | `い-Adj(buang い) + く + なる` | menjadi ... (perubahan sifat-い) |
| **〜にする** | `N + に + する` | memilih / memutuskan untuk ... |
| **〜から（理由）** | `Alasan (Kalimat) + から + Akibat` | karena ... (alasan langsung/subjektif) |
| **〜ので** | `V-普通形 / い-Adj / な-Adjな / Nな + ので` | karena ... (alasan sopan/objektif) |
| **だから** | `Kalimat 1。だから + Kalimat 2` | oleh karena itu / jadi |
| **〜が（逆接）** | `Kalimat 1 + が + Kalimat 2` | tetapi ... (formal / pembuka sopan) |
| **〜けど** | `Kalimat 1 + けど + Kalimat 2` | tapi ... (bahasa percakapan) |
| **〜でしょう** | `V-普通形 / い-Adj / な-Adj / N + でしょう` | mungkin ... / bukan? (dugaan sopan) |
| **〜と思います** | `Kalimat bentuk biasa (普通形) + と思います` | menurut saya / saya rasa ... |
| **〜と言います** | `Kutipan / 普通形 + と言います` | berkata bahwa ... / disebut ... |

## Penjelasan Penggunaan
- **〜くなる vs 〜にする**:
  - `〜くなる`: Perubahan alami pada kata sifat-い (`暖かくなりました` — menjadi hangat; pengecualian: `いい` → `よくなる`).
  - `〜にする`: Keputusan sadar, sangat sering dipakai saat memesan makanan/minuman (`私はラーメンにします` — Saya pesan ramen saja).
- **〜でしょう**: Menyatakan perkiraan pembicara dengan intonasi turun (*Contoh*: 明日は晴れるでしょう — Besok mungkin cerah), atau meminta persetujuan/konfirmasi dengan intonasi naik (*"... kan?"*). Perhatikan bahwa kata benda dan sifat-な langsung menempel tanpa `だ`.
- **〜と思います & 〜と言います**:
  - Keduanya menggunakan partikel kutipan `と` dan **bentuk biasa (普通形)** di depannya.
  - *Contoh*: この映画は面白いと思います。(Menurut saya film ini menarik.) / 田中さんは明日来ると言いました。(Pak Tanaka berkata bahwa besok dia akan datang.)
  - Untuk kata benda dan sifat-な sebelum `と思います/と言います`, tambahkan `だ` (*Contoh*: 便利だと思います — Menurut saya praktis).

## Perbandingan Pola Mirip
- **〜から** vs **〜ので** vs **だから**:
  - `〜から` lebih fleksibel dan cocok saat diikuti ajakan (`〜ましょう`), permintaan (`〜てください`), atau pendapat pribadi (`時間がないから、タクシーで行きましょう`).
  - `〜ので` terasa lebih **lembut, sopan, dan objektif** (cocok saat izin pulang/absen: `頭が痛いので、今日は帰ります`). Wajib menambahkan `な` setelah nomina/sifat-な (`雨なので`, `静かなので`).
  - `だから` diletakkan di **awal kalimat kedua** sebagai penyambung kesimpulan.
- **〜が（逆接）** vs **〜けど**:
  - Fungsinya sama (menyatakan pertentangan "tetapi" atau kalimat pembuka), tetapi `〜が` lebih sopan/formal (dipakai dalam tulisan dan situasi resmi), sedangkan `〜けど` lebih santai dan dominan dalam percakapan sehari-hari.', 'Perhatikan sambungan sebelum ので dan と思います: untuk kata benda dan kata sifat-な, di depan ので wajib pakai な (seperti 暇なので, 雨なので), sedangkan di depan と思います wajib pakai だ (seperti 暇だと思います, 雨だと思います). Jangan sampai tertukar dan jangan menggunakan bentuk sopan です/ます di depan と思います pada kalimat standar N5.', '[{"speaker":"A (Budi)","jp":"だんだん寒くなりましたね。明日は雨が降るでしょうか。","reading":"だんだんさむくなりましたね。あしたはあめがふるでしょうか。","id":"Lambat laun udaranya menjadi dingin ya. Kira-kira besok akan turun hujan tidak ya?"},{"speaker":"B (Sato)","jp":"天気予報では晴れると言いましたよ。だから大丈夫だと思います。","reading":"てんきよほうでははれるといいましたよ。だからだいじょうぶだとおもいます。","id":"Prakiraan cuaca bilang akan cerah, lho. Jadi menurut saya tidak apa-apa."},{"speaker":"A (Budi)","jp":"よかった！少し疲れたので、あのカフェで休みませんか。","reading":"よかった！すこしつかれたので、あのカフェでやすみませんか。","id":"Syukurlah! Karena agak lelah, maukah kita istirahat di kafe itu?"},{"speaker":"B (Sato)","jp":"いいですね。この店はちょっと高いけど、コーヒーがおいしいですよ。私はホットコーヒーにします。","reading":"いいですね。このみせはちょっとたかいけど、コーヒーがおいしいですよ。わたしはホットコーヒーにします。","id":"Bagus ide itu. Kafe ini agak mahal tapi kopinya enak, lho. Saya pesan kopi panas saja."}]'::jsonb, 'belajar tata bahasa jepang N5 ku naru ni suru kara node to omoimasu to iimasu bahasa indonesia'),
('52266fbb-b8ca-5cbc-aa6e-02c3a2173651', 'ed6c58ec-bbb9-517c-a896-00332b5e70db', 'Mempelajari cara menanyakan pendapat atau menawarkan sesuatu dengan sopan (〜はどうですか) serta pola memberi dan menerima barang (〜あげる / 〜もらう) beserta arah partikelnya.', '## Fungsi Inti Pelajaran
Pelajaran penutup N5 ini membahas dua ekspresi sosial yang sangat sering dipakai dalam interaksi sehari-hari di Jepang: menawarkan sesuatu atau meminta pendapat lawan bicara secara sopan (**〜はどうですか**), serta menyatakan kegiatan memberi dan menerima barang dengan sudut pandang yang tepat (**〜あげる / 〜もらう**).

## Ringkasan Pola & Rumus Sambungan
| Pola | Rumus Sambungan | Arti / Fungsi |
| --- | --- | --- |
| **〜はどうですか** | `N + はどうですか` | bagaimana dengan ...? (tanya pendapat / tawaran) |
| **〜あげる** | `Pemberi は + Penerima に + Benda を + あげます` | memberi benda kepada orang lain |
| **〜もらう** | `Penerima は + Pemberi に(から) + Benda を + もらいます` | menerima benda dari orang lain |

## Penjelasan Penggunaan
- **〜はどうですか**: Memiliki dua fungsi utama tergantung konteksnya:
  - **Menawarkan / menyarankan**: `お茶はどうですか。` (Bagaimana kalau minum teh? / Mau teh?)
  - **Menanyakan kesan / pendapat**: `日本の生活はどうですか。` (Bagaimana kehidupan di Jepang?)
  - *Bentuk lebih sopan*: `〜はいかがですか` (sering dipakai pelayan toko atau kepada atasan).
- **〜あげる (Memberi)**: Dipakai ketika **saya (atau pihak pembicara) memberi kepada orang lain**, atau orang lain memberi kepada orang lain lagi.
  - *Contoh*: 私は母に花をあげました。(Saya memberi bunga kepada ibu.)
  - *Penting*: `あげる` **tidak boleh** dipakai ketika orang lain memberi kepada *saya* (untuk itu digunakan `くれる`, yang biasanya dipelajari lebih lanjut di akhir N5/N4).
- **〜もらう (Menerima)**: Dipakai ketika **subjek menerima sesuatu dari orang lain**. Pemberinya ditandai dengan partikel `に` atau `から` (khusus lembaga/organisasi seperti perusahaan atau bank, lebih alami memakai `から`).
  - *Contoh*: 私は友達にプレゼントをもらいました。(Saya menerima hadiah dari teman.)

## Perbandingan Pola Mirip
- **〜あげる** vs **〜もらう**:
  - Keduanya bisa mendeskripsikan satu peristiwa yang sama, namun **subjek (`は`) dan arah partikel `に`-nya berlawanan**:
    - Sudut pandang pemberi (`あげる`): **山田さんは** 鈴木さんに 本を あげました。(Yamada memberi buku **kepada** Suzuki.)
    - Sudut pandang penerima (`もらう`): **鈴木さんは** 山田さんに 本を もらいました。(Suzuki menerima buku **dari** Yamada.)
  - Perhatikan bahwa partikel `に` berarti **"kepada"** saat bersama `あげる`, tetapi berarti **"dari"** saat bersama `もらう`!', 'Kesalahan paling umum pemula pada あげる dan もらう adalah tertukar makna partikel に dan memakai あげる saat menerima sesuatu. Ingat: jika ''saya'' adalah penerima, jadikan 私は sebagai subjek lalu pakai もらいます (私は田中さんに本をもらいました), jangan pernah mengatakan ~~田中さんは私に本をあげました~~!', '[{"speaker":"A (Sato)","jp":"ブディさん、ちょっと休憩しませんか。コーヒーはどうですか。","reading":"ブディさん、ちょっときゅうけいしませんか。コーヒーはどうですか。","id":"Budi, maukah istirahat sebentar? Bagaimana kalau minum kopi?"},{"speaker":"B (Budi)","jp":"ありがとうございます、いただきます！あ、そのカップ、とてもきれいですね。","reading":"ありがとうございます、いただきます！あ、そのカップ、とてもきれいですね。","id":"Terima kasih, saya terima ya! Oh, cangkir itu sangat cantik ya."},{"speaker":"A (Sato)","jp":"これですか。誕生日に妹にもらいました。","reading":"これですか。たんじょうびにいもうとにもらいました。","id":"Yang ini? Saya menerimanya dari adik perempuan saya saat ulang tahun."},{"speaker":"B (Budi)","jp":"すてきですね！私も来月、母の誕生日に花をあげるつもりです。","reading":"すてきですね！わたしもらいげつ、ははのたんじょうびにはなをあげるつもりです。","id":"Indah sekali ya! Bulan depan saya juga berencana memberi bunga di hari ulang tahun ibu saya."}]'::jsonb, 'belajar tata bahasa jepang N5 wa dou desu ka ageru morau memberi menerima bahasa indonesia'),
('f1bded6d-162b-594f-b71d-29e231800cc0', '98fefb3d-8550-4311-a873-f3094bb782a5', 'Mempelajari 5 huruf vokal dasar Hiragana (あ, い, う, え, お) yang menjadi fondasi seluruh bunyi bahasa Jepang. Anda akan berlatih pelafalan yang tepat serta membaca kata-kata sederhana pertama Anda.', '## Mengenal 5 Vokal Dasar Hiragana
Bahasa Jepang hanya memiliki **5 bunyi vokal utama**, yaitu **a, i, u, e, o**. Berbeda dengan bahasa Inggris yang pengucapan vokalnya sering berubah, vokal dalam bahasa Jepang selalu konsisten dan diucapkan secara singkat serta jelas. Kelima huruf ini adalah dasar yang akan terus muncul di setiap baris Hiragana berikutnya.

## Tabel Huruf & Pelafalan
| Huruf | Romaji | Cara Pelafalan | Contoh Kata |
| :--- | :--- | :--- | :--- |
| **あ** | a | Seperti "a" pada kata *api* (mulut terbuka santai) | あい (*ai* = cinta) |
| **い** | i | Seperti "i" pada kata *ikan* (sudut bibir sedikit ditarik) | いえ (*ie* = rumah) |
| **う** | u | Seperti "u" pada kata *ular*, tetapi **bibir tidak dimonyongkan** (tetap datar/rileks) | うえ (*ue* = atas) |
| **え** | e | Seperti "e" pada kata *ekor* atau *enak* (bukan *e* pepet pada *emas*) | え (*e* = gambar) |
| **お** | o | Seperti "o" pada kata *obat* (bibir membulat sedang) | あお (*ao* = biru) |

## Poin Penting Pelafalan & Bentuk Huruf
- **Bunyi う (u) yang khas:** Penutur bahasa Indonesia sering memonyongkan bibir saat mengucap "u". Dalam bahasa Jepang, cobalah mengucapkan "u" dengan bibir lebih datar dan rileks.
- **Bunyi え (e):** Selalu dibaca seperti "e" pada *ekor*, tidak pernah seperti "e" lemah pada *teman*.
- **Membedakan あ (a) vs お (o):** Huruf **あ** memiliki lengkungan menyilang di bagian bawah seperti simpul, sedangkan **お** memiliki satu goresan melingkar besar dan satu titik terpisah di kanan atas.

## Latihan Membaca Kata Sederhana
- **あい** (*ai*) — cinta
- **いえ** (*ie*) — rumah
- **うえ** (*ue*) — atas
- **あお** (*ao*) — biru
- **いいえ** (*iie*) — tidak / bukan', 'Kesalahan umum pemula adalah membaca 「え」 seperti huruf "e" pada kata "empat" atau terlalu memonyongkan bibir saat membaca 「う」. Selain itu, perhatikan baik-baik perbedaan bentuk 「あ」 dan 「お」 karena keduanya sama-sama diawali garis melintang di atas.', '[{"speaker":"A (Budi)","jp":"あお？","reading":"あお？","id":"Biru?"},{"speaker":"B (Sato)","jp":"いいえ、あおい いえ！","reading":"いいえ、あおい いえ！","id":"Bukan, rumah biru!"}]'::jsonb, 'belajar hiragana vokal a i u e o cara baca dan tulis bahasa indonesia'),
('8eaa395d-9a2f-5f2b-9c18-83854de9e854', '5d892bfa-85b2-47ad-accc-873b6f0727e8', 'Menguasai 5 huruf Hiragana baris K (か, き, く, け, こ) dan menggabungkannya dengan vokal dasar untuk membaca kosakata sehari-hari.', '## Mengenal Baris K (か行)
Setelah menguasai 5 vokal dasar, kini kita menambahkan konsonan **K** di depan setiap vokal sehingga membentuk bunyi **ka, ki, ku, ke, ko**. Pengucapan baris K sangat akrab bagi penutur bahasa Indonesia karena mirip dengan bunyi "k" sehari-hari.

## Tabel Huruf & Pelafalan
| Huruf | Romaji | Cara Pelafalan | Contoh Kata |
| :--- | :--- | :--- | :--- |
| **か** | ka | Seperti "ka" pada kata *kaki* | かお (*kao* = wajah) |
| **き** | ki | Seperti "ki" pada kata *kiri* | えき (*eki* = stasiun) |
| **く** | ku | Seperti "ku" pada kata *kuku* (bibir tetap rileks) | くうき (*kuuki* = udara) |
| **け** | ke | Seperti "ke" pada kata *keju* | いけ (*ike* = kolam) |
| **こ** | ko | Seperti "ko" pada kata *kopi* | こえ (*koe* = suara) |

## Perbedaan Bentuk Cetakan vs Tulisan Tangan
- **き (ki):** Pada font komputer/cetakan, garis miring dan lengkungan bawahnya sering terlihat **menyambung**. Namun saat ditulis tangan, lengkungan bawahnya **terpisah** (4 goresan).
- **く (ku) dan こ (ko):** Huruf **く** berbentuk seperti paruh burung menghadap ke kiri (1 goresan), sedangkan **こ** terdiri dari dua garis horizontal atas dan bawah (2 goresan).
- **か (ka):** Punya satu titik kecil di sebelah kanan atas. Nantinya huruf ini juga sering dipakai di akhir kalimat sebagai penanda kalimat tanya.

## Latihan Membaca Kata Sederhana
- **あか** (*aka*) — merah
- **えき** (*eki*) — stasiun
- **いけ** (*ike*) — kolam
- **かお** (*kao*) — wajah
- **ここ** (*koko*) — di sini', 'Jangan bingung jika melihat huruf 「き」 di buku cetak menyambung sedangkan di panduan menulis tangan terputus — keduanya adalah huruf yang sama. Ingat juga bahwa 「け」 dibaca "ke" seperti pada "keju", bukan "ke" pada "kelapa".', '[{"speaker":"A (Budi)","jp":"ここ、えき？","reading":"ここ、えき？","id":"Di sini stasiun?"},{"speaker":"B (Sato)","jp":"いいえ、いけ！","reading":"いいえ、いけ！","id":"Bukan, kolam!"}]'::jsonb, 'belajar hiragana baris K ka ki ku ke ko bahasa indonesia'),
('35ee5bdc-4fd8-5ca7-a6f6-d5fbd1c0845d', '4b41017c-0716-4c42-a956-4e597afae45f', 'Mempelajari 5 huruf Hiragana baris S (さ, し, す, せ, そ) dengan fokus khusus pada pelafalan bunyi unik 「し」 (shi) dan 「す」 (su).', '## Mengenal Baris S (さ行)
Baris S menggabungkan konsonan **S** dengan 5 vokal dasar. Pada baris ini terdapat **satu pengecualian bunyi penting**, yaitu huruf kedua dibaca **shi** (bukan *si*).

## Tabel Huruf & Pelafalan
| Huruf | Romaji | Cara Pelafalan | Contoh Kata |
| :--- | :--- | :--- | :--- |
| **さ** | sa | Seperti "sa" pada kata *satu* | かさ (*kasa* = payung) |
| **し** | shi | Seperti "syi" lembut pada *syiar* (lidah sedikit ditarik ke langit-langit) | すし (*sushi* = sushi) |
| **す** | su | Seperti "su" pada *susu* dengan bibir rileks; sering terdengar sangat ringan di akhir kata | いす (*isu* = kursi) |
| **せ** | se | Seperti "se" pada kata *seni* | せかい (*sekai* = dunia) |
| **そ** | so | Seperti "so" pada kata *soto* | そこ (*soko* = di situ) |

## Poin Penting Pelafalan & Bentuk Huruf
- **Bunyi khusus し (shi):** Tidak dibaca "si" seperti kata *sikat*, melainkan lebih lembut seperti "syi" (mirip bunyi "sh" dalam *she* bahasa Inggris, tetapi lebih ringan).
- **Bunyi す (su) yang melemah:** Di akhir kalimat (misalnya pada kata sopan *desu* / *masu*), vokal "u" pada **す** sering diucapkan sangat singkat hampir tak terdengar (*des*, *mas*).
- **Membedakan さ (sa) vs き (ki):** Keduanya sangat mirip! Cara mudah mengingatnya: **さ** hanya punya **1 garis melintang**, sedangkan **き** punya **2 garis melintang**.
- **Bentuk そ (so):** Umumnya ditulis dalam 1 goresan zig-zag dari atas ke bawah.

## Latihan Membaca Kata Sederhana
- **あさ** (*asa*) — pagi
- **すし** (*sushi*) — sushi
- **かさ** (*kasa*) — payung
- **いす** (*isu*) — kursi
- **うそ** (*uso*) — bohong', 'Pemula sering tertukar antara 「さ」 (sa) dan 「き」 (ki) karena bentuk tubuhnya hampir identik. Hitung garis horizontalnya: satu garis untuk 「さ」, dua garis untuk 「き」. Latih juga bunyi 「し」 agar terdengar lembut "shi", bukan "si" keras.', '[{"speaker":"A (Budi)","jp":"そこ、すし？","reading":"そこ、すし？","id":"Di situ ada sushi?"},{"speaker":"B (Sato)","jp":"あさ すし、おいしい！","reading":"あさ すし、おいしい！","id":"Sushi pagi hari, enak!"}]'::jsonb, 'belajar hiragana baris S sa shi su se so bahasa indonesia'),
('2f548154-cc6f-5c96-8e93-159b41c61a9e', 'eb2e3364-2913-4880-afda-fdd7e83de699', 'Mempelajari 5 huruf Hiragana baris T (た, ち, つ, て, と) termasuk dua bunyi istimewa bahasa Jepang: 「ち」 (chi) dan 「つ」 (tsu).', '## Mengenal Baris T (た行)
Baris T adalah salah satu baris terpenting bagi pemula karena memiliki **dua bunyi pengecualian**: tidak ada bunyi *ti* dan *tu* dalam Hiragana asli, melainkan **ち (chi)** dan **つ (tsu)**.

## Tabel Huruf & Pelafalan
| Huruf | Romaji | Cara Pelafalan | Contoh Kata |
| :--- | :--- | :--- | :--- |
| **た** | ta | Seperti "ta" pada kata *tali* | うた (*uta* = lagu) |
| **ち** | chi | Seperti "ci" pada kata *cinta* | いち (*ichi* = satu) |
| **つ** | tsu | Gabungan cepat "ts" + "u" seperti pada kata *tsunami* | つき (*tsuki* = bulan) |
| **て** | te | Seperti "te" pada kata *tempe* | て (*te* = tangan) |
| **と** | to | Seperti "to" pada kata *topi* | そと (*soto* = luar) |

## Poin Penting Pelafalan & Bentuk Huruf
- **Cara melafalkan つ (tsu):** Letakkan ujung lidah di belakang gigi atas seperti hendak mengucapkan huruf **t**, lalu langsung lepaskan dengan desisan **s** diikuti **u** secara cepat (*ts-u*). Jangan dibaca "su" saja atau "tu" saja, karena di bahasa Jepang *tsuki* (bulan) dan *suki* (suka) artinya berbeda!
- **Membedakan ち (chi) vs さ (sa):** Huruf **ち** melengkung terbuka ke **kiri** (mirip angka 5), sedangkan **さ** melengkung ke arah sebaliknya.
- **Catatan tambahan untuk つ kecil (っ):** Nantinya Anda akan menemui versi kecilnya (**っ**) yang berfungsi menggandakan konsonan di depannya (contoh: *kitte* = きって).

## Latihan Membaca Kata Sederhana
- **あした** (*ashita*) — besok
- **くち** (*kuchi*) — mulut
- **つき** (*tsuki*) — bulan
- **ちかてつ** (*chikatetsu*) — kereta bawah tanah
- **おと** (*oto*) — suara / bunyi', 'Kesalahan paling sering pada baris T adalah menyamakan bunyi 「つ」 (tsu) dengan 「す」 (su). Berlatihlah mengucapkan pasangan kata 「つき」 (tsuki = bulan) dan 「すき」 (suki = suka) secara bergantian agar lidah terbiasa membedakan desisan "ts" dan "s".', '[{"speaker":"A (Budi)","jp":"あした、ちかてつ？","reading":"あした、ちかてつ？","id":"Besok naik kereta bawah tanah?"},{"speaker":"B (Sato)","jp":"うん、あした ちかてつ！","reading":"うん、あした ちかてつ！","id":"Ya, besok naik kereta bawah tanah!"}]'::jsonb, 'belajar hiragana baris T ta chi tsu te to cara baca tsu bahasa indonesia'),
('0d872feb-bcc4-55d6-b5c4-4d774f233064', '1003f2a1-7d4c-4b02-a023-14b96396dc0a', 'Menguasai 5 huruf Hiragana baris N (な, に, ぬ, ね, の) serta memahami trik membedakan bentuk huruf yang sering tertukar seperti 「ぬ」 dan 「ね」.', '## Mengenal Baris N (な行)
Baris N memiliki pelafalan yang sangat teratur (**na, ni, nu, ne, no**) tanpa pengecualian bunyi. Tantangan utama pada baris ini justru terletak pada **bentuk tulisannya**, terutama lengkungan simpul pada **ぬ** dan **ね**.

## Tabel Huruf & Pelafalan
| Huruf | Romaji | Cara Pelafalan | Contoh Kata |
| :--- | :--- | :--- | :--- |
| **な** | na | Seperti "na" pada kata *nasi* | なつ (*natsu* = musim panas) |
| **に** | ni | Seperti "ni" pada kata *nila* | くに (*kuni* = negara) |
| **ぬ** | nu | Seperti "nu" pada kata *nuri* (bibir rileks) | いぬ (*inu* = anjing) |
| **ね** | ne | Seperti "ne" pada kata *nenek* | ねこ (*neko* = kucing) |
| **の** | no | Seperti "no" pada kata *nomor* | きのこ (*kinoko* = jamur) |

## Trik Mengingat Bentuk Huruf
- **ぬ (nu):** Memiliki **simpul kecil di ujung bawah kanan** (seperti ekor mie / *noodles* yang melingkar). Hati-hati, nanti huruf ini sangat mirip dengan **め (me)** di baris M — bedanya **ぬ** punya simpul di ujung, sedangkan **め** tidak!
- **ね (ne):** Dimulai dengan garis vertikal di kiri, lalu zig-zag yang diakhiri **simpul kecil** di kanan bawah (bayangkan seperti ekor kucing / *neko*).
- **の (no):** Salah satu huruf paling sederhana dan paling sering muncul karena juga berfungsi sebagai partikel kepemilikan ("milik / dari"). Bentuknya seperti tanda larangan *"No"* yang melingkar.

## Latihan Membaca Kata Sederhana
- **いぬ** (*inu*) — anjing
- **ねこ** (*neko*) — kucing
- **なつ** (*natsu*) — musim panas
- **くに** (*kuni*) — negara
- **おかね** (*okane*) — uang', 'Karena 「ぬ」 dan 「ね」 sama-sama memiliki simpul di ujung kanan bawah, hafalkan ciri khas sisi kirinya: 「ね」 punya satu garis lurus vertikal di sebelah kiri, sedangkan 「ぬ」 berbentuk melingkar saling menyilang tanpa garis lurus tegak.', '[{"speaker":"A (Budi)","jp":"いぬ と ねこ、すき？","reading":"いぬ と ねこ、すき？","id":"Suka anjing dan kucing?"},{"speaker":"B (Sato)","jp":"ねこ の ほうが すき！","reading":"ねこ の ほうが すき！","id":"Lebih suka kucing!"}]'::jsonb, 'belajar hiragana baris N na ni nu ne no bahasa indonesia'),
('0d7fd739-97bd-53e7-8a3a-6d511680c76b', '523f91e3-81db-41d0-a90a-a044ed2db52f', 'Mempelajari 5 huruf Hiragana baris H (は, ひ, ふ, へ, ほ), termasuk cara melafalkan bunyi lembut 「ふ」 (fu) dan aturan khusus 「は」 serta 「へ」 saat menjadi partikel.', '## Mengenal Baris H (は行)
Baris H memperkenalkan bunyi unik **ふ (fu)** dan dua huruf yang sangat krusial dalam tata bahasa Jepang: **は** dan **へ**, yang pelafalannya berubah ketika berperan sebagai partikel kalimat.

## Tabel Huruf & Pelafalan
| Huruf | Romaji | Cara Pelafalan | Contoh Kata |
| :--- | :--- | :--- | :--- |
| **は** | ha | Seperti "ha" pada *hari* (**dibaca "wa"** jika sebagai partikel topik) | はな (*hana* = bunga) |
| **ひ** | hi | Seperti "hi" pada kata *hijau* | ひ (*hi* = api / matahari) |
| **ふ** | fu | Hembusan lembut antara "fu" dan "hu" (tanpa gigi atas menyentuh bibir bawah) | ふね (*fune* = kapal) |
| **へ** | he | Seperti "he" pada *helai* (**dibaca "e"** jika sebagai partikel arah) | へた (*heta* = tidak mahir) |
| **ほ** | ho | Seperti "ho" pada kata *hotel* | ほし (*hoshi* = bintang) |

## Poin Penting Pelafalan & Bentuk Huruf
- **Cara melafalkan ふ (fu):** Berbeda dari huruf "f" bahasa Indonesia/Inggris yang menempelkan gigi atas ke bibir bawah, bunyi **ふ** dihasilkan dengan meniupkan udara lembut melalui celah kecil di antara kedua bibir (seperti meniup lilin pelan sambil mengucap "hu").
- **Perubahan bunyi partikel:** Di dalam kosakata biasa, **は** dibaca *ha* (contoh: はな = *hana*) dan **へ** dibaca *he*. Namun saat berdiri sebagai **partikel tata bahasa**, **は** dibaca **wa** dan **へ** dibaca **e** (contoh: にほん**へ** = *Nihon e* = ke Jepang).
- **Membedakan は (ha) vs ほ (ho):** Bentuk keduanya sangat mirip! Huruf **は** memiliki **1 garis horizontal** dan garis tegaknya menembus ke atas, sedangkan **ほ** memiliki **2 garis horizontal** dan garis tegaknya **tidak menembus** garis paling atas.

## Latihan Membaca Kata Sederhana
- **はな** (*hana*) — bunga / hidung
- **ひと** (*hito*) — orang
- **ふね** (*fune*) — kapal
- **ほし** (*hoshi*) — bintang
- **へそ** (*heso*) — pusar', 'Jangan menggigit bibir bawah saat melafalkan 「ふ」 (fu) — cukup tiupkan udara pelan melalui kedua bibir. Saat menulis 「ほ」, ingat agar garis vertikal di kanan tidak menembus garis mendatar paling atas, berbeda dengan 「は」.', '[{"speaker":"A (Budi)","jp":"あ、ほし！","reading":"あ、ほし！","id":"Wah, bintang!"},{"speaker":"B (Sato)","jp":"はな と ほし、きれい！","reading":"はな と ほし、きれい！","id":"Bunga dan bintang, indah ya!"}]'::jsonb, 'belajar hiragana baris H ha hi fu he ho cara baca fu bahasa indonesia'),
('d11d0830-baff-57c1-a037-3f6e01d7f731', '9323acd5-47dd-4d7e-a937-580d6f7b21d2', 'Mempelajari 5 huruf Hiragana baris M (ま, み, む, め, も) serta cara jitu membedakan huruf yang bentuknya mirip seperti 「め」 vs 「ぬ」 dan 「ま」 vs 「も」.', '## Mengenal Baris M (ま行)
Baris M memiliki pelafalan yang mudah dan konsisten (**ma, mi, mu, me, mo**) persis seperti bunyi "m" dalam bahasa Indonesia. Fokus utama pada pelajaran ini adalah mengenali detail goresannya agar tidak tertukar dengan huruf dari baris lain.

## Tabel Huruf & Pelafalan
| Huruf | Romaji | Cara Pelafalan | Contoh Kata |
| :--- | :--- | :--- | :--- |
| **ま** | ma | Seperti "ma" pada kata *mata* | まち (*machi* = kota) |
| **み** | mi | Seperti "mi" pada kata *minum* | みみ (*mimi* = telinga) |
| **む** | mu | Seperti "mu" pada kata *muka* | むし (*mushi* = serangga) |
| **め** | me | Seperti "me" pada kata *meja* | あめ (*ame* = hujan / permen) |
| **も** | mo | Seperti "mo" pada kata *mobil* | もも (*momo* = buah persik) |

## Perbandingan Huruf yang Sering Tertukar
- **め (me) vs ぬ (nu):** Keduanya punya badan melingkar menyilang yang hampir identik. Bedanya: **め** berakhir polos melengkung, sedangkan **ぬ** memiliki **simpul kecil di ujung bawah kanan**.
- **ま (ma) vs ほ (ho):** Huruf **ま** tidak memiliki garis tegak di sebelah kiri dan garis vertikalnya menembus ke atas dua garis horizontal.
- **も (mo):** Terlihat seperti mata kail pancing dengan dua garis horizontal yang menyilang di tengahnya (3 goresan).
- **む (mu):** Punya satu titik kecil terpisah di kanan atas, mirip seperti sapi ("muu!") yang punya ekor melingkar.

## Latihan Membaca Kata Sederhana
- **あめ** (*ame*) — hujan / permen
- **みみ** (*mimi*) — telinga
- **め** (*me*) — mata
- **まち** (*machi*) — kota
- **もも** (*momo*) — buah persik', 'Pasangan 「め」 (me) dan 「ぬ」 (nu) adalah jebakan klasik saat ujian membaca Hiragana. Gunakan jembatan keledai: "め (me) = mata" berbentuk terbuka polos tanpa simpul, sedangkan "ぬ (nu) = noodles/mie" punya ujung melingkar bersimpul.', '[{"speaker":"A (Budi)","jp":"あめ、すき？","reading":"あめ、すき？","id":"Suka permen?"},{"speaker":"B (Sato)","jp":"うん、もも の あめ すき！","reading":"うん、もも の あめ すき！","id":"Ya, suka permen rasa persik!"}]'::jsonb, 'belajar hiragana baris M ma mi mu me mo perbedaan me dan nu bahasa indonesia'),
('296cab17-bc07-5fb6-9eeb-54786c471f33', 'ee5d1da2-5c88-4399-a114-f653e217a127', 'Menguasai huruf Hiragana baris Y (や, ゆ, よ), baris W (わ, を), dan satu-satunya konsonan berdiri sendiri dalam bahasa Jepang: 「ん」 (n).', '## Mengenal Baris Y, W, dan Huruf ん
Pada pelajaran ini kita mempelajari tiga kelompok khusus sekaligus:
1. **Baris Y** hanya memiliki 3 huruf modern: **や, ゆ, よ** (tidak ada *yi* atau *ye*).
2. **Baris W** hanya memiliki 2 huruf modern: **わ** dan **を**.
3. **ん (n)** adalah satu-satunya huruf konsonan tunggal yang tidak diikuti vokal.

## Tabel Huruf & Pelafalan
| Huruf | Romaji | Cara Pelafalan | Contoh Kata |
| :--- | :--- | :--- | :--- |
| **や** | ya | Seperti "ya" pada kata *yakin* | やま (*yama* = gunung) |
| **ゆ** | yu | Seperti "yu" pada kata *yuran* (bibir rileks) | ゆき (*yuki* = salju) |
| **よ** | yo | Seperti "yo" pada kata *yoyo* | よる (*yoru* = malam) |
| **わ** | wa | Seperti "wa" pada kata *warna* | わたし (*watashi* = saya) |
| **を** | wo (o) | Dibaca **"o"** (seperti お), khusus dipakai sebagai **partikel objek** | ほんをよむ (*hon o yomu* = membaca buku) |
| **ん** | n | Konsonan sengau "n / m / ng" (1 ketukan penuh), tidak pernah di awal kata | ほん (*hon* = buku) |

## Poin Penting Pelafalan & Bentuk Huruf
- **Fungsi khusus を (wo/o):** Dalam bahasa Jepang modern, **を** hampir tidak pernah dipakai di dalam kosakata biasa; fungsinya khusus sebagai penanda objek langsung dan dilafalkan **"o"**.
- **Perubahan bunyi ん (n):** Meski ditulis "n", bunyi **ん** menyesuaikan huruf sesudahnya:
  - Sebelum bunyi **b, p, m** → terdengar seperti **"m"** (contoh: しんぶん = *shimbun* = koran).
  - Sebelum bunyi **k, g** → terdengar seperti **"ng"** (contoh: てんき = *tengki* = cuaca).
  - Di akhir kata → terdengar sengau lembut antara *n* dan *ng*.
- **Membedakan わ (wa) vs ね (ne):** Keduanya punya garis tegak di kiri, tetapi **わ** berakhir melengkung terbuka ke kiri **tanpa simpul**, sedangkan **ね** memiliki simpul.

## Latihan Membaca Kata Sederhana
- **やま** (*yama*) — gunung
- **ゆき** (*yuki*) — salju
- **わたし** (*watashi*) — saya
- **ほん** (*hon*) — buku
- **にほん** (*Nihon*) — Jepang', 'Ingatlah bahwa 「ん」 dihitung sebagai 1 ketukan (mora) penuh, sama panjangnya dengan huruf lain — jadi 「ほん」 (ho-n) memiliki 2 ketukan. Selain itu, jangan bingung saat mengetik 「を」 di keyboard: ketikkan "wo", walau saat berbicara cukup dibaca "o".', '[{"speaker":"A (Budi)","jp":"わたし は ほん を よみます。","reading":"わたし は ほん を よみます。","id":"Saya membaca buku."},{"speaker":"B (Sato)","jp":"にほん の ほん ですか？","reading":"にほん の ほん ですか？","id":"Apakah buku Jepang?"}]'::jsonb, 'belajar hiragana baris Y W N ya yu yo wa wo n bahasa indonesia'),
('7af3211e-019c-5dad-b8f1-a37c94332326', 'f47fffb0-0692-4a1a-a387-95abdce37924', 'Menuntaskan 46 huruf Hiragana dasar dengan mempelajari baris R (ら, り, る, れ, ろ) beserta teknik pelafalan huruf "R" Jepang yang khas dan ringan.', '## Mengenal Baris R (ら行)
Selamat! Baris R adalah baris terakhir dari 46 huruf Hiragana dasar. Tantangan paling menarik di baris ini adalah cara mengucapkan konsonan **R** bahasa Jepang yang sangat berbeda dari "R" getar bahasa Indonesia maupun "R" bahasa Inggris.

## Tabel Huruf & Pelafalan
| Huruf | Romaji | Cara Pelafalan | Contoh Kata |
| :--- | :--- | :--- | :--- |
| **ら** | ra | Ketukan lidah tunggal ringan antara "r" dan "l" | さくら (*sakura* = bunga sakura) |
| **り** | ri | Ketukan lidah ringan + "i" | とり (*tori* = burung) |
| **る** | ru | Ketukan lidah ringan + "u" (bibir rileks) | よる (*yoru* = malam) |
| **れ** | re | Ketukan lidah ringan + "e" (*ekor*) | これ (*kore* = ini) |
| **ろ** | ro | Ketukan lidah ringan + "o" | しろ (*shiro* = putih / kastil) |

## Cara Melafalkan "R" Bahasa Jepang dengan Natural
- **Bukan "R" bergetar:** Jangan menggetarkan lidah seperti saat mengucapkan "rrrrrumah" dalam bahasa Indonesia.
- **Teknik satu ketukan (flap):** Sentuhkan ujung lidah **satu kali saja dengan sangat cepat** ke langit-langit tepat di belakang gigi atas (posisi di antara bunyi **L** dan **D** lembut). Itulah mengapa orang Jepang terdengar seperti mencampur bunyi "r" dan "l".

## Perbandingan Huruf yang Sering Tertukar
- **る (ru) vs ろ (ro):** Keduanya berbentuk seperti angka 3! Bedanya sangat mudah: **る** memiliki **simpul lingkaran kecil di bawah** (bayangkan seperti memegang buah *ru*-bi), sedangkan **ろ** polos terbuka tanpa simpul.
- **れ (re) vs わ (wa) vs ね (ne):** Ketiganya memiliki garis tegak di kiri.
  - **ね (ne)** → ada simpul di kanan bawah.
  - **わ (wa)** → melengkung masuk ke dalam.
  - **れ (re)** → ujung bawahnya mencuat keluar ke kanan atas.

## Latihan Membaca Kata Sederhana
- **さくら** (*sakura*) — bunga sakura
- **これ** (*kore*) — ini
- **それ** (*sore*) — itu
- **くるま** (*kuruma*) — mobil
- **ありがとう** (*arigatou*) — terima kasih', 'Tiga huruf kembar 「れ・わ・ね」 dan pasangan 「る・ろ」 adalah sumber kesalahan terbanyak pemula di akhir Unit 1. Luangkan 5 menit khusus menulis kelima huruf tersebut berdampingan sambil menyebut bunyinya agar otak langsung mengenali ujung goresannya.', '[{"speaker":"A (Budi)","jp":"これ、さくら の はな！","reading":"これ、さくら の はな！","id":"Ini bunga sakura!"},{"speaker":"B (Sato)","jp":"わあ、ありがとう！","reading":"わあ、ありがとう！","id":"Wah, terima kasih!"}]'::jsonb, 'belajar hiragana baris R ra ri ru re ro cara melafalkan R jepang bahasa indonesia'),
('60978521-a787-50ff-90c2-3b53e3c3d3be', '62bcf6c3-9fd2-42d8-a513-8318da4cfd6f', 'Memahami konsep Dakuten (tanda kutip dua ゛) yang mengubah bunyi Hiragana baris K menjadi G (が〜ご) dan baris S menjadi Z (ざ〜ぞ).', '## Apa Itu Dakuten (濁点 / ゛)?
**Dakuten** (sering disebut *tenten*) adalah tanda dua garis miring kecil (**゛**) yang diletakkan di sudut kanan atas huruf Hiragana tertentu. Fungsinya adalah mengubah bunyi konsonan tak bersuara menjadi **bunyi bersuara** (pita suara bergetar).
- Baris **K** (か き く け こ) + ゛ → Baris **G** (**が ぎ ぐ げ ご**)
- Baris **S** (さ し す せ そ) + ゛ → Baris **Z** (**ざ じ ず ぜ ぞ**)

## Tabel Huruf & Pelafalan
| Dasar | Dakuten | Romaji | Cara Pelafalan | Contoh Kata |
| :--- | :--- | :--- | :--- | :--- |
| か | **が** | ga | Seperti "ga" pada *gajah* | がっこう (*gakkou* = sekolah) |
| き | **ぎ** | gi | Seperti "gi" pada *gigi* | かぎ (*kagi* = kunci) |
| く | **ぐ** | gu | Seperti "gu" pada *gula* | かぐ (*kagu* = perabot) |
| け | **げ** | ge | Seperti "ge" pada *gelas* | ひげ (*hige* = kumis/jenggot) |
| こ | **ご** | go | Seperti "go" pada *gosok* | ごはん (*gohan* = nasi) |
| さ | **ざ** | za | Seperti "za" pada *zaman* | ざっし (*zasshi* = majalah) |
| し | **じ** | ji | Seperti "ji" pada *jika* (**bukan** *zi*) | じかん (*jikan* = waktu) |
| す | **ず** | zu | Seperti "zu" pada *zumba* | ちず (*chizu* = peta) |
| せ | **ぜ** | ze | Seperti "ze" pada *zebra* | かぜ (*kaze* = angin / flu) |
| そ | **ぞ** | zo | Seperti "zo" pada *zona* | かぞく (*kazoku* = keluarga) |

## Poin Penting Pelafalan
- **Pengecualian じ (ji):** Karena huruf dasarnya adalah **し (shi)**, maka saat diberi dakuten bunyinya menjadi **じ (ji)**, bukan *zi*.
- **Bunyi ず (zu):** Diucapkan dengan getaran "z" atau sedikit "dzu" lembut di awal kata, dengan bibir tetap rileks.
- Anda tidak perlu menghafal bentuk huruf baru sama sekali — cukup hafalkan rumus perubahan konsonannya (**K → G** dan **S → Z**).

## Latihan Membaca Kata Sederhana
- **にほんご** (*Nihongo*) — bahasa Jepang
- **かぞく** (*kazoku*) — keluarga
- **じかん** (*jikan*) — waktu
- **かぎ** (*kagi*) — kunci
- **ごぜん** (*gozen*) — pagi hari (AM)', 'Pemula sering lupa bahwa 「し」 + ゛ dibaca "ji" (じ), bukan "zi". Selain itu, perhatikan ukuran tanda 「゛」 saat menulis: buatlah dua goresan kecil rapi di pojok kanan atas agar tidak terlihat seperti bagian dari huruf berikutnya.', '[{"speaker":"A (Budi)","jp":"おはようございます。","reading":"おはようございます。","id":"Selamat pagi."},{"speaker":"B (Sato)","jp":"おはようございます。げんき ですか？","reading":"おはようございます。げんき ですか？","id":"Selamat pagi. Apa kabar?"}]'::jsonb, 'belajar hiragana dakuten ga gi gu ge go za ji zu ze zo bahasa indonesia'),
('6f298ddc-447c-5713-b501-11ed799ea441', '97506b1d-cd47-495b-a12c-7e114626d891', 'Melanjutkan materi Dakuten untuk mengubah baris T menjadi D (だ〜ど) dan baris H menjadi B (ば〜ぼ), serta memahami pemakaian khusus 「ぢ」 dan 「づ」.', '## Dakuten Baris D (だ行) dan B (ば行)
Dengan menambahkan tanda dakuten (**゛**) di kanan atas, kita memperoleh dua baris bunyi bersuara berikutnya:
- Baris **T** (た ち つ て と) + ゛ → Baris **D** (**だ ぢ づ で ど**)
- Baris **H** (は ひ ふ へ ほ) + ゛ → Baris **B** (**ば び ぶ べ ぼ**)

## Tabel Huruf & Pelafalan
| Dasar | Dakuten | Romaji | Cara Pelafalan | Contoh Kata |
| :--- | :--- | :--- | :--- | :--- |
| た | **だ** | da | Seperti "da" pada *dada* | だいがく (*daigaku* = universitas) |
| ち | **ぢ** | ji (di) | Dibaca **sama dengan じ (ji)**, sangat jarang dipakai | はなぢ (*hanaji* = mimisan) |
| つ | **づ** | zu (du) | Dibaca **sama dengan ず (zu)**, dipakai pada kata gabungan | つづく (*tsuzuku* = berlanjut) |
| て | **で** | de | Seperti "de" pada *desa* | でんわ (*denwa* = telepon) |
| と | **ど** | do | Seperti "do" pada *doa* | まど (*mado* = jendela) |
| は | **ば** | ba | Seperti "ba" pada *batu* | かばん (*kaban* = tas) |
| ひ | **び** | bi | Seperti "bi" pada *biru* | えび (*ebi* = udang) |
| ふ | **ぶ** | bu | Seperti "bu" pada *buku* | ぶた (*buta* = babi) |
| へ | **べ** | be | Seperti "be" pada *becak* | たべる (*taberu* = makan) |
| ほ | **ぼ** | bo | Seperti "bo" pada *bola* | ぼうし (*boushi* = topi) |

## Mengapa ぢ dan づ Sama Bunyinya dengan じ dan ず?
- Dalam bahasa Jepang modern, **ぢ** dibaca persis seperti **じ (ji)** dan **づ** dibaca persis seperti **ず (zu)**.
- **Kapan dipakai?** Untuk hampir semua kata, gunakan **じ** dan **ず**. Huruf **ぢ** dan **づ** hanya muncul dalam dua kondisi khusus:
  1. Pengulangan bunyi yang sama di kata itu (contoh: つ**づ**く = *tsuzuku* = berlanjut).
  2. Kata majemuk yang kata keduanya awalnya berbunyi *chi* atau *tsu* lalu berubah bersuara (contoh: はな + ち = はな**ぢ** = mimisan).

## Latihan Membaca Kata Sederhana
- **ともだち** (*tomodachi*) — teman
- **でんしゃ** (*densha*) — kereta listrik
- **たべもの** (*tabemono*) — makanan
- **かばん** (*kaban*) — tas
- **こんばんは** (*konbanwa*) — selamat malam', 'Jangan membaca 「ぢ」 sebagai "di" atau 「づ」 sebagai "du"! Keduanya dibaca "ji" dan "zu" dalam percakapan modern. Namun saat mengetik di keyboard komputer/HP, ketikkan "di" untuk memunculkan 「ぢ」 dan "du" untuk memunculkan 「づ」.', '[{"speaker":"A (Budi)","jp":"こんばんは！","reading":"こんばんは！","id":"Selamat malam!"},{"speaker":"B (Sato)","jp":"こんばんは。ばんごはん、たべた？","reading":"こんばんは。ばんごはん、たべた？","id":"Selamat malam. Sudah makan malam?"}]'::jsonb, 'belajar hiragana dakuten da ji zu de do ba bi bu be bo perbedaan ji dan di bahasa indonesia'),
('9a7c1bc6-ad76-58d7-97cd-c41e656c599b', '44d584ef-ef86-4a96-a22a-708cf81b614a', 'Mempelajari tanda Handakuten (lingkaran kecil ゜) yang khusus mengubah baris H menjadi bunyi letup P (ぱ, ぴ, ぷ, ぺ, ぽ).', '## Apa Itu Handakuten (半濁点 / ゜)?
**Handakuten** (sering disebut *maru* yang berarti lingkaran) adalah tanda lingkaran kecil (**゜**) di sudut kanan atas huruf. Berbeda dengan dakuten yang berlaku untuk 4 baris, handakuten **hanya berlaku untuk baris H** dan mengubahnya menjadi bunyi **P** (**pa, pi, pu, pe, po**).

## Tabel Huruf & Pelafalan
| Dasar | Handakuten | Romaji | Cara Pelafalan | Contoh Kata |
| :--- | :--- | :--- | :--- | :--- |
| は | **ぱ** | pa | Seperti "pa" pada *pagi* | いっぱい (*ippai* = penuh / banyak) |
| ひ | **ぴ** | pi | Seperti "pi" pada *pipi* | えんぴつ (*enpitsu* = pensil) |
| ふ | **ぷ** | pu | Seperti "pu" pada *pulau* | てんぷら (*tenpura* = tempura) |
| へ | **ぺ** | pe | Seperti "pe" pada *peta* | ぺこぺこ (*pekopeko* = sangat lapar) |
| ほ | **ぽ** | po | Seperti "po" pada *pohon* | さんぽ (*sanpo* = jalan-jalan) |

## Perbandingan Baris H, B, dan P
Karena berasal dari huruf dasar yang sama, perhatikan tanda di pojok kanan atas dengan cermat:
- **Tanpa tanda** → **H** (は = *ha*, ひ = *hi*, ふ = *fu*, へ = *he*, ほ = *ho*)
- **Tanda kutip dua (゛)** → **B** (ば = *ba*, び = *bi*, ぶ = *bu*, べ = *be*, ぼ = *bo*)
- **Tanda lingkaran kecil (゜)** → **P** (ぱ = *pa*, ぴ = *pi*, ぷ = *pu*, ぺ = *pe*, ぽ = *po*)

## Latihan Membaca Kata Sederhana
- **えんぴつ** (*enpitsu*) — pensil
- **さんぽ** (*sanpo*) — jalan-jalan santai
- **てんぷら** (*tenpura*) — tempura
- **かんぱい** (*kanpai*) — bersulang!
- **おなか ぺこぺこ** (*onaka pekopeko*) — perut keroncongan / sangat lapar', 'Saat membaca cepat, mata pemula sering salah melihat lingkaran kecil 「゜」 (P) sebagai titik dua 「゛」 (B), terutama di ukuran font kecil. Ingat bahwa bunyi P juga sangat sering muncul dalam kata onomatope (tiruan bunyi/keadaan) seperti 「ぴかぴか」 (berkilau) dan 「ぺこぺこ」 (lapar).', '[{"speaker":"A (Budi)","jp":"おなか ぺこぺこ です。","reading":"おなか ぺこぺこ です。","id":"Perut saya sangat lapar."},{"speaker":"B (Sato)","jp":"てんぷら、たべましょう！","reading":"てんぷら、たべましょう！","id":"Ayo kita makan tempura!"}]'::jsonb, 'belajar hiragana handakuten pa pi pu pe po bahasa indonesia'),
('8f337120-8633-5cff-89bd-ce90d6d5d3eb', 'b9bf2a1f-520b-413f-a47f-4fdb4c8a9662', 'Mengenal aturan bunyi gabung Yōon kelompok pertama (きゃ, しゃ, ちゃ beserta variasi ゅ dan ょ) yang dilebur menjadi satu ketukan bunyi yang mulus.', '## Apa Itu Bunyi Gabung Yōon (拗音)?
**Yōon** adalah gabungan antara huruf bervokal **-i** (seperti き, し, ち) dengan huruf **や, ゆ, よ versi kecil (ゃ, ゅ, ょ)**. Kedua huruf tersebut **tidak dibaca terpisah**, melainkan dilebur menjadi **1 ketukan (mora)** saja.

> Perhatikan perbedaan ukuran huruf:
> - **きや** (*ki-ya*, 2 ketukan — や besar)
> - **きゃ** (*kya*, 1 ketukan — ゃ kecil)

## Tabel Huruf Yōon Kelompok 1
| Huruf | Romaji | Cara Pelafalan | Contoh Kata |
| :--- | :--- | :--- | :--- |
| **きゃ** | kya | Gabungan cepat 1 ketuk "kya" | きゃく (*kyaku* = tamu) |
| **きゅ** | kyu | Gabungan cepat 1 ketuk "kyu" | きゅう (*kyuu* = sembilan) |
| **きょ** | kyo | Gabungan cepat 1 ketuk "kyo" | きょう (*kyou* = hari ini) |
| **しゃ** | sha | Seperti "sya" pada *syarat* | しゃしん (*shashin* = foto) |
| **しゅ** | shu | Seperti "syu" pada *syukur* | しゅみ (*shumi* = hobi) |
| **しょ** | sho | Seperti "syo" dalam 1 ketuk | しょうゆ (*shouyu* = kecap asin) |
| **ちゃ** | cha | Seperti "ca" pada *cari* | おちゃ (*ocha* = teh hijau) |
| **ちゅ** | chu | Seperti "cu" pada *cucu* | ちゅうごく (*Chuugoku* = Tiongkok) |
| **ちょ** | cho | Seperti "co" pada *coba* | ちょっと (*chotto* = sebentar / sedikit) |

## Catatan Pelafalan Penting
- **しゃ / しゅ / しょ** dibaca lembut seperti "sya / syu / syo" (bukan *si-ya*).
- **ちゃ / ちゅ / ちょ** dibaca persis seperti "ca / cu / co" dalam bahasa Indonesia (bukan *ci-ya*).
- Saat menulis tangan, buat ukuran **ゃ, ゅ, ょ** sekitar **setengah dari ukuran huruf normal** dan posisikan agak ke bawah kanan.

## Latihan Membaca Kata Sederhana
- **きょう** (*kyou*) — hari ini
- **きょうと** (*Kyouto*) — Kyoto
- **しゃしん** (*shashin*) — foto
- **おちゃ** (*ocha*) — teh hijau
- **ちょっと** (*chotto*) — sebentar / sedikit', 'Kesalahan paling umum pemula adalah membaca 「きょう」 (kyou = hari ini) menjadi "ki-yo-u" atau menulis 「ゃ・ゅ・ょ」 terlalu besar sehingga maknanya berubah. Misalnya 「びよういん」 (biyouin = salon kecantikan) dan 「びょういん」 (byouin = rumah sakit) hanya dibedakan oleh ukuran huruf よ/ょ!', '[{"speaker":"A (Budi)","jp":"きょう、おちゃ を のみますか？","reading":"きょう、おちゃ を のみますか？","id":"Hari ini mau minum teh hijau?"},{"speaker":"B (Sato)","jp":"はい！ちょっと しゃしん も とりましょう。","reading":"はい！ちょっと しゃしん も とりましょう。","id":"Ya! Ayo ambil foto sebentar juga."}]'::jsonb, 'belajar hiragana yoon kya sha cha bunyi gabung bahasa indonesia'),
('83651354-7d03-5680-98f1-fcd4417c3e5b', '41477aa9-fddd-4558-abc3-081d7d4e8339', 'Melengkapi penguasaan Yōon Hiragana dengan kelompok kedua (にゃ, ひゃ, みゃ, りゃ beserta variasi ゅ dan ょ) untuk membaca kosakata penting sehari-hari.', '## Mengenal Yōon Kelompok 2 (にゃ, ひゃ, みゃ, りゃ)
Sama seperti kelompok pertama, kita menggabungkan huruf bervokal **-i** dari baris N, H, M, dan R (**に, ひ, み, り**) dengan **ゃ, ゅ, ょ kecil** menjadi satu ketukan bunyi yang halus.

## Tabel Huruf Yōon Kelompok 2
| Huruf | Romaji | Cara Pelafalan | Contoh Kata |
| :--- | :--- | :--- | :--- |
| **にゃ** | nya | Seperti "nya" pada *nyanyi* | にゃあ (*nyaa* = suara kucing) |
| **にゅ** | nyu | Seperti "nyu" pada *penyu* | ぎゅうにゅう (*gyuunyuu* = susu sapi) |
| **にょ** | nyo | Seperti "nyo" pada *nyonya* | にょうぼう (*nyoubou* = istri) |
| **ひゃ** | hya | Gabungan 1 ketuk "hya" | ひゃく (*hyaku* = seratus) |
| **ひゅ** | hyu | Gabungan 1 ketuk "hyu" | ひゅう (*hyuu* = suara angin) |
| **ひょ** | hyo | Gabungan 1 ketuk "hyo" | ひょう (*hyou* = tabel / macan tutul) |
| **みゃ** | mya | Gabungan 1 ketuk "mya" | みゃく (*myaku* = denyut nadi) |
| **みゅ** | myu | Gabungan 1 ketuk "myu" | みゅーじっく (lebih sering Katakana) |
| **みょ** | myo | Gabungan 1 ketuk "myo" | みょうじ (*myouji* = nama marga) |
| **りゃ** | rya | Ketukan lidah "r" ringan + "ya" (1 ketuk) | りゃく (*ryaku* = singkatan) |
| **りゅ** | ryu | Ketukan lidah "r" ringan + "yu" (1 ketuk) | りゅうがく (*ryuugaku* = studi di luar negeri) |
| **りょ** | ryo | Ketukan lidah "r" ringan + "yo" (1 ketuk) | りょこう (*ryokou* = wisata / perjalanan) |

## Catatan Tambahan: Yōon dengan Dakuten & Handakuten
Prinsip yang sama juga berlaku untuk huruf dakuten/handakuten bervokal *-i*, seperti **ぎゃ (gya)**, **じゃ (ja)**, **びゃ (bya)**, dan **ぴゃ (pya)** — misalnya pada kata **りょうり** (*ryouri* = masakan) dan **ぎゅうにゅう** (*gyuunyuu* = susu).

## Latihan Membaca Kata Sederhana
- **ひゃく** (*hyaku*) — seratus (100)
- **りょこう** (*ryokou*) — perjalanan / liburan
- **りょうり** (*ryouri*) — masakan
- **ぎゅうにゅう** (*gyuunyuu*) — susu sapi
- **りゅうがくせい** (*ryuugakusei*) — pelajar internasional', 'Bunyi 「りゃ・りゅ・りょ」 sering terasa kaku bagi pemula karena menggabungkan huruf "R" Jepang yang ringan dengan bunyi "y". Kuncinya: jangan menggetarkan lidah! Cukup ketuk lidah sekali lalu langsung luncurkan ke "ya/yu/yo" dalam satu tarikan napas.', '[{"speaker":"A (Budi)","jp":"にほん の りょうり、すき です！","reading":"にほん の りょうり、すき です！","id":"Saya suka masakan Jepang!"},{"speaker":"B (Sato)","jp":"りょこう で いっぱい たべましょう！","reading":"りょこう で いっぱい たべましょう！","id":"Ayo makan banyak saat liburan nanti!"}]'::jsonb, 'belajar hiragana yoon nya hya mya rya bahasa indonesia'),
('7a3184f1-36f1-52b9-97bd-c088cac69066', '729199b4-293e-425a-a66e-7c45145ad113', 'Memulai Unit Katakana dengan 5 huruf vokal dasar (ア, イ, ウ, エ, オ) serta memahami fungsi utama Katakana dalam menulis kata serapan asing.', '## Kapan Katakana Digunakan?
Katakana memiliki **bunyi yang 100% sama** dengan Hiragana, tetapi bentuknya lebih bersudut, tegas, dan geometris. Dalam bahasa Jepang sehari-hari, Katakana digunakan untuk:
1. **Kata serapan dari bahasa asing** (contoh: *aisu* = es krim, *eakon* = AC).
2. **Nama negara, kota, dan nama orang asing** (contoh: インドネシア = Indonesia).
3. **Efek suara / onomatope** di komik manga serta penekanan kata.

## Tabel Huruf Vokal Katakana
| Katakana | Hiragana | Romaji | Cara Pelafalan & Contoh Kata |
| :--- | :--- | :--- | :--- |
| **ア** | あ | a | Bunyi "a" — **アイス** (*aisu* = es / es krim) |
| **イ** | い | i | Bunyi "i" — **インドネシア** (*Indoneshia* = Indonesia) |
| **ウ** | う | u | Bunyi "u" bibir rileks — **ウール** (*uuru* = wol) |
| **エ** | え | e | Bunyi "e" (*ekor*) — **エアコン** (*eakon* = AC) |
| **オ** | お | o | Bunyi "o" — **オレンジ** (*orenji* = jeruk) |

## Trik Mengingat Bentuk Huruf
- **ア (a):** Berbentuk seperti kapak (*axe*) yang mengarah ke kiri.
- **イ (i):** Terlihat seperti huruf "i" atau tiang yang sedikit miring (2 goresan).
- **ウ (u):** Berbentuk seperti atap dengan satu garis pendek di atasnya (nanti bandingkan dengan ワ yang tidak punya garis pendek di atas).
- **エ (e):** Mirip huruf kapital **I** atau pintu lift (*elevator*)!
- **オ (o):** Mirip salib dengan tambahan kaki miring ke kiri bawah (seperti orang berlari).

## Tanda Vokal Panjang Katakana (ー)
Dalam Katakana, bunyi vokal panjang tidak ditulis dengan menambah huruf vokal seperti Hiragana, melainkan menggunakan tanda garis lurus **「ー」** (*chouonpu*), contohnya **エア** (*ea*) vs **エー** (*ee*).', 'Hati-hati dengan huruf 「エ」 (e): karena bentuknya mirip huruf Latin kapital "I", pemula sering salah membacanya sebagai "i"! Ingat saja: 「エ」 = Elevator = "e".', '[{"speaker":"A (Budi)","jp":"アイス、すき ですか？","reading":"アイス、すき ですか？","id":"Apakah kamu suka es krim?"},{"speaker":"B (Sato)","jp":"はい！オレンジ の アイス が すき です。","reading":"はい！オレンジ の アイス が すき です。","id":"Ya! Saya suka es krim jeruk."}]'::jsonb, 'belajar katakana vokal a i u e o cara hafal cepat bahasa indonesia'),
('5e7c9cab-6c52-51a7-86ee-58bf098de473', '51e2197f-24b2-439f-a694-ed0463366845', 'Mempelajari 5 huruf Katakana baris K (カ, キ, ク, ケ, コ) yang sangat sering muncul pada kosakata serapan seperti kamera, kue, dan kopi.', '## Mengenal Katakana Baris K (カ行)
Kabar baik! Beberapa huruf pada baris K Katakana bentuknya **sangat mirip dengan Hiragana-nya**, terutama **カ (か)** dan **キ (き)**, sehingga jauh lebih mudah dihafal.

## Tabel Huruf & Pelafalan
| Katakana | Hiragana | Romaji | Contoh Kata Serapan |
| :--- | :--- | :--- | :--- |
| **カ** | か | ka | **カメラ** (*kamera* = kamera) |
| **キ** | き | ki | **キロ** (*kiro* = kilo / kilometer) |
| **ク** | く | ku | **クラス** (*kurasu* = kelas) |
| **ケ** | け | ke | **ケーキ** (*keeki* = kue / cake) |
| **コ** | こ | ko | **コーヒー** (*koohii* = kopi) |

## Perbandingan Bentuk Huruf yang Mirip
- **カ (ka) vs か:** Sama persis dengan Hiragana **か**, hanya sudutnya tajam dan **tanpa titik** di kanan atas.
- **キ (ki) vs き:** Seperti bagian atas Hiragana **き** (dua garis melintang + satu garis miring) tanpa lengkungan bawah.
- **ク (ku) vs ケ (ke):** Keduanya mirip! Bedanya: **ク** hanya terdiri dari 2 goresan (seperti angka 7 dengan garis pendek di kiri), sedangkan **ケ** memiliki 3 goresan dan terlihat seperti huruf **K** yang miring.
- **コ (ko):** Berbentuk kotak terbuka ke sebelah kiri (2 goresan), sangat mudah diingat sebagai "**ko**-tak" atau "**ko**-ner" (*corner*).

## Latihan Membaca Kata Serapan
- **カー** (*kaa*) — mobil (*car*)
- **ケーキ** (*keeki*) — kue (*cake*)
- **ココア** (*kokoa*) — cokelat panas (*cocoa*)
- **キウイ** (*kiui*) — buah kiwi
- **イカ** (*ika*) — cumi-cumi', 'Pemula sering tertukar antara 「ク」 (ku) dan 「ケ」 (ke) saat membaca cepat. Perhatikan garis horizontal atasnya: pada 「ケ」, garis atasnya melewati garis miring kiri (membentuk huruf K), sedangkan 「ク」 tidak melewatinya.', '[{"speaker":"A (Budi)","jp":"ケーキ と ココア、どちら が いい？","reading":"ケーキ と ココア、どちら が いい？","id":"Kue atau cokelat panas, mana yang kamu mau?"},{"speaker":"B (Sato)","jp":"ケーキ が いい です！","reading":"ケーキ が いい です！","id":"Saya mau kue!"}]'::jsonb, 'belajar katakana baris K ka ki ku ke ko bahasa indonesia'),
('f77b890a-de15-5eec-a98f-0b44fda055c3', 'ea54d1e8-9b86-4361-a58c-ae34f1add7c2', 'Mempelajari 5 huruf Katakana baris S (サ, シ, ス, セ, ソ) dan memahami arah goresan penting pada 「シ」 (shi) dan 「ソ」 (so).', '## Mengenal Katakana Baris S (サ行)
Baris S Katakana adalah salah satu materi yang paling wajib diperhatikan detail goresannya, karena huruf **シ (shi)** dan **ソ (so)** merupakan pasangan paling terkenal yang sering tertukar dengan **ツ (tsu)** dan **ン (n)**.

## Tabel Huruf & Pelafalan
| Katakana | Hiragana | Romaji | Contoh Kata Serapan |
| :--- | :--- | :--- | :--- |
| **サ** | さ | sa | **サラダ** (*sarada* = salad) |
| **シ** | し | shi | **シャツ** (*shatsu* = kemeja) |
| **ス** | す | su | **スポーツ** (*supootsu* = olahraga) |
| **セ** | せ | se | **セーター** (*seetaa* = sweter) |
| **ソ** | そ | so | **ソース** (*soosu* = saus) |

## Rahasia Membedakan シ (shi) & ソ (so)
- **シ (shi):** Memiliki **2 titik kecil yang berjajar ke bawah (vertikal)** di sisi kiri, dan garis panjangnya ditarik **naik dari kiri bawah ke kanan atas** (mirip wajah tersenyum yang melihat ke kanan).
- **ソ (so):** Memiliki **1 titik pendek di kiri atas** dan garis panjangnya ditarik **turun dari kanan atas ke kiri bawah**.
- **セ (se):** Sangat mirip dengan Hiragana **せ** versi kaku dan lebih ringkas (2 goresan).
- **サ (sa):** Punya 1 garis horizontal dan 2 garis vertikal (kiri pendek, kanan panjang melengkung ke kiri).

## Latihan Membaca Kata Serapan
- **アイス** (*aisu*) — es / es krim
- **ソース** (*soosu*) — saus
- **スキー** (*sukii*) — ski
- **サイズ** (*saizu*) — ukuran (*size*)
- **ケース** (*keesu*) — kotak / wadah (*case*)', 'Biasakan melatih arah tarikan pena saat menulis 「シ」 (garis panjang naik dari bawah ke atas) dan 「ソ」 (garis panjang turun dari atas ke bawah). Arah goresan inilah yang akan menyelamatkan Anda saat bertemu 「ツ」 dan 「ン」 di pelajaran berikutnya!', '[{"speaker":"A (Budi)","jp":"スキー が すき ですか？","reading":"スキー が すき ですか？","id":"Apakah kamu suka bermain ski?"},{"speaker":"B (Sato)","jp":"はい、スポーツ が すき です！","reading":"はい、スポーツ が すき です！","id":"Ya, saya suka olahraga!"}]'::jsonb, 'belajar katakana baris S sa shi su se so cara bedakan shi dan tsu bahasa indonesia'),
('a563afa3-312d-5cf7-8584-416fbf94f144', '70dde6ac-9439-4147-a82f-dcc341eeb3df', 'Menguasai 5 huruf Katakana baris T (タ, チ, ツ, テ, ト) serta membedakan secara tuntas pasangan kembar terkenal 「ツ」 (tsu) vs 「シ」 (shi).', '## Mengenal Katakana Baris T (タ行)
Pada baris T Katakana, bunyinya sama dengan Hiragana baris T (**ta, chi, tsu, te, to**). Selain itu, versi kecil dari **ツ** yaitu **ッ** digunakan dalam Katakana untuk menggandakan konsonan (contoh: チケット = *chiketto* = tiket).

## Tabel Huruf & Pelafalan
| Katakana | Hiragana | Romaji | Contoh Kata Serapan |
| :--- | :--- | :--- | :--- |
| **タ** | た | ta | **タクシー** (*takushii* = taksi) |
| **チ** | ち | chi | **チーズ** (*chiizu* = keju) |
| **ツ** | つ | tsu | **ツアー** (*tsuaa* = tur / wisata) |
| **テ** | て | te | **テスト** (*tesuto* = tes / ujian) |
| **ト** | と | to | **トイレ** (*toire* = toilet) |

## Perbandingan Wajib: シ (shi) vs ツ (tsu)
Ini adalah perbandingan paling penting di seluruh Katakana:
- **シ (shi):** Dua titik pendeknya **tersusun dari atas ke bawah** (sejajar vertikal), dan garis panjangnya ditarik **ke atas** (seperti hiragana **し** yang ujungnya naik).
- **ツ (tsu):** Dua titik pendeknya **tersusun dari kiri ke kanan** (sejajar horizontal), dan garis panjangnya ditarik **turun dari atas ke bawah** (seperti hiragana **つ** yang melengkung turun).

## Perbandingan Lain di Baris T
- **タ (ta) vs ク (ku):** Bentuknya hampir sama, tetapi **タ** memiliki **satu garis pendek di bagian tengah**.
- **チ (chi):** Terlihat seperti karakter *cheerleader* atau angka 5 terbalik dengan topi datar di atas.
- **ト (to):** Paling mudah — garis tegak dengan satu cabang kecil ke kanan (seperti tiang *totem*).

## Latihan Membaca Kata Serapan
- **テスト** (*tesuto*) — tes / ujian
- **タクシー** (*takushii*) — taksi
- **チケット** (*chiketto*) — tiket
- **トマト** (*tomato*) — tomat
- **カット** (*katto*) — potong (*cut*)', 'Trik visual cepat untuk 「シ」 vs 「ツ」: bayangkan dua titiknya sebagai mata. 「シ」 (shi) matanya bertumpuk ke bawah dan melihat ke kanan atas; 「ツ」 (tsu) matanya berjejer ke samping dan melihat ke kiri bawah!', '[{"speaker":"A (Budi)","jp":"あした、テスト ですか？","reading":"あした、テスト ですか？","id":"Apakah besok ada ujian?"},{"speaker":"B (Sato)","jp":"はい、あした タクシー で いきます。","reading":"はい、あした タクシー で いきます。","id":"Ya, besok saya pergi naik taksi."}]'::jsonb, 'belajar katakana baris T ta chi tsu te to perbedaan shi dan tsu bahasa indonesia'),
('15521e32-7bd7-5822-bcca-eb64e4c37ce2', 'b27f6a01-8973-4670-aa45-0870c365d446', 'Mempelajari 5 huruf Katakana baris N (ナ, ニ, ヌ, ネ, ノ) yang bentuknya ringkas dan sering muncul di kata-kata seperti pisau, dasi, dan buku catatan.', '## Mengenal Katakana Baris N (ナ行)
Huruf-huruf pada baris N Katakana umumnya memiliki goresan yang sangat sederhana, seperti **ニ** (hanya 2 garis horizontal) dan **ノ** (hanya 1 garis miring). Meski sederhana, perhatikan kemiripan beberapa hurufnya dengan baris lain.

## Tabel Huruf & Pelafalan
| Katakana | Hiragana | Romaji | Contoh Kata Serapan |
| :--- | :--- | :--- | :--- |
| **ナ** | な | na | **ナイフ** (*naifu* = pisau) |
| **ニ** | に | ni | **ニュース** (*nyuusu* = berita) |
| **ヌ** | ぬ | nu | **ヌードル** (*nuudoru* = mi / noodle) |
| **ネ** | ね | ne | **ネクタイ** (*nekutai* = dasi) |
| **ノ** | の | no | **ノート** (*nooto* = buku catatan) |

## Trik Mengingat Bentuk Huruf
- **ナ (na):** Seperti salib melengkung ke kiri (2 goresan), mirip bagian kiri atas Hiragana **な**.
- **ニ (ni):** Dua garis horizontal (atas lebih pendek dari bawah) — sama persis dengan Kanji angka dua (**二** = *ni*).
- **ヌ (nu):** Seperti huruf **ス (su)** tetapi garis miring keduanya **menembus menyilang** ke atas.
- **ネ (ne):** Huruf yang agak rumit di baris ini (4 goresan), bayangkan seperti gantungan dasi (**ネ**クタイ) atau sarang (*nest*).
- **ノ (no):** Hanya satu garis miring melengkung ke kiri bawah — seperti garis miring tanda larangan "No!".

## Latihan Membaca Kata Serapan
- **ノート** (*nooto*) — buku catatan (*notebook*)
- **ネクタイ** (*nekutai*) — dasi (*necktie*)
- **テニス** (*tenisu*) — tenis
- **カヌー** (*kanuu*) — kano
- **ツナ** (*tsuna*) — ikan tuna', 'Hati-hati membedakan 「ヌ」 (nu) dan 「ス」 (su): pada 「ス」, goresan kedua hanya menyentuh bagian tengah lalu turun ke kanan bawah, sedangkan pada 「ヌ」 goresan keduanya menyilang menembus garis miring utama.', '[{"speaker":"A (Budi)","jp":"これ、いい ノート ですね！","reading":"これ、いい ノート ですね！","id":"Ini buku catatan yang bagus ya!"},{"speaker":"B (Sato)","jp":"ありがとう！テニス の ノート です。","reading":"ありがとう！テニス の ノート です。","id":"Terima kasih! Ini buku catatan tenis."}]'::jsonb, 'belajar katakana baris N na ni nu ne no bahasa indonesia'),
('50867553-707e-52a8-9e3f-5305a7cea8f0', 'd136e586-49b3-4a6c-aa9a-cb89a315a57b', 'Mempelajari 5 huruf Katakana baris H (ハ, ヒ, フ, ヘ, ホ) termasuk 「ヘ」 yang bentuknya identik dengan Hiragana serta 「フ」 yang sering dipakai untuk bunyi serapan F.', '## Mengenal Katakana Baris H (ハ行)
Baris H Katakana sangat berguna karena huruf **フ (fu)** juga akan menjadi dasar untuk membentuk bunyi serapan *fa, fi, fe, fo* di Unit 4 nanti. Selain itu, huruf **ヘ** bentuknya hampir identik dengan Hiragana **へ**.

## Tabel Huruf & Pelafalan
| Katakana | Hiragana | Romaji | Contoh Kata Serapan |
| :--- | :--- | :--- | :--- |
| **ハ** | は | ha | **ハンバーガー** (*hanbaagaa* = burger) |
| **ヒ** | ひ | hi | **ヒント** (*hinto* = petunjuk / hint) |
| **フ** | ふ | fu | **フォーク** (*fooku* = garpu) |
| **ヘ** | へ | he | **ヘリコプター** (*herikoputaa* = helikopter) |
| **ホ** | ほ | ho | **ホテル** (*hoteru* = hotel) |

## Trik Mengingat & Membedakan Bentuk Huruf
- **ハ (ha):** Dua garis miring membuka ke bawah seperti atap rumah (*house*) atau kanji angka 8 (**八**).
- **ヒ (hi):** Seperti orang membungkuk atau huruf "h" terbalik (2 goresan).
- **フ (fu):** Hanya 1 goresan berbentuk sudut siku melengkung — mirip sudut atas huruf **ク (ku)** tanpa garis kiri.
- **ヘ (he):** Hampir 100% sama dengan Hiragana **へ**, hanya sudut puncaknya dibuat sedikit lebih tajam.
- **ホ (ho):** Mirip **オ (o)**? Jangan tertukar! **ホ** memiliki garis tegak di tengah dan **dua titik simetris** di kiri dan kanan bawah (seperti pohon cemara / *holly*).

## Latihan Membaca Kata Serapan
- **コーヒー** (*koohii*) — kopi
- **ナイフ** (*naifu*) — pisau
- **ホテル** (*hoteru*) — hotel
- **ヒント** (*hinto*) — petunjuk (*hint*)
- **ハウス** (*hausu*) — rumah (*house*)', 'Perhatikan agar tidak tertukar antara 「ホ」 (ho) dan 「オ」 (o): 「ホ」 simetris dengan dua garis pendek di kiri dan kanan bawah, sedangkan 「オ」 hanya punya satu garis miring panjang ke kiri bawah tanpa titik di kanan.', '[{"speaker":"A (Budi)","jp":"ホテル で コーヒー を のみますか？","reading":"ホテル で コーヒー を のみますか？","id":"Mau minum kopi di hotel?"},{"speaker":"B (Sato)","jp":"はい！ナイフ と フォーク も あります。","reading":"はい！ナイフ と フォーク も あります。","id":"Ya! Pisau dan garpu juga ada."}]'::jsonb, 'belajar katakana baris H ha hi fu he ho bahasa indonesia'),
('9d5adc2b-8a3c-57f7-881e-e583fceee407', '65889ae4-09f7-44b6-a016-8176d006006c', 'Menguasai 5 huruf Katakana baris M (マ, ミ, ム, メ, モ) serta membedakan bentuk mirip seperti 「マ」 vs 「ム」 dan 「メ」 vs 「ナ」.', '## Mengenal Katakana Baris M (マ行)
Baris M Katakana memiliki bentuk yang tegas dan mudah dijumpai di menu kafe, musik, maupun teknologi (seperti *maiku* = mikrofon, *miruku* = susu, *menyuu* = menu).

## Tabel Huruf & Pelafalan
| Katakana | Hiragana | Romaji | Contoh Kata Serapan |
| :--- | :--- | :--- | :--- |
| **マ** | ま | ma | **マイク** (*maiku* = mikrofon) |
| **ミ** | み | mi | **ミルク** (*miruku* = susu) |
| **ム** | む | mu | **ゲーム** (*geemu* = gim / game) |
| **メ** | め | me | **メニュー** (*menyuu* = menu) |
| **モ** | も | mo | **モデル** (*moderu* = model) |

## Perbandingan Huruf yang Sering Tertukar
- **マ (ma) vs ム (mu):** **マ** membuka ke bawah dengan satu garis miring pendek di ujung bawah, sedangkan **ム** berbentuk seperti segitiga kecil (ujung lancip di atas, alas di bawah).
- **ミ (mi):** Sangat mudah diingat — 3 garis miring sejajar ke kanan bawah (seperti angka 3 / tiga kumis kucing).
- **メ (me) vs ナ (na):** Keduanya berbentuk silang! Bedanya: **メ** adalah silang miring (seperti huruf **X**), sedangkan **ナ** adalah silang tegak lurus (horizontal + vertikal).
- **モ (mo):** Sangat mirip Hiragana **も**, tetapi lebih kaku dengan sudut siku dan tanpa lengkungan naik di kanan.

## Latihan Membaca Kata Serapan
- **メモ** (*memo*) — catatan (*memo*)
- **トマト** (*tomato*) — tomat
- **マイク** (*maiku*) — mikrofon (*mic*)
- **ミルク** (*miruku*) — susu (*milk*)
- **チーム** (*chiimu*) — tim (*team*)', 'Huruf 「メ」 (me) dan 「ナ」 (na) sering tertukar saat baru belajar. Ingat arah goresannya: 「メ」 berbentuk seperti tanda silang miring (X), sedangkan 「ナ」 punya garis mendatar lurus di atasnya (+).', '[{"speaker":"A (Budi)","jp":"ミルク と コーヒー、ください。","reading":"ミルク と コーヒー、ください。","id":"Tolong susu dan kopi."},{"speaker":"B (Sato)","jp":"はい！メニュー も どうぞ。","reading":"はい！メニュー も どうぞ。","id":"Baik! Ini menunya, silakan."}]'::jsonb, 'belajar katakana baris M ma mi mu me mo bahasa indonesia'),
('45b0ad9f-afc8-5b83-8926-78a3b92479f6', '3219cb6f-c491-497b-a0a9-4dfbb78c630b', 'Menuntaskan 46 huruf Katakana dasar dengan mempelajari baris Y (ヤ〜ヨ), baris R (ラ〜ロ), serta ワ, ヲ, dan ン, termasuk cara membedakan 「ン」 vs 「ソ」.', '## Mengenal Baris Y, R, W, dan N Katakana
Selamat! Dengan menyelesaikan pelajaran ini, Anda telah mempelajari seluruh **46 huruf Katakana dasar**. Perhatian khusus perlu diberikan pada huruf **ン (n)** yang sering tertukar dengan **ソ (so)**, serta **ワ (wa)** yang mirip **ウ (u)**.

## Tabel Huruf & Pelafalan
| Katakana | Hiragana | Romaji | Contoh Kata Serapan |
| :--- | :--- | :--- | :--- |
| **ヤ** | や | ya | **タイヤ** (*taiya* = ban) |
| **ユ** | ゆ | yu | **ユニーク** (*yuniiku* = unik) |
| **ヨ** | よ | yo | **ヨーロッパ** (*Yooroppa* = Eropa) |
| **ラ** | ら | ra | **ラジオ** (*rajio* = radio) |
| **リ** | り | ri | **リモコン** (*rimokon* = remote control) |
| **ル** | る | ru | **ルール** (*ruuru* = aturan / rule) |
| **レ** | れ | re | **レストラン** (*resutoran* = restoran) |
| **ロ** | ろ | ro | **ロボット** (*robotto* = robot) |
| **ワ** | わ | wa | **ワイン** (*wain* = anggur / wine) |
| **ヲ** | を | wo (o) | Sangat jarang dipakai dalam Katakana modern |
| **ン** | ん | n | **レストラン** (*resutoran* = restoran) |

## Perbandingan Huruf Kembar Wajib Hafal
1. **ン (n) vs ソ (so):** Sama seperti pasangan シ vs ツ!
   - **ン (n):** Garis panjangnya ditarik **naik dari kiri bawah ke kanan atas** (seperti シ).
   - **ソ (so):** Garis panjangnya ditarik **turun dari kanan atas ke kiri bawah** (seperti ツ).
2. **ワ (wa) vs ウ (u) vs フ (fu):**
   - **フ (fu):** Hanya 1 goresan melengkung.
   - **ワ (wa):** Seperti フ ditambah 1 garis tegak di sebelah kiri.
   - **ウ (u):** Seperti ワ ditambah 1 garis pendek di atas kepala.
3. **コ (ko) vs ユ (yu) vs ヨ (yo):**
   - **コ (ko):** 2 garis horizontal, terbuka ke kiri.
   - **ユ (yu):** Garis bawahnya memanjang keluar ke kiri dan kanan.
   - **ヨ (yo):** 3 garis horizontal (mirip huruf E terbalik).

## Latihan Membaca Kata Serapan
- **カメラ** (*kamera*) — kamera
- **トイレ** (*toire*) — toilet
- **レストラン** (*resutoran*) — restoran
- **ホテル** (*hoteru*) — hotel
- **インドネシア** (*Indoneshia*) — Indonesia', 'Pasangan 「ン」 (n) dan 「ソ」 (so) adalah tantangan terbesar Katakana. Gunakan patokan garis mendatar: pada 「ン」, titik kirinya lebih mendatar dan garis panjangnya naik melandai ke kanan atas; pada 「ソ」, titiknya lebih tegak dan garis panjangnya turun curam.', '[{"speaker":"A (Budi)","jp":"レストラン、どこ ですか？","reading":"レストラン、どこ ですか？","id":"Restorannya di mana?"},{"speaker":"B (Sato)","jp":"ホテル の となり です。","reading":"ホテル の となり です。","id":"Di sebelah hotel."}]'::jsonb, 'belajar katakana baris Y R W N perbedaan so dan n bahasa indonesia'),
('4ceb2cf9-84d6-5121-8fd0-7a03efb9819d', '2d6a11de-4e17-4caa-a3d1-fd05f8425aa7', 'Menguasai 20 huruf Dakuten Katakana (baris G, Z, D, dan B) yang digunakan secara luas pada kata serapan bahasa Inggris dan internasional.', '## Dakuten Katakana (ガ・ザ・ダ・バ行)
Sama persis dengan Hiragana, menambahkan tanda **dakuten (゛)** di kanan atas Katakana dasar mengubah:
- **K → G** (カ〜コ → **ガ ギ グ ゲ ゴ**)
- **S → Z** (サ〜ソ → **ザ ジ ズ ゼ ゾ**)
- **T → D** (タ〜ト → **ダ ヂ ヅ デ ド**)
- **H → B** (ハ〜ホ → **バ ビ ブ ベ ボ**)

## Tabel Lengkap 20 Huruf Dakuten Katakana
| Baris | Huruf & Romaji | Contoh Kata Serapan |
| :--- | :--- | :--- |
| **G** | **ガ**(ga) **ギ**(gi) **グ**(gu) **ゲ**(ge) **ゴ**(go) | **ギター** (*gitaa* = gitar), **ゲーム** (*geemu* = game), **ガラス** (*garasu* = kaca) |
| **Z** | **ザ**(za) **ジ**(ji) **ズ**(zu) **ゼ**(ze) **ゾ**(zo) | **ジュース** (*juusu* = jus), **ズボン** (*zubon* = celana), **ゼロ** (*zero* = nol) |
| **D** | **ダ**(da) **ヂ**(ji/di) **ヅ**(zu/du) **デ**(de) **ド**(do) | **ダンス** (*dansu* = tari), **データ** (*deeta* = data), **ドア** (*doa* = pintu) |
| **B** | **バ**(ba) **ビ**(bi) **ブ**(bu) **ベ**(be) **ボ**(bo) | **バス** (*basu* = bus), **ビル** (*biru* = gedung), **ベッド** (*beddo* = tempat tidur) |

## Poin Penting Pemakaian Katakana Dakuten
- **ジ (ji) dan ズ (zu) jauh lebih sering dipakai** daripada **ヂ** dan **ヅ**. Untuk bunyi "di" dan "du" pada kata asing, bahasa Jepang modern tidak memakai ヂ/ヅ melainkan **ディ (di)** dan **ドゥ (du)** (akan dipelajari di Lesson 3).
- **Bunyi huruf akhir bahasa Inggris:** Karena suku kata Jepang selalu berakhir vokal (kecuali ン), kata bahasa Inggris yang berakhir konsonan biasanya ditambah vokal **-u** atau **-o**:
  - *bus* → **バス** (*basu*)
  - *bed* → **ベッド** (*beddo*)
  - *table* → **テーブル** (*teeburu*)

## Latihan Membaca Kata Serapan
- **ハンバーガー** (*hanbaagaa*) — hamburger
- **サラダ** (*sarada*) — salad
- **チーズ** (*chiizu*) — keju
- **テーブル** (*teeburu*) — meja
- **ボタン** (*botan*) — tombol / kancing', 'Perhatikan perbedaan bunyi pendek dan panjang pada kata serapan Katakana: 「ビル」 (biru = gedung / building) berbeda artinya dengan 「ビール」 (biiru = bir / beer)! Jangan pernah melewatkan tanda garis panjang 「ー」 saat membaca.', '[{"speaker":"A (Budi)","jp":"ジュース を のみますか？","reading":"ジュース を のみますか？","id":"Mau minum jus?"},{"speaker":"B (Sato)","jp":"はい！テーブル の うえ に おいてください。","reading":"はい！テーブル の うえ に おいてください。","id":"Ya! Tolong letakkan di atas meja."}]'::jsonb, 'belajar katakana dakuten ga za da ba kata serapan bahasa indonesia'),
('c81b4b59-57b0-5171-a5b0-0c55d13687a8', 'f86df5b1-9efc-43ae-a132-2c597060e254', 'Mempelajari 5 huruf Handakuten Katakana baris P (パ, ピ, プ, ペ, ポ) yang sangat produktif dalam kata serapan seperti laptop, piano, dan pena.', '## Mengenal Handakuten Katakana (パ行)
Sama seperti pada Hiragana, menambahkan tanda lingkaran kecil **handakuten (゜)** di kanan atas baris H Katakana (**ハ ヒ フ ヘ ホ**) mengubah bunyinya menjadi **P** (**パ ピ プ ペ ポ**). Baris P sangat sering muncul dalam kosakata modern dan teknologi di Jepang.

## Tabel Huruf & Pelafalan
| Dasar | Handakuten | Romaji | Contoh Kata Serapan |
| :--- | :--- | :--- | :--- |
| ハ | **パ** | pa | **パソコン** (*pasokon* = komputer/laptop) |
| ヒ | **ピ** | pi | **ピアノ** (*piano* = piano) |
| フ | **プ** | pu | **プレゼント** (*purezento* = hadiah / kado) |
| ヘ | **ペ** | pe | **ペン** (*pen* = pulpen / pena) |
| ホ | **ポ** | po | **ポケット** (*poketto* = saku / kantong) |

## Perbandingan Baris H, B, dan P dalam Katakana
Pastikan mata Anda peka melihat perbedaan tanda kecil di kanan atas:
- **ハ / バ / パ** (*ha / ba / pa*)
- **ヒ / ビ / ピ** (*hi / bi / pi*)
- **フ / ブ / プ** (*fu / bu / pu*)
- **ヘ / ベ / ペ** (*he / be / pe*)
- **ホ / ボ / ポ** (*ho / bo / po*)

## Latihan Membaca Kata Serapan
- **パン** (*pan*) — roti
- **ペン** (*pen*) — pulpen
- **スポーツ** (*supootsu*) — olahraga
- **パソコン** (*pasokon*) — komputer pribadi (*personal computer*)
- **スーパー** (*suupaa*) — supermarket', 'Banyak kata serapan Katakana yang merupakan singkatan dari bahasa Inggris, seperti 「パソコン」 (pa-so-kon dari *personal computer*) atau 「スーパー」 (suupaa dari *supermarket*). Jangan lupa bedakan 「ペン」 (pen) dengan 「パン」 (roti) yang hanya berbeda di huruf pertamanya.', '[{"speaker":"A (Budi)","jp":"これ、プレゼント です！","reading":"これ、プレゼント です！","id":"Ini hadiah untukmu!"},{"speaker":"B (Sato)","jp":"わあ、ペン ですか？ありがとう！","reading":"わあ、ペン ですか？ありがとう！","id":"Wah, pulpen ya? Terima kasih!"}]'::jsonb, 'belajar katakana handakuten pa pi pu pe po bahasa indonesia'),
('7dbbb797-cc02-581e-9d6a-2a5e46a7a8f2', '54508386-9baf-4ca3-a58b-595942999bd9', 'Mempelajari bunyi gabung Yōon Katakana (キャ, シャ, チャ) dan kombinasi bunyi serapan khusus (ティ, ディ, ファ〜フォ, ヴァ) untuk menulis bunyi asing yang tidak ada di Hiragana.', '## Katakana Yōon & Bunyi Serapan Khusus
Selain memiliki **Yōon** standar yang sama seperti Hiragana (menggunakan **ャ, ュ, ョ kecil**), Katakana juga memiliki **kombinasi bunyi khusus** menggunakan vokal kecil (**ァ, ィ, ゥ, ェ, ォ**). Tujuannya adalah meniru bunyi bahasa asing yang tidak ada dalam bahasa Jepang asli, seperti **ti, di, fa, fi, fe, fo, va**.

## Tabel 1: Katakana Yōon Standar
| Huruf | Romaji | Contoh Kata Serapan |
| :--- | :--- | :--- |
| **キャ / キュ / キョ** | kya / kyu / kyo | **キャンプ** (*kyanpu* = berkemah), **キュート** (*kyuuto* = imut) |
| **シャ / シュ / ショ** | sha / shu / sho | **シャツ** (*shatsu* = kemeja), **ショップ** (*shoppu* = toko) |
| **チャ / チュ / チョ** | cha / chu / cho | **チャンス** (*chansu* = kesempatan), **チョコ** (*choko* = cokelat) |

## Tabel 2: Bunyi Serapan Khusus (Vokal Kecil ァ ィ ェ ォ)
| Huruf | Romaji | Cara Pembentukan | Contoh Kata Serapan |
| :--- | :--- | :--- | :--- |
| **ティ** | ti | テ (te) + ィ kecil | **パーティー** (*paatii* = pesta) |
| **ディ** | di | デ (de) + ィ kecil | **ディナー** (*dinaa* = makan malam) |
| **ファ** | fa | フ (fu) + ァ kecil | **ファイル** (*fairu* = berkas / file) |
| **フィ** | fi | フ (fu) + ィ kecil | **オフィス** (*ofisu* = kantor) |
| **フェ** | fe | フ (fu) + ェ kecil | **カフェ** (*kafe* = kafe) |
| **フォ** | fo | フ (fu) + ォ kecil | **フォーク** (*fooku* = garpu) |
| **ヴァ** | va | ウ + ゛(vu) + ァ kecil | **ヴァイオリン** (*vaiorin* = biola) |

## Poin Penting Pelafalan
- **ティ (ti) dan ディ (di):** Karena チ dibaca *chi* dan ヂ dibaca *ji*, orang Jepang memakai **ティ** dan **ディ** agar bunyi *party* (パーティー) dan *dinner* (ディナー) terdengar mendekati aslinya.
- **ファ・フィ・フェ・フォ:** Semua dibentuk dari **フ (fu)** + vokal kecil, dan diucapkan dengan hembusan lembut "f".
- **ヴァ (va):** Dibentuk dari **ヴ** (ウ + dakuten). Dalam percakapan sehari-hari, banyak penutur Jepang juga melafalkannya mirip **バ (ba)** (contoh: バイオリン / ヴァイオリン).

## Latihan Membaca Kata Serapan
- **カフェ** (*kafe*) — kafe
- **オフィス** (*ofisu*) — kantor
- **パーティー** (*paatii*) — pesta
- **チョコレート** (*chokoreeto*) — cokelat
- **シャツ** (*shatsu*) — kemeja', 'Saat mengetik bunyi serapan khusus ini di keyboard Jepang, ketikkan romaji khususnya secara langsung: "thi" untuk 「ティ」, "dhi" untuk 「ディ」, "fa/fi/fe/fo" untuk 「ファ/フィ/フェ/フォ」, dan "va" untuk 「ヴァ」. Ingat selalu bahwa gabungan ini dibaca menyatu dalam 1 ketukan, bukan dipisah.', '[{"speaker":"A (Budi)","jp":"カフェ で チョコ を たべましょう！","reading":"カフェ で チョコ を たべましょう！","id":"Ayo makan cokelat di kafe!"},{"speaker":"B (Sato)","jp":"いいですね！そのあと パーティー です。","reading":"いいですね！そのあと パーティー です。","id":"Ide bagus! Setelah itu ada pesta."}]'::jsonb, 'belajar katakana yoon dan bunyi khusus ti di fa fi fe fo va bahasa indonesia')
on conflict (lesson_id) do update set summary = excluded.summary, content_md = excluded.content_md, tips = excluded.tips, mini_dialogue = excluded.mini_dialogue, youtube_query = excluded.youtube_query, updated_at = now();

commit;
