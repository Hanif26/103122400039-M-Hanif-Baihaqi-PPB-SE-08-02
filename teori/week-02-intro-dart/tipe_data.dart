void main(){
    // String, Integer, boolean, Float, List. Map, Var, Dynamic
    // Tipe Primitifn -> Integer, Float/Double, Boolean
    // Tipe Non Primitif -> List, Map, String

    String name = "M hanif bai";
    int umur = 1;
    bool isStudent = true;
    double tinggiBadan = 999;

    print("nama adalah $name umur saya $umur tahun, apakah saya mahasiswa? $isStudent, tinggi badan saya $tinggiBadan cm");

    var a = "Nilai saya adala = A";
    print(a);
    // Jadi pada saat program dart di compile, maka value dari variable tidak boleh diganti, jika ingin diganti maka harus menggunakan tipe data dynamic
    // Contoh adalah kita mengganti value dari string kita ganti value dengan integer

//    dynamic b = "Nilai saya adalah = B"; //mode runtime
//    print(b);
//    print("Tipe data dari variable b adalah ${b.runtimeType}");
//    b = 70;
//    print(b);
//    print("Tipe data dari variable b adalah ${b.runtimeType}");

    List<Map<String, dynamic>> user = [
        {
            "id": 1,
            "name": "M hanif bai",
            "email": "[EMAIL_ADDRESS]"
        },
        {
            "id": 2,
            "name": "Hanif Ganteng",
            "email": "[EMAIL_ADDRESS]"
        },
        {
            "id": 3,
            "name": "hanif ppp",
            "email": "[EMAIL_ADDRESS]"
        }
    ];

}