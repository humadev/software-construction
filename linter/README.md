# Menjaga Kualitas Kode dengan Linter

Linter adalah *tools* / alat analisis kode statis yang digunakan untuk menandai kesalahan pemrograman, *bug*, kesalahan gaya penulisan (*stylistic errors*), dan konstruksi yang mencurigakan (seperti variabel yang dideklarasikan tetapi tak pernah dipakai).

Pada materi ini, kita menggunakan **ESLint** sebagai standar industri di ekosistem JavaScript/Node.js.

## Tujuan Penggunaan Linter
1. **Mendeteksi Error Sejak Dini**: Linter dapat menemukan masalah logika (contoh: membandingkan dengan tipe yang berbeda `==` vs `===`).
2. **Konsistensi Kode (Code Style)**: Linter dapat memaksa aturan gaya penulisan kode dalam satu tim (contoh: selalu menggunakan titik koma/`semicolon` di akhir baris, menggunakan tanda kutip tunggal `'...'`).
3. **Meningkatkan *Maintainability***: Kode yang seragam lebih mudah dibaca dan dipelihara.
4. **Mencegah Praktik Usang**: Mencegah penggunaan pola *legacy* (lama) seperti `var`, dan menyarankan penggunaan `let` atau `const`.

## Konfigurasi ESLint
Aturan (`rules`) disimpan dalam file `.eslintrc.js` atau `.eslintrc.json`. Pada contoh sub-folder ini, kita menerapkan aturan:
- Dilarang mendefinisikan variabel tanpa menggunakannya (`no-unused-vars`)
- Wajib menggunakan titik koma (`;`) di akhir _statement_ (`semi`)
- Wajib menggunakan kutip tunggal (`quotes`)
- Menggunakan ekstensi rekomendasi standar bawaan ESLint (`eslint:recommended`)
- Dilarang memakai `var` (`no-var`)
- Harus mementingkan konstanta jika tidak berubah (`prefer-const`)
- Memaksa penggunaan _strict equality_ (`===`) dibanding (`==`) dengan rule `eqeqeq`.

## Cara Menjalankan Contoh Ini

1. **Install dependensi (Hanya pertama kali)**:
   Modul ESLint harus di-_install_ terlebih dulu agar dapat berjalan. Gunakan perintah berikut:
   ```bash
   npm install
   ```

2. **Jalankan Linter**:
   Kita dapat melihat masalah (error) di terminal dengan menjalankan skrip pemeriksa pada `kalkulator-buruk.js`:
   ```bash
   npm run lint
   ```
   > Coba perhatikan output peringatan-peringatan yang dimunculkan oleh ESLint.

3. **Perbaiki Otomatis (Auto-Fix)**:
   Sebagian besar masalah pada format gaya bisa diperbaiki otomatis tanpa menyentuh file satu-persatu:
   ```bash
   npm run lint:fix
   ```
   Buka kembali file `kalkulator-buruk.js` dan lihatlah perubahannya! Peringatan yang tersisa biasannya membutuhkan campur tangan logika manusia langsung (misal, menghapus dead code atau unused vars).
