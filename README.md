# Flamebound — Ritual of the Last Light

Flamebound adalah prototipe game **2D top-down arena survival** bertema dark fantasy, dibuat menggunakan **Godot 4.6 dan GDScript**. Pemain mengendalikan Kael, seorang penjaga api yang membawa lilin untuk menyalakan empat titik ritual di tengah arena sambil menghindari musuh bernama Wrath.

## Konsep game

Api memiliki dua fungsi: sebagai objektif untuk menyelesaikan ritual dan sebagai perlindungan yang memperlambat musuh. Pemain harus memilih jalur yang aman, menjaga jarak dari Wrath, dan membawa lilin satu per satu hingga seluruh titik ritual menyala.

Saat pemain membawa lilin, Wrath semakin melambat ketika semakin dekat dengan pemain. Efek ini tidak menghentikan musuh sepenuhnya; sentuhan Wrath tetap dapat mengurangi Health.

Alur permainan:

**Menu → Start → Ambil lilin → Hindari Wrath → Nyalakan titik ritual → Ulangi hingga empat titik menyala → Stage selesai → Stage berikutnya.**

Jika Health habis, layar Game Over muncul. Tombol **Retry** mengulang stage yang sama dengan Health, ritual, dan musuh direset.

## Kontrol dan mekanik

| Aksi | Kontrol atau cara kerja |
| --- | --- |
| Bergerak | W, A, S, D; mendukung gerakan diagonal |
| Mengambil lilin | Dekati tempat lilin di tepi arena; pengambilan otomatis |
| Membawa lilin | Maksimal satu lilin; tempat lilin dapat digunakan berulang kali |
| Menyalakan ritual | Dekati titik ritual kosong sambil membawa lilin; penempatan otomatis |
| Membuka panduan | Tombol Tutorial di menu utama |
| Menutup panduan | Tombol Kembali atau Esc |
| Mengulang setelah kalah | Tombol Retry |

Health awal adalah **3**. Sentuhan musuh mengurangi **1 HP**, dengan jeda **1,2 detik** antar damage. Setelah seluruh titik ritual menyala, teks `stage # completed` muncul dan stage berikutnya dimulai otomatis di arena yang sama.

### Perkembangan kesulitan

| Stage | Jumlah Wrath |
| --- | --- |
| 1 | 0 |
| 2 | 1 |
| 3 | 2 |
| 4 | 3 |
| 5 | 4 |
| 6 dan seterusnya | 5 |

Mulai stage 7, kecepatan Wrath naik **5% dari stage sebelumnya**. Kecepatan dasar adalah 76 piksel/detik; pengali kecepatan dihitung dengan `1.05 ^ max(stage - 6, 0)`. Efek perlambatan lilin tetap berlaku.


### Visual dan audio

- Animasi berjalan empat arah untuk mode default dan membawa lilin; idle menggunakan frame 0 dari animasi sesuai arah.
- Wrath memiliki animasi menghadap depan, belakang, dan samping; arah kiri menggunakan pencerminan animasi samping.
- Api ritual menggunakan animasi spritesheet.
- Audio meliputi loop lilin, aktivasi ritual, hit pemain, reaksi takut Wrath, loop latar underworld, dan klik tombol.

Combat, dodge, lilin padam saat terkena serangan, dan variasi pola/arena dalam dokumen konsep awal **belum diimplementasikan**. [GenAi_GDD.md](GenAi_GDD.md) menjelaskan rancangan yang lebih luas; deskripsi di README ini mengikuti prototipe yang tersedia.

## Menjalankan proyek

1. Buka `project.godot` menggunakan Godot 4.6 yang kompatibel; pengujian pengembangan menggunakan Godot 4.6.3.
2. Tekan **F5** atau tombol Run Project untuk memulai game dari main scene arena.
3. Pilih Start untuk bermain atau Tutorial untuk membaca mekanik.

Untuk hasil ekspor Web yang tersedia di folder `Builds`, jalankan perintah berikut dari folder utama proyek:

