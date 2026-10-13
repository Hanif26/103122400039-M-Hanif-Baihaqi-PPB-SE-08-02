
import 'dart:math';

void main() {
  int a = 3; // Jumlah baris
  int b = 2; // Jumlah kolom

  List<List<int>> matriks = buatMatriks(a, b);

  print('Matriks A x B');
  print('A: $a');
  print('B: $b');
  print('Isi matriks:');

  tampilkanMatriks(matriks);

  List<List<int>> transpose = transposeMatriks(matriks);

  print('\nHasil transpose:');
  tampilkanMatriks(transpose);
}

// Fungsi untuk membuat matriks dengan angka acak.
List<List<int>> buatMatriks(int a, int b) {
  Random random = Random();

  return List.generate(
    a,
    (i) => List.generate(
      b,
      (j) => random.nextInt(9) + 1,
    ),
  );
}

// Fungsi untuk mengubah baris menjadi kolom.
List<List<int>> transposeMatriks(List<List<int>> matriks) {
  int baris = matriks.length;
  int kolom = matriks[0].length;

  return List.generate(
    kolom,
    (j) => List.generate(
      baris,
      (i) => matriks[i][j],
    ),
  );
}

// Fungsi menampilkan matriks.
void tampilkanMatriks(List<List<int>> matriks) {
  for (var baris in matriks) {
    print(baris.join(' '));
  }
}
