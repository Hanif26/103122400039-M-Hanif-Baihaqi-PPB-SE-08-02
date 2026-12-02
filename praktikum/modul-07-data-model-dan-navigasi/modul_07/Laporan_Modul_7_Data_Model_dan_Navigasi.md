# LAPORAN PRAKTIKUM MODUL 7

## DATA MODEL DAN NAVIGASI

**Mata Kuliah:** Pemrograman Perangkat Bergerak\
**Program Studi:** Software Engineering\
**Institusi:** Telkom University\
**Nama:** \[Isi Nama\]\
**NIM:** \[Isi NIM\]\
**Kelas:** \[Isi Kelas\]\
**Modul:** 7 -- Data Model dan Navigasi

------------------------------------------------------------------------

## 1. Pendahuluan

Pada praktikum Modul 7, mahasiswa mempelajari penerapan *data model* dan
navigasi halaman pada aplikasi Flutter. Materi ini diterapkan melalui
aplikasi sederhana yang menampilkan daftar komik dan menyediakan halaman
detail untuk setiap komik yang dipilih.

Aplikasi memiliki dua bagian utama, yaitu halaman daftar komik dan
halaman detail komik. Pada halaman daftar, aplikasi menampilkan
sekurang-kurangnya dua data komik. Setiap item menampilkan indikator
berbentuk lingkaran berwarna dan judul komik. Ketika salah satu item
dipilih, aplikasi berpindah ke halaman detail yang menampilkan informasi
komik berupa judul, kategori, dan deskripsi. Halaman detail juga
menyediakan tombol untuk kembali ke halaman daftar.

Praktikum ini berfokus pada bagaimana data direpresentasikan dalam
aplikasi, bagaimana data ditampilkan melalui widget Flutter, serta
bagaimana perpindahan ant halaman dilakukan.

## 2. Tujuan Praktikum

Tujuan pelaksanaan praktikum Modul 7 adalah:

1.  Memahami konsep *data model* untuk merepresentasikan data dalam
    aplikasi Flutter.
2.  Mengelola beberapa data komik agar dapat ditampilkan secara
    terstruktur.
3.  Menampilkan kumpulan data menggunakan widget `ListView`.
4.  Membuat interaksi ketika pengguna memilih salah satu item pada
    daftar.
5.  Mengirimkan data komik yang dipilih ke halaman detail.
6.  Menerapkan navigasi dari halaman daftar menuju halaman detail dan
    kembali ke halaman sebelumnya.

## 3. Dasar Teori

### 3.1 Data Model

*Data model* merupakan representasi terstruktur dari suatu objek atau
informasi yang digunakan oleh aplikasi. Dengan model, data yang memiliki
karakteristik serupa dapat dikelompokkan ke dalam satu struktur sehingga
lebih mudah dikelola dan digunakan.

Dalam aplikasi ini, objek yang direpresentasikan adalah komik. Informasi
yang ditampilkan pada halaman detail mencakup judul, kategori, dan
deskripsi. Penggunaan model membantu menjaga agar data setiap komik
tersusun secara konsisten dan tidak perlu dikelola sebagai kumpulan
nilai yang tidak terstruktur.

### 3.2 ListView

`ListView` merupakan widget Flutter yang digunakan untuk menampilkan
sejumlah elemen dalam bentuk daftar yang dapat digulir. Widget ini
sesuai digunakan ketika aplikasi memiliki beberapa data dengan susunan
tampilan yang berulang.

Pada aplikasi Modul 7, `ListView` digunakan untuk menampilkan daftar
komik. Setiap elemen daftar merepresentasikan satu komik dan menampilkan
informasi ringkas berupa indikator lingkaran berwarna serta judul komik.

### 3.3 Navigasi Halaman

Navigasi adalah mekanisme perpindahan dari satu halaman ke halaman lain
di dalam aplikasi. Flutter menyediakan `Navigator` untuk mengatur
perpindahan halaman menggunakan sistem *route*.

