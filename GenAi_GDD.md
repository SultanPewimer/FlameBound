# Mini Game Design Document: Flamebound — Ritual of the Last Light

## 1. Executive Summary

- **Genre:**  
  2D Top-Down Action Puzzle / Arena Survival

- **Target Audiens:**  
  Pemain remaja hingga dewasa yang menyukai game indie dengan mekanik sederhana, tantangan arena, puzzle pola, serta cerita dark fantasy ringan.

- **High Concept:**  
  Pemain mengendalikan seorang penjaga api bernama **Kael**, yang harus menyelesaikan ritual kuno dengan membawa lilin-lilin dari tepi arena menuju titik ritual di tengah arena.

  Setiap level memiliki pola ritual berbeda yang harus dibentuk menggunakan lilin.

  Masalahnya, ketika ritual dimulai, makhluk kegelapan bernama **The Hollow** akan muncul dan berusaha menghentikan pemain.

  Pemain harus memilih kapan harus bertarung dan kapan harus membawa api.

  Saat membawa lilin, pemain tidak dapat menyerang. Namun cahaya lilin membuat makhluk kegelapan takut sehingga kecepatan mereka berkurang.

  Jika pemain terkena serangan ketika membawa lilin, api lilin akan padam dan pemain kehilangan HP. Lilin tersebut harus dinyalakan kembali atau diambil ulang sebelum ritual dapat diselesaikan.

- **Unique Selling Point (USP):**  
  Sistem gameplay yang menggabungkan **combat dan objective-based puzzle** melalui mekanik lilin.

  Lilin memiliki dua fungsi sekaligus:

  1. Sebagai objektif utama untuk menyelesaikan level.
  2. Sebagai alat pertahanan yang memperlambat musuh.

  Pemain tidak dapat menyerang ketika membawa lilin, sehingga pemain harus terus menentukan pilihan antara:

  **melawan musuh** atau **melanjutkan ritual**.

---

## 2. Gameplay & Mechanics

- **Core Loop:**

  Core gameplay setiap level adalah:

  **Masuk Arena → Identifikasi Pola Ritual → Lawan Musuh → Ambil Lilin → Bawa Lilin ke Tengah Arena → Tempatkan pada Pola → Bertahan dari Musuh → Lengkapi Semua Lilin → Aktifkan Ritual → Level Selesai**

  Secara sederhana:

  ```text
  Mulai Level
       ↓
  Lihat Pola Ritual
       ↓
  Musuh Mulai Muncul
       ↓
  ┌─────────────────────┐
  │                     │
  │   Lawan Musuh       │
  │        ↓             │
  │   Ambil Lilin       │
  │        ↓             │
  │   Bawa ke Ritual    │
  │        ↓             │
  │   Tempatkan Lilin   │
  │        ↓             │
  │ Apakah pola selesai?│
  │    ↓            ↓    │
  │   Tidak          Ya  │
  │    └─────────────┘   │
  └──────────────────┬───┘
                     ↓
               Ritual Aktif
                     ↓
                Level Selesai
  ```

- **Player Verbs Utama:**

  Pemain dapat melakukan beberapa aksi utama:

  - **Move**  
    Bergerak ke empat atau delapan arah di dalam arena.

  - **Attack**  
    Menyerang musuh selama pemain tidak sedang membawa lilin.

  - **Pick Up Candle**  
    Mengambil lilin dari posisi tertentu di arena.

  - **Carry Candle**  
    Membawa lilin menuju area ritual.

  - **Place Candle**  
    Menempatkan lilin pada slot ritual.

  - **Dodge**  
    Menghindari serangan musuh.

  - **Use Ability**  
    Menggunakan kemampuan khusus yang diperoleh pada level tertentu.

  - **Interact**  
    Berinteraksi dengan altar, lilin, objek, atau elemen tertentu pada arena.

---

- **Rincian Mekanik:**

### A. Movement

Pemain dapat bergerak bebas dalam arena dengan perspektif top-down.

Kecepatan dasar pemain tetap sama saat tidak membawa lilin.

Ketika membawa lilin, kecepatan pemain dapat sedikit berkurang untuk meningkatkan risiko membawa objektif menuju altar.

---

### B. Candle System

Lilin merupakan mekanik utama permainan.

Pada awal level, beberapa lilin ditempatkan pada bagian luar arena.

Pemain harus membawa setiap lilin menuju area ritual di tengah arena.

Setiap lilin memiliki dua kondisi:

```text
Lit Candle
Lilin menyala dan dapat digunakan untuk ritual.

Extinguished Candle
Lilin mati dan tidak dapat digunakan sampai dinyalakan kembali.
```

Ketika pemain membawa lilin:

- Pemain tidak dapat menyerang.
- Pemain tetap dapat bergerak.
- Pemain tetap dapat melakukan dodge.
- Musuh di sekitar cahaya lilin bergerak lebih lambat.
- Beberapa jenis musuh tertentu bahkan dapat mundur atau menjaga jarak dari api.

Jika pemain terkena serangan ketika membawa lilin:

- Pemain kehilangan HP.
- Api lilin padam.
- Lilin jatuh ke tanah.
- Pemain harus mengambil atau menyalakan kembali lilin tersebut.

Hal ini membuat pemain harus mempertimbangkan jalur yang aman ketika membawa lilin.

---

### C. Ritual Pattern System

Di tengah setiap arena terdapat **Ritual Circle**.

Ritual Circle mempunyai beberapa slot lilin yang membentuk pola tertentu.

Contoh pola:

```text
Level 1

    O

O   X   O

    O
```

`O` = posisi lilin  
`X` = pusat ritual

Level berikutnya dapat memiliki pola yang lebih kompleks.

Contoh:

```text
Level 2

O       O

    X

O       O
```

atau:

```text
Level 3

    O
  O   O
O   X   O
  O   O
    O
```

Jumlah lilin dan kompleksitas pola bertambah seiring progres permainan.

Jika semua lilin ditempatkan pada posisi yang benar, Ritual Circle akan aktif dan mengakhiri level.

---

### D. Combat System

Pemain hanya dapat menyerang ketika **tidak membawa lilin**.

Hal ini menciptakan dua kondisi gameplay:

```text
Combat Mode
Pemain dapat menyerang tetapi musuh bergerak normal.

Candle Mode
Pemain tidak dapat menyerang tetapi musuh terkena efek Fear of Flame.
```

#### Level 1 — Bare Hands

Pada awal permainan Kael belum memiliki senjata.

Serangan yang tersedia:

- Punch
- Kick
- Dodge

Damage relatif kecil sehingga pemain lebih disarankan menghindari musuh daripada terus melawan.

---

### E. Weapon Progression

Setelah menyelesaikan ritual tertentu, pemain memperoleh senjata atau kemampuan baru.

Contoh progression:

**Level 1 — Bare Hands**

Kael hanya memiliki pukulan dasar.

**Level 2 — Ritual Dagger**

Pisau ritual dengan attack speed tinggi.

Kemampuan:

`Quick Slash`

---

**Level 3 — Ember Sword**

Pedang yang menyimpan sisa api ritual.

Kemampuan:

`Flame Slash`

Serangan memberikan damage area kecil.

---

**Level 4 — Chain of Cinders**

Rantai yang dapat menyerang musuh dari jarak menengah.

Kemampuan:

`Chain Pull`

Menarik musuh menuju pemain.

---

**Level 5 — Flamekeeper's Power**

Kael mulai mampu menggunakan kekuatan api tanpa senjata.

Kemampuan:

`Flame Burst`

Mendorong semua musuh di sekitar pemain.

---

### F. Enemy Fear System

Makhluk kegelapan memiliki sifat alami takut terhadap api.

Saat pemain membawa lilin, musuh yang berada dalam radius cahaya mendapatkan status:

**Fear of Flame**

Efeknya dapat berupa:

- Movement Speed berkurang.
- Attack Speed berkurang.
- Beberapa musuh tidak dapat mendekati pemain terlalu dekat.
- Musuh tertentu akan mundur sementara.

Namun pemain tidak dapat menyerang selama membawa lilin.

Mekanik ini membuat lilin menjadi perlindungan sekaligus kelemahan.

---

### G. Health System

Kael memiliki sejumlah HP.

Contoh:

```text
Kael HP

♥ ♥ ♥ ♥ ♥
```

Setiap serangan musuh mengurangi HP.

Pada level tertentu pemain dapat menemukan upgrade:

- Maximum HP
- Movement Speed
- Attack Damage
- Dodge Cooldown
- Candle Aura Radius

---

### H. Enemy Spawn

Musuh muncul secara bertahap selama ritual berlangsung.

Semakin banyak lilin yang berhasil diletakkan, semakin agresif musuh.

Contoh:

```text
0 Candle
Sedikit musuh.

2 Candle
Jumlah musuh bertambah.

4 Candle
Musuh lebih agresif.

Ritual hampir selesai
Final Wave muncul.
```

