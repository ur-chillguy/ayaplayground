# Aya's Playground

Gambar karakter dan rumahnya sendiri, lalu lihat semuanya hidup. Satu file HTML, jalan di browser HP atau tablet, tanpa server.

- Karakter: gambar per bagian (ikuti garis atau bebas) atau **dari foto** gambar di kertas
- Rumah: susun ruangan bertingkat, gambar isinya sendiri atau pakai foto sebagai latar
- **Benda siap pakai**: 94 benda dalam 10 kategori, 14 warna, bisa dihias sendiri. Ada 18 motif dinding, 12 lantai, dan tombol isi otomatis
- **Tangga**: beton, kayu, istana, pelangi, putar, lift, atau panjat, di kiri atau kanan
- **Panggung**: seret karakter dengan jari, siang/malam dengan lampu yang menyala, ayunan, perosotan, trampolin
- **Istana** (mode terpisah): dandani Pangeran dan Putri dengan 12 kategori, masing-masing minimal 50 pilihan, plus warna. Hasilnya main di panggung yang sama dengan karakter gambar sendiri
- Karakter bergerak, berinteraksi dengan benda, plus aksi hai, lompat, lari, dansa, putar
- BGM dan SFX dibuat langsung di browser (Web Audio), tanpa file audio
- Data tersimpan di perangkat (IndexedDB), tidak ada yang dikirim ke mana pun

Buka `index.html`, atau lewat GitHub Pages.

## Pasang di Android
Buka linknya di Chrome, lalu menu ⋮ → **Instal aplikasi** (atau *Tambahkan ke layar utama*). Setelah itu jalan fullscreen dan bisa offline. Saat ada versi baru, buka app sekali dengan internet, lalu tutup dan buka lagi.

Dibuat oleh [ur.chillguy](https://instagram.com/ur.chillguy)

## APK (Android)
APK dibangun otomatis oleh GitHub Actions (`.github/workflows/build-apk.yml`). Unduh `Ayas-Playground.apk` dari halaman **Releases** (tag `apk-latest`), lalu pasang di tablet (izinkan *install dari sumber tidak dikenal*). Keystore di `android-signing/` adalah kunci debug publik supaya update bisa menimpa versi lama; jangan dipakai untuk Play Store.

### Pembaruan otomatis di APK
Mulai v0.5.1, APK mengecek versi terbaru saat dibuka, mengunduhnya, lalu memakainya di pembukaan berikutnya. Setiap mengubah `index.html`, naikkan angka `aya-build` (dan `VERSION` di `sw.js`). APK baru hanya perlu dipasang kalau bagian Android-nya berubah.