Ketika pengguna memilih salah satu komik, aplikasi membuka halaman
detail dan membawa data komik yang dipilih. Setelah selesai melihat
informasi, pengguna dapat menekan tombol kembali untuk kembali ke
halaman daftar.

### 3.4 Halaman Detail

Halaman detail digunakan untuk menampilkan informasi lebih lengkap dari
suatu data yang dipilih pengguna. Dalam praktikum ini, halaman detail
menampilkan judul, kategori, dan deskripsi komik. Data yang ditampilkan
harus sesuai dengan item yang dipilih pada halaman daftar.

## 4. Analisis Kebutuhan Aplikasi

### 4.1 Kebutuhan Fungsional

Aplikasi memiliki kebutuhan fungsional sebagai berikut:

  -----------------------------------------------------------------------
  No.                     Kebutuhan               Penjelasan
  ----------------------- ----------------------- -----------------------
  1                       Menampilkan daftar      Aplikasi menampilkan
                          komik                   minimal dua data komik
                                                  pada halaman utama.

  2                       Menampilkan indikator   Setiap item komik
                          berwarna                memiliki indikator
                                                  berbentuk lingkaran
                                                  dengan warna.

  3                       Menampilkan judul komik Setiap item daftar
                                                  menampilkan judul
                                                  komik.

  4                       Memilih item komik      Pengguna dapat menekan
                                                  salah satu item pada
                                                  daftar.

  5                       Membuka halaman detail  Aplikasi berpindah ke
                                                  halaman detail
                                                  berdasarkan komik yang
                                                  dipilih.

  6                       Menampilkan informasi   Halaman detail
                          detail                  menampilkan judul,
                                                  kategori, dan deskripsi
                                                  komik.

  7                       Kembali ke halaman      Pengguna dapat kembali
                          daftar                  menggunakan tombol
                                                  kembali pada halaman
                                                  detail.
  -----------------------------------------------------------------------

### 4.2 Alur Penggunaan Aplikasi

Alur penggunaan aplikasi adalah sebagai berikut:

1.  Pengguna membuka aplikasi.
2.  Aplikasi menampilkan halaman utama yang berisi daftar komik.
3.  Pengguna melihat judul dan indikator warna pada setiap item.
4.  Pengguna memilih salah satu komik dengan menekan item tersebut.
5.  Aplikasi membuka halaman detail komik yang dipilih.
6.  Halaman detail menampilkan judul, kategori, dan deskripsi komik.
7.  Pengguna menekan tombol kembali untuk kembali ke halaman daftar.

## 5. Implementasi Aplikasi

### 5.1 Struktur Implementasi

Implementasi aplikasi menggunakan Flutter dan bahasa pemrograman Dart.
Berdasarkan susunan implementasi yang digunakan, bagian utama aplikasi
terdiri dari:

-   `main.dart`: menjadi titik awal aplikasi dan mengatur tampilan
    halaman daftar komik.
-   `comic_detail_page.dart`: digunakan untuk membangun halaman detail
    komik dan menampilkan informasi komik yang dipilih.

Apabila struktur file pada proyek akhir berbeda, sesuaikan nama file
pada bagian ini dengan struktur proyek yang benar.

### 5.2 Implementasi Data Komik

Data komik disusun agar setiap komik memiliki informasi yang dapat
digunakan pada halaman daftar maupun halaman detail. Informasi tersebut
meliputi judul, kategori, dan deskripsi. Data juga digunakan untuk
menentukan indikator warna yang ditampilkan pada daftar.

Dengan struktur data yang terorganisasi, setiap item dapat ditampilkan
menggunakan pola widget yang sama. Perbedaan informasi pada setiap item
berasal dari data komik masing-masing.

### 5.3 Implementasi Halaman Daftar Komik

Halaman daftar merupakan halaman awal yang ditampilkan ketika aplikasi
dijalankan. Halaman ini menampilkan minimal dua komik menggunakan
`ListView`.

