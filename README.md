# Petani Karet Simulator

**Petani Karet Simulator** adalah game simulasi kehidupan petani karet untuk Android, dibangun menggunakan **Godot 4**.

Pemain mengendalikan **Sono**, seorang petani karet yang mengelola kebun, menyadap pohon, memanen lateks, menyimpan dan mengolah hasil, menjualnya kepada pengepul, serta mengembangkan peralatan dan lahan.

## Status proyek

- **Engine:** Godot 4
- **Platform target:** Android
- **Genre:** Farming / Life Simulation
- **Perspektif:** 2D top-down
- **Gaya visual:** Pixel art
- **Status:** Fondasi awal / prototype

## Fitur inti yang direncanakan

1. Eksplorasi Desa Nusantara dan kebun karet.
2. Interaksi individual dengan setiap pohon karet.
3. Minigame penyadapan dan penilaian kualitas sayatan.
4. Siklus pohon: belum disadap → mengumpulkan getah → siap dipanen → pemulihan.
5. Panen lateks dan manajemen inventaris.
6. Gudang, pengolahan lateks, dan penjualan kepada pengepul.
7. Ekonomi dengan harga pasar yang berubah.
8. Upgrade alat, kapasitas penyimpanan, rumah, dan kebun.
9. Siklus waktu, cuaca, stamina, serta aktivitas kehidupan sehari-hari.

## Memulai proyek

1. Pasang Godot 4.x.
2. Clone repository ini.
3. Buka folder repository melalui Project Manager Godot.
4. Jalankan scene utama dengan tombol **Run Project (F6/F5)**.

File proyek utama adalah `project.godot`. Scene awal berada di `scenes/main.tscn`.

## Struktur repository

Lihat [docs/PROJECT_STRUCTURE.md](docs/PROJECT_STRUCTURE.md) untuk penjelasan direktori dan tanggung jawab tiap sistem.

## Dokumentasi

- [Game Design Document](docs/GAME_DESIGN.md)
- [Gameplay dan siklus pohon karet](docs/GAMEPLAY.md)
- [Ekonomi dan perdagangan](docs/ECONOMY.md)
- [Karakter Sono](docs/CHARACTER_SONO.md)
- [Struktur proyek](docs/PROJECT_STRUCTURE.md)
- [Roadmap](docs/ROADMAP.md)
- [Ekspansi opsional](docs/OPTIONAL_EXPANSIONS.md)
- [Arah visual desain ulang](docs/REDESIGN_VISUAL_DIRECTION.md)
- [Rancangan peta area awal](docs/REDESIGN_MAP_LAYOUT.md)

## Prinsip pengembangan

- Utamakan sistem modular dan mudah diuji.
- Pisahkan data pohon, inventaris, ekonomi, dan waktu dari UI.
- Semua progres penyadapan menggunakan **waktu dalam game**, bukan waktu nyata.
- Setiap pohon menyimpan status dan progresnya sendiri.
- Rancang kontrol dan UI dengan mempertimbangkan layar sentuh Android.
- Jangan mengklaim fitur selesai sebelum implementasi dan pengujian dilakukan.

## Lisensi

Lisensi proyek belum ditetapkan. Jangan mengasumsikan izin penggunaan ulang sebelum file lisensi resmi ditambahkan.