Dengan sistem ini, akhir setiap level menjadi bagian yang paling menegangkan.

---

- **Win / Lose Condition:**

### Win Condition

Pemain menang ketika:

1. Semua lilin yang dibutuhkan masih menyala.
2. Semua lilin ditempatkan pada posisi ritual yang benar.
3. Pola ritual telah lengkap.
4. Ritual berhasil diaktifkan.

Setelah ritual selesai, cahaya besar muncul dari altar dan menghancurkan atau mengusir semua makhluk kegelapan di dalam arena.

---

### Lose Condition

Pemain kalah ketika:

```text
HP Kael = 0
```

Jika pemain mati, level dimulai kembali.

Lilin yang mati bukan merupakan kondisi kalah langsung karena pemain masih dapat mencoba menyalakan atau membawa ulang lilin tersebut.

---

## 3. World & Entities

- **Latar Belakang Cerita:**

Dahulu dunia bernama **Eldoria** dilindungi oleh sebuah api suci bernama **The First Flame**.

Api tersebut dipercaya sebagai sumber cahaya yang menjaga batas antara dunia manusia dan dunia kegelapan.

Selama ratusan tahun, para penjaga yang dikenal sebagai **Flamekeepers** melakukan ritual untuk menjaga api tersebut tetap menyala.

Namun suatu malam terjadi peristiwa yang kemudian dikenal sebagai:

**The Night of Ashes.**

The First Flame tiba-tiba padam.

Tanpa cahaya yang melindungi dunia, makhluk dari kegelapan mulai muncul.

Makhluk-makhluk tersebut kemudian dikenal sebagai:

**The Hollow.**

Desa-desa perlahan menghilang dan wilayah manusia mulai tertutup oleh kabut hitam.

Sebelum seluruh Flamekeeper terbunuh, mereka membagi sisa api terakhir menjadi beberapa **Ritual Candles** dan menyembunyikannya pada altar-altar kuno.

Ada sebuah legenda yang mengatakan:

> Jika seluruh altar berhasil dinyalakan kembali, jalan menuju The First Flame akan terbuka.

Bertahun-tahun kemudian, seorang pemuda bernama **Kael Arden** menemukan sebuah lilin yang masih menyala di reruntuhan rumahnya.

Kael kemudian mengetahui bahwa ayahnya merupakan salah satu Flamekeeper terakhir.

Kael memutuskan mengikuti jejak yang ditinggalkan ayahnya dan menyalakan kembali altar-altar yang tersebar di dunia.

Namun semakin banyak altar yang ia aktifkan, semakin banyak The Hollow yang mencoba menghentikannya.

Perjalanan Kael perlahan mengungkap fakta bahwa padamnya The First Flame bukanlah sebuah kecelakaan.

Seseorang dengan sengaja memadamkannya.

Dan orang tersebut mungkin memiliki hubungan dengan keluarga Kael sendiri.

---

- **Profil Entitas & Karakter:**

### Kael Arden

**Role:** Protagonis

**Umur:** 19 tahun

**Deskripsi:**

Kael merupakan seorang pemuda dari sebuah desa kecil yang dihancurkan oleh The Hollow.

Ia bukan seorang prajurit dan pada awal permainan bahkan tidak memiliki senjata.

Satu-satunya peninggalan ayahnya adalah sebuah lambang Flamekeeper dan sebuah lilin yang tidak pernah benar-benar padam.

Kael awalnya hanya ingin mengetahui apa yang terjadi terhadap keluarganya.

Namun perjalanan tersebut perlahan menjadikannya penerus Flamekeeper.

**Kepribadian:**

- Pendiam.
- Penasaran.
- Berani tetapi tidak ceroboh.
- Memiliki rasa takut terhadap kegelapan meskipun akhirnya harus melawannya.

**Gameplay Role:**

Karakter utama yang dikendalikan pemain.

---

### Aldren Arden

**Role:** Ayah Kael / Mantan Flamekeeper

Keberadaan Aldren tidak diketahui ketika permainan dimulai.

Ia meninggalkan sejumlah pesan dan simbol tersembunyi pada altar.

Melalui pesan tersebut, Kael perlahan memahami sejarah sebenarnya dari Flamekeeper.

Aldren menjadi salah satu elemen utama misteri cerita.

---

### Lyra

**Role:** Spirit Guide

Lyra adalah roh kecil berbentuk api biru yang ditemukan Kael pada altar pertama.