Setiap item daftar memiliki indikator berbentuk lingkaran berwarna dan
teks judul komik. Susunan tersebut membantu pengguna mengenali setiap
komik melalui informasi singkat sebelum membuka halaman detail.

`ListView` digunakan karena mampu menampilkan beberapa item secara
vertikal dan mendukung pengguliran apabila jumlah data melebihi ruang
layar.

**Tempatkan screenshot halaman daftar komik di bawah ini.**

![Screenshot halaman daftar komik](screenshots/modul7-daftar-komik.png)

*Keterangan: Halaman utama menampilkan daftar komik beserta indikator
lingkaran berwarna dan judul masing-masing komik.*

### 5.4 Implementasi Navigasi ke Halaman Detail

Setiap item komik dapat dipilih oleh pengguna. Ketika item ditekan,
aplikasi menjalankan navigasi menuju halaman detail.

Data komik yang dipilih diteruskan ke halaman detail agar informasi yang
ditampilkan sesuai dengan item yang dipilih. Dengan demikian, halaman
detail tidak hanya menampilkan halaman baru, tetapi juga menampilkan
informasi berdasarkan data yang diterima.

**Tempatkan screenshot halaman detail komik pertama di bawah ini.**

![Screenshot detail komik
pertama](screenshots/modul7-detail-komik-1.png)

*Keterangan: Halaman detail menampilkan informasi komik pertama yang
dipilih dari daftar.*

**Tempatkan screenshot halaman detail komik kedua di bawah ini.**

![Screenshot detail komik kedua](screenshots/modul7-detail-komik-2.png)

*Keterangan: Halaman detail menampilkan informasi komik kedua. Informasi
yang muncul menyesuaikan komik yang dipilih pengguna.*

### 5.5 Implementasi Halaman Detail Komik

Halaman detail menampilkan informasi yang lebih lengkap dibandingkan
halaman daftar. Informasi yang ditampilkan terdiri dari:

1.  **Judul komik**, yaitu nama atau judul komik yang dipilih.
2.  **Kategori komik**, yaitu pengelompokan atau jenis komik.
3.  **Deskripsi komik**, yaitu penjelasan singkat mengenai komik
    tersebut.
4.  **Tombol kembali**, yaitu kontrol untuk kembali ke halaman daftar
    komik.

Pemisahan halaman daftar dan halaman detail membuat informasi pada
halaman utama tetap ringkas, sedangkan informasi lebih lengkap dapat
dilihat ketika pengguna membutuhkannya.

## 6. Pengujian Aplikasi

Pengujian dilakukan dengan mencoba setiap fungsi yang menjadi
persyaratan praktikum. Hasil pengujian dapat dicatat pada tabel berikut
setelah aplikasi dijalankan.

  --------------------------------------------------------------------------------
  No.            Skenario       Langkah        Hasil yang     Hasil
                 Pengujian      Pengujian      Diharapkan     
  -------------- -------------- -------------- -------------- --------------------
  1              Membuka        Jalankan       Halaman daftar \[Berhasil/Gagal\]
                 aplikasi       aplikasi       komik          
                                Flutter.       ditampilkan.   

  2              Menampilkan    Periksa item   Minimal dua    \[Berhasil/Gagal\]
                 data komik     pada halaman   komik          
                                utama.         ditampilkan.   

  3              Menampilkan    Periksa setiap Setiap item    \[Berhasil/Gagal\]
                 indikator      item daftar.   memiliki       
                 warna                         indikator      
                                               lingkaran      
                                               berwarna.      

  4              Menampilkan    Periksa teks   Judul komik    \[Berhasil/Gagal\]
                 judul          pada setiap    ditampilkan    
                                item.          dengan benar.  

  5              Membuka detail Tekan item     Halaman detail \[Berhasil/Gagal\]
                 komik pertama  komik pertama. komik pertama  
                                               terbuka dan    
                                               menampilkan    
                                               data yang      
                                               sesuai.        

  6              Membuka detail Kembali ke     Halaman detail \[Berhasil/Gagal\]
                 komik kedua    daftar, lalu   komik kedua    
                                tekan komik    terbuka dan    
                                kedua.         menampilkan    
                                               data yang      
                                               sesuai.        

  7              Kembali ke     Tekan tombol   Aplikasi       \[Berhasil/Gagal\]
                 daftar         kembali pada   kembali ke     
                                halaman        halaman daftar 
                                detail.        komik.         
  --------------------------------------------------------------------------------