```powershell
python -m http.server 8000 --bind 127.0.0.1 --directory Builds
```

Buka `http://127.0.0.1:8000/GenAiGame.html` di browser. Biarkan terminal terbuka selama pengujian dan tekan Ctrl+C untuk menghentikan server. Seluruh file hasil ekspor harus tetap bersama dalam folder tersebut. Browser dapat memerlukan interaksi seperti klik Start sebelum memutar audio. Kontrol permainan saat ini menggunakan keyboard; kontrol sentuh belum tersedia.

## Deklarasi penggunaan AI

Proyek ini dikembangkan dengan bantuan **Codex sebagai agent pemrograman berbasis AI**. Penggunaan AI yang tercatat dalam percakapan pengembangan mencakup:

| Bagian | Kontribusi AI dan manusia |
| --- | --- |
| Konsep dan mekanik | Pengembang menentukan tujuan, memberi instruksi, memilih mekanik, dan meminta revisi. Dokumen desain awal tersedia; tool pembuat konsep awal belum didokumentasikan secara lengkap. |
| Pemrograman | Codex membantu membuat dan mengubah GDScript, scene, state permainan, menu, tutorial, Health, musuh, serta perkembangan stage berdasarkan arahan pengembang. |
| Integrasi visual | Pengembang menyediakan dan memperbarui aset. Codex membantu membaca susunan spritesheet, membuat resource frame, dan memasang animasi. |
| Audio | Codex membantu menulis generator sintesis audio lokal dan mengintegrasikan hasil WAV. Suara dihasilkan secara prosedural, bukan dari model generasi audio atau rekaman/sampel pihak ketiga. |
| Pengujian | Codex membantu menjalankan Godot headless dan pemeriksaan logika. Pengujian tersebut tidak menggantikan penilaian visual, kualitas suara, atau kenyamanan bermain oleh manusia. |
| Dokumentasi | Penyusunan README dan draf laporan proyek dibantu AI berdasarkan file proyek serta riwayat instruksi pengembang. |

Keputusan desain, pemilihan aset, evaluasi hasil, dan persetujuan perubahan tetap berada pada pengembang. Tidak dicantumkan versi model tertentu karena belum dikonfirmasi dalam dokumentasi proyek.

**Game tidak memanggil model GenAI saat dimainkan.** Perilaku Wrath memakai logika pengejaran dan perlambatan dalam GDScript. Tidak ada integrasi MCP khusus Godot pada runtime game; agent pengembangan berinteraksi dengan proyek melalui pengeditan file dan terminal.

### Asal aset dan informasi yang perlu dilengkapi

Asal pembuatan visual belum dapat dipastikan hanya dari file PNG atau riwayat integrasinya. Karena itu, tidak semua visual dinyatakan sebagai hasil AI. Lengkapi informasi berikut sebelum publikasi/showcase:

| Aset | Deklarasi sumber yang masih diperlukan |
| --- | --- |
| `WalkingSpriteSheet.png` | **[ISI SENDIRI]**  ChatGpt Image Generation |
| `WalkWithCandle.png` | **[ISI SENDIRI]**  ChatGpt Image Generation |
| `Wrath.png` | **[ISI SENDIRI]**  ChatGpt Image Generation |
| `Arena.png` | **[ISI SENDIRI]**  ChatGpt Image Generation |
| `FireSpriteSheet.png` | **[ISI SENDIRI]**  ChatGpt Image Generation |
| Audio dalam `assets/audio` | Sintesis lokal melalui [tools/generate_audio.py](tools/generate_audio.py), tanpa sampel eksternal; rincian di [assets/audio/README.md](assets/audio/README.md) |

Runway sempat diperiksa untuk pembuatan audio, tetapi tidak digunakan untuk menghasilkan audio proyek karena fitur tersebut tidak tersedia pada paket akun yang terhubung. Jangan mengatribusikan WAV dalam proyek ini sebagai keluaran Runway.

