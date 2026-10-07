import 'dart:collection';

abstract class bisadiservis {
  void servis();
}

class kendaraan {
  String nama;
  int kecepatan;

// Constructor
  kendaraan(this.nama, this.kecepatan);

  void bergerak(){
    print("kendaraan $nama bergerak dengan kecepatan $kecepatan km/jam");
  }

  Mixin GPS {
    void tampilkanLokasi(){
      print("kendaraan berada di lokasi tertentu");
    }

    class Mobil extends kendaraan implements bisadiservis with GPS {
      String namaPemilik;
      String warna;
      int tahunPembuatan;

      late String nomorMesin;

      mobil({
        required String nama,
        required int kecepatan,
        required this.namaPemilik,
        required this.warna,
        required this.tahunPembuatan,
      }) : super(nama, kecepatan);

      void tampilkanInformasi() {
        print("Nama Kendaraan: $nama");
        print("Kecepatan: $kecepatan km/jam");
        print("Nama Pemilik: $namaPemilik");
        print("Warna: $warna");
        print("Tahun Pembuatan: $tahunPembuatan");}
        
       void registrasiMesin(String nomor) {
        nomorMesin = nomor;
        print('Nomor mesin berhasil diregistrasikan.');
       }

       
        )


      }
    }

  }

}