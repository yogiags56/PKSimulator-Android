# Visual Direction — Petani Karet Simulator

## Keputusan desain awal

- **Gaya visual:** detailed pixel art, mengambil inspirasi umum dari tingkat detail dan kehangatan visual game farming seperti Stardew Valley.
- **Kamera:** 2D top-down.
- **Platform utama:** Android; seluruh presentasi dan interaksi harus nyaman di layar sentuh.
- **Identitas:** simulasi kehidupan petani karet di lingkungan desa tropis Indonesia.

Referensi tersebut adalah arahan kualitas dan nuansa, bukan instruksi untuk menyalin aset, karakter, UI, peta, atau identitas visual game lain.

## Prinsip visual

1. **Lingkungan kaya detail:** kebun karet, variasi tanah dan rumput, jalan setapak, rumah, gudang, warung, pepohonan, parit, dan elemen desa disusun dengan tile dan prop yang konsisten.
2. **Palet alami:** hijau tropis, warna tanah, kayu, dan pencahayaan hangat. Variasi warna digunakan untuk membedakan area dan waktu, bukan sekadar dekorasi.
3. **Keterbacaan top-down:** karakter, pohon, bangunan, objek interaktif, dan jalur berjalan harus mudah dibedakan dari atas. Hindari objek yang menutupi jalur atau titik interaksi.
4. **Sprite konsisten:** Sono, NPC, hewan, tanaman, dan objek memakai skala, outline, shading, serta perspektif yang seragam.
5. **Animasi bermakna:** minimal arah gerak karakter, idle, berjalan, bekerja, interaksi, dan reaksi hewan; animasi ditambahkan sesuai prioritas gameplay.
6. **Dunia terasa hidup:** siklus pagi/siang/sore/malam, cuaca, aktivitas warga, dan detail lingkungan mendukung suasana desa.
7. **UI terintegrasi:** HUD, inventaris, dialog, dan kontrol sentuh tidak mendominasi layar. UI harus adaptif untuk rasio layar Android.

## Prinsip gameplay yang mendukung visual

- Kebun karet menjadi pusat permainan, tetapi aktivitas Sono tidak terbatas pada menyadap dan menjual lateks.
- Rutinitas harian, kebutuhan hidup, interaksi warga, perawatan kucing, ekonomi, dan pengembangan kebun membentuk simulasi kehidupan yang utuh.
- Ekspansi seperti peternakan ayam atau kebun sayur tetap bersifat opsional dan membutuhkan investasi dalam game.
- Setiap fitur harus punya fungsi dalam kehidupan atau progres pemain; hindari menambah fitur hanya untuk memenuhi daftar.

## Strategi redesign

Redesign dilakukan bertahap dan dapat diuji pada HP Android:

1. **Visual target:** tetapkan ukuran tile, skala sprite, palet, aturan outline/shading, dan contoh satu area kebun.
2. **Vertical slice:** buat satu area kecil yang sudah mewakili kualitas akhir: Sono, beberapa pohon karet, rumah/gudang, jalur, satu NPC, dan kucing.
3. **Kontrol dan kamera:** validasi pergerakan top-down, collision, camera follow, interaksi sentuh, dan UI pada perangkat Android.
4. **Gameplay slice:** pastikan satu rutinitas lengkap terasa menyenangkan: keluar rumah, bekerja di kebun, membawa hasil, menjual, membeli kebutuhan, lalu pulang/istirahat.
5. **Perluasan:** setelah vertical slice disetujui, terapkan standar visual dan gameplay ke area serta sistem lainnya.

## Aturan aset dan implementasi

- Gunakan aset original atau aset dengan lisensi yang jelas.
- Jangan menyalin sprite, tileset, UI, atau karakter Stardew Valley.
- Hindari mengubah semua sistem sekaligus sebelum vertical slice dapat diuji.
- Pertahankan sistem prototype yang masih berguna, tetapi jangan mempertahankan presentasi placeholder hanya karena sudah ada.
- Jangan menandai redesign selesai sebelum dibuka dan diuji pada perangkat Android.

## Status

**Disetujui sebagai arah desain awal.** Detail ukuran tile, resolusi sprite, palet final, dan spesifikasi animasi akan ditentukan saat pembuatan visual target dan vertical slice.