Ia merupakan sisa energi dari Flamekeeper terdahulu.

Lyra membantu menjelaskan ritual dan memberikan petunjuk kepada pemain.

Dalam gameplay, Lyra dapat digunakan sebagai elemen tutorial sekaligus karakter pendamping.

---

### The Hollow

**Role:** Musuh utama

The Hollow merupakan makhluk yang muncul setelah The First Flame padam.

Tubuh mereka terbentuk dari bayangan dan abu.

Semua Hollow memiliki kelemahan alami terhadap api.

---

### Hollowling

**Enemy Type:** Basic Enemy

Musuh paling sederhana.

Karakteristik:

- Bergerak langsung menuju pemain.
- HP rendah.
- Damage rendah.
- Kecepatan cukup tinggi ketika pemain tidak membawa lilin.
- Melambat ketika masuk radius cahaya.

Hollowling menjadi musuh utama pada level awal.

---

### Ash Crawler

**Enemy Type:** Fast Enemy

Makhluk kecil yang bergerak dengan cepat.

Karakteristik:

- HP rendah.
- Movement Speed tinggi.
- Sering mencoba menyerang dari samping.
- Sangat takut terhadap api.

Saat pemain membawa lilin, Ash Crawler akan menjaga jarak dari cahaya.

---

### Hollow Brute

**Enemy Type:** Tank Enemy

Makhluk besar yang terbentuk dari kumpulan abu.

Karakteristik:

- HP tinggi.
- Movement Speed lambat.
- Damage tinggi.
- Efek Fear of Flame lebih kecil dibanding musuh biasa.

Musuh ini memaksa pemain untuk membersihkan arena sebelum membawa lilin.

---

### Shade Archer

**Enemy Type:** Ranged Enemy

Musuh yang menyerang dari jarak jauh.

Karakteristik:

- Menembakkan proyektil kegelapan.
- Bergerak menjauh dari pemain.
- Tidak terlalu terpengaruh oleh perlambatan lilin karena dapat menyerang dari luar radius cahaya.

Musuh ini menjadi ancaman penting ketika pemain membawa lilin.

---

### The Warden

**Role:** Elite Enemy / Mini Boss

The Warden merupakan mantan Flamekeeper yang telah berubah menjadi Hollow.

Tidak seperti makhluk lainnya, The Warden tidak sepenuhnya takut terhadap api.

Ia dapat memasuki Ritual Circle dan mencoba memadamkan lilin yang telah ditempatkan pemain.

Kemunculan The Warden memperkenalkan mekanik baru:

Pemain tidak hanya harus melindungi dirinya sendiri tetapi juga lilin yang sudah berhasil ditempatkan.

---

### The Ashen One

**Role:** Main Antagonist

Sosok misterius yang muncul melalui bayangan dan pesan selama permainan.

The Ashen One mengetahui banyak hal mengenai Kael dan keluarganya.

Ia percaya bahwa The First Flame seharusnya tidak pernah dinyalakan kembali.

Menurutnya, Flamekeeper telah mempertahankan dunia dengan mengorbankan sesuatu yang jauh lebih besar.

Tujuan sebenarnya The Ashen One dan hubungannya dengan Aldren menjadi misteri utama permainan.

---

### Ritual Candle

**Role:** Main Objective

Lilin yang menyimpan pecahan kecil dari The First Flame.

Fungsi gameplay:

- Dibawa menuju Ritual Circle.
- Memperlambat musuh.
- Digunakan untuk membentuk pola ritual.
- Dapat padam ketika pemain terkena serangan.

---

### Ritual Circle

**Role:** Level Objective

Sebuah altar kuno yang terletak di tengah arena.

Setiap Ritual Circle memiliki pola berbeda.

Pemain harus mengisi setiap posisi menggunakan Ritual Candle.

Setelah pola lengkap:

```text
Candle Pattern Complete
        ↓
Ritual Circle Activated
        ↓
Light Explosion
        ↓
The Hollow Disappear
        ↓
Gate Opens
        ↓
Level Complete
```

---

Secara tematis, inti game adalah konflik antara:

**Cahaya sebagai perlindungan**  
dan  
**Cahaya sebagai sesuatu yang harus dibawa dalam keadaan rentan.**

Pemain menjadi paling aman dari pergerakan musuh ketika membawa api, tetapi pada saat yang sama kehilangan kemampuan untuk melawan.

Kontradiksi tersebut menjadi identitas utama gameplay **Flamebound: Ritual of the Last Light**.