### 6.1 Analisis Hasil Pengujian

Berdasarkan skenario pengujian di atas, aplikasi dinyatakan memenuhi
kebutuhan praktikum apabila seluruh fungsi utama dapat berjalan sesuai
hasil yang diharapkan. Hal yang perlu diperhatikan adalah kesesuaian
data pada halaman detail dengan item yang dipilih, serta keberhasilan
navigasi kembali ke halaman daftar.

Isi kolom hasil pengujian berdasarkan hasil uji aplikasi yang
benar-benar dilakukan. Jangan mencantumkan status berhasil apabila
fungsi tersebut belum diuji.

## 7. Pembahasan

Praktikum Modul 7 memperlihatkan hubungan antara pengelolaan data dan
navigasi dalam aplikasi Flutter. Data komik disusun secara terstruktur
sehingga dapat ditampilkan dalam bentuk daftar. Penggunaan `ListView`
membuat penyajian beberapa data menjadi lebih teratur dan konsisten.

Interaksi pemilihan item menjadi penghubung antara halaman daftar dan
halaman detail. Data dari item yang dipilih diteruskan ke halaman detail
sehingga aplikasi dapat menampilkan informasi yang relevan. Pengguna
juga dapat kembali ke halaman sebelumnya melalui mekanisme navigasi.

Penerapan tersebut menunjukkan bahwa pembuatan aplikasi tidak hanya
berfokus pada tampilan, tetapi juga pada pengelolaan data dan alur
interaksi pengguna. Pemisahan halaman daftar dan detail membantu
aplikasi menjadi lebih mudah dipahami dan digunakan.

## 8. Kesimpulan

Berdasarkan pelaksanaan praktikum Modul 7, dapat disimpulkan bahwa
konsep *data model* dan navigasi merupakan bagian penting dalam
pengembangan aplikasi Flutter. Data komik dapat disusun secara
terstruktur dan ditampilkan pada halaman utama menggunakan `ListView`.
Pengguna dapat memilih komik untuk membuka halaman detail yang berisi
judul, kategori, dan deskripsi, kemudian kembali ke halaman daftar
melalui tombol kembali.

Melalui praktikum ini, mahasiswa memperoleh pemahaman mengenai cara
menampilkan kumpulan data, meneruskan data yang dipilih ke halaman lain,
serta mengatur perpindahan ant halaman menggunakan navigasi Flutter.

## 9. Dokumentasi

Lampirkan dokumentasi berikut pada folder `screenshots/`:

1.  `modul7-daftar-komik.png` -- tampilan halaman daftar komik.
2.  `modul7-detail-komik-1.png` -- tampilan detail komik pertama.
3.  `modul7-detail-komik-2.png` -- tampilan detail komik kedua.

Pastikan seluruh gambar merupakan screenshot dari aplikasi yang
benar-benar dijalankan.

------------------------------------------------------------------------

**Catatan sebelum pengumpulan:** - Ganti seluruh identitas pada bagian
awal laporan. - Sesuaikan nama file pada bagian struktur implementasi
dengan proyek sebenarnya. - Masukkan screenshot asli pada lokasi yang
telah disediakan. - Perbarui hasil pengujian berdasarkan percobaan
langsung. - Pastikan laporan hanya menjelaskan fitur yang benar-benar
terdapat pada implementasi Modul 7.
