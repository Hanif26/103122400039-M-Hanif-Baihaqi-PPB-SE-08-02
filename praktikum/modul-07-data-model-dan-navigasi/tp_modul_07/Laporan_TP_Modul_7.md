# LAPORAN TUGAS PENDAHULUAN MODUL 7

## ListView dan Navigasi Halaman Detail pada Flutter

**Mata Kuliah:** Pemrograman Perangkat Bergerak\
**Modul:** 7\
**Topik:** ListView dan Navigasi Halaman Detail\
**Nama:** \[Isi nama\]\
**NIM:** \[Isi NIM\]\
**Kelas:** \[Isi kelas\]

------------------------------------------------------------------------

## 1. Tujuan

Tugas Pendahuluan Modul 7 bertujuan untuk memahami penggunaan `ListView`
dalam menampilkan kumpulan data serta menerapkan navigasi antarhalaman
pada aplikasi Flutter. Aplikasi menampilkan daftar minimal dua item.
Ketika salah satu item dipilih, aplikasi membuka halaman baru yang
menampilkan informasi lebih lengkap mengenai item tersebut. Halaman
detail juga menyediakan tombol untuk kembali ke halaman sebelumnya.

## 2. Deskripsi Aplikasi

Aplikasi yang dibuat merupakan aplikasi katalog komik atau manga
sederhana. Pada halaman utama, pengguna dapat melihat daftar judul
komik. Setiap item ditampilkan dengan ikon atau lingkaran berwarna dan
judul komik.

Ketika pengguna memilih salah satu judul, aplikasi menampilkan halaman
detail yang berisi informasi mengenai komik yang dipilih. Informasi
detail dapat mencakup judul, kategori, deskripsi, dan informasi
tambahan. Contoh keluaran pada instruksi menggunakan judul *Boku no Hero
Academia* dan *Jujutsu Kaisen*.

## 3. Ketentuan Tugas

Berdasarkan instruksi Tugas Pendahuluan Modul 7, aplikasi harus memenuhi
ketentuan berikut:

1.  Menampilkan daftar menggunakan `ListView` dengan minimal dua item.
2.  Setiap item dalam `ListView` dapat berisi ikon atau lingkaran
    berwarna serta judul.
3.  Ketika salah satu item pada `ListView` diklik, aplikasi membuka
    halaman baru.
4.  Halaman baru menampilkan detail lengkap dari data yang dipilih.
5.  Informasi detail dapat berupa judul, kategori, deskripsi, atau
    informasi tambahan lainnya.
6.  Halaman detail menyediakan tombol untuk kembali ke halaman
    sebelumnya.

## 4. Penjelasan Implementasi

### 4.1 Menampilkan Daftar Menggunakan ListView

`ListView` digunakan untuk menyusun beberapa item secara vertikal
sehingga pengguna dapat melihat daftar komik pada halaman utama. Daftar
sekurang-kurangnya berisi dua item, sesuai ketentuan tugas.

Setiap item menampilkan identitas visual berupa ikon atau lingkaran
berwarna dan judul komik. Perbedaan warna membantu pengguna membedakan
satu item dengan item lainnya.

### 4.2 Menangani Pilihan Item

Setiap item dibuat agar dapat menerima interaksi pengguna. Ketika item
dipilih, aplikasi mengambil data yang berkaitan dengan item tersebut dan
menggunakannya untuk membuka halaman detail.

Dengan mekanisme ini, halaman detail menampilkan informasi sesuai komik
yang dipilih, bukan menampilkan informasi yang sama untuk seluruh item.

### 4.3 Menampilkan Halaman Detail

Halaman detail berfungsi menyajikan informasi yang lebih lengkap
mengenai komik. Informasi yang ditampilkan mengikuti data item yang
dipilih, seperti:

-   Judul komik.
-   Kategori atau jenis komik.
-   Deskripsi atau ringkasan cerita.
-   Informasi tambahan yang relevan.

Contoh pada instruksi memperlihatkan halaman detail untuk *Boku no Hero
Academia* dan *Jujutsu Kaisen*. Masing-masing halaman menampilkan judul
dan deskripsi yang berbeda sesuai komiknya.

### 4.4 Navigasi Kembali

Halaman detail dilengkapi tombol kembali. Tombol ini digunakan untuk
mengembalikan pengguna ke halaman daftar tanpa harus menjalankan ulang
aplikasi. Dengan demikian, pengguna dapat membuka detail item lain
setelah kembali ke halaman utama.

## 5. Alur Kerja Aplikasi

1.  Pengguna menjalankan aplikasi.
2.  Aplikasi menampilkan halaman utama berisi daftar komik.
3.  Pengguna melihat minimal dua item yang tersedia.
4.  Pengguna memilih salah satu judul komik.
5.  Aplikasi membuka halaman detail sesuai item yang dipilih.
6.  Pengguna membaca informasi detail komik.
7.  Pengguna menekan tombol kembali.
8.  Aplikasi menampilkan kembali halaman daftar komik.

## 6. Pengujian

Pengujian dilakukan dengan memeriksa setiap ketentuan pada instruksi
tugas.

  -----------------------------------------------------------------------
  No.                     Skenario Pengujian      Hasil yang Diharapkan
  ----------------------- ----------------------- -----------------------
  1                       Menjalankan aplikasi    Halaman utama tampil

  2                       Memeriksa daftar item   Minimal dua item
                                                  ditampilkan

  3                       Memeriksa tampilan item Setiap item memiliki
                                                  ikon/lingkaran warna
                                                  dan judul

  4                       Memilih item pertama    Halaman detail item
                                                  pertama terbuka

  5                       Memilih item kedua      Halaman detail item
                                                  kedua terbuka dengan
                                                  informasi yang sesuai

  6                       Menekan tombol kembali  Pengguna kembali ke
                                                  halaman daftar
  -----------------------------------------------------------------------

**Catatan:** Isi kolom hasil aktual berdasarkan pengujian aplikasi yang
dijalankan pada perangkat atau simulator.

## 7. Dokumentasi

Sesuai keterangan pengumpulan pada instruksi, dokumentasi tugas perlu
memuat screenshot kode program dan hasil output aplikasi. Tempatkan
bukti dokumentasi pada bagian berikut sebelum laporan dikumpulkan.

### 7.1 Screenshot Kode Program

\[Tambahkan screenshot kode halaman daftar/ListView.\]

\[Tambahkan screenshot kode navigasi menuju halaman detail.\]

\[Tambahkan screenshot kode halaman detail dan tombol kembali.\]

### 7.2 Screenshot Hasil Output

\[Tambahkan screenshot halaman utama yang menampilkan daftar minimal dua
komik.\]

\[Tambahkan screenshot halaman detail komik pertama.\]

\[Tambahkan screenshot halaman detail komik kedua.\]

## 8. Kesimpulan

Melalui Tugas Pendahuluan Modul 7, penggunaan `ListView` pada Flutter
dapat diterapkan untuk menampilkan kumpulan data dalam bentuk daftar.
Setiap item dapat diberi identitas visual dan judul, serta dibuat
interaktif agar pengguna dapat membuka halaman detail sesuai item yang
dipilih. Penerapan navigasi kembali memungkinkan pengguna kembali ke
halaman daftar dan memilih item lainnya. Dengan demikian, tugas ini
melatih pemahaman dasar mengenai penyajian data, interaksi pengguna, dan
navigasi antarhalaman pada aplikasi Flutter.
