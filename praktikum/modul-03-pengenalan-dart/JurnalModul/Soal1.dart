
void main() {
  List<List<int>> data = [
    [5, 10, 15],
    [2, 4, 6, 8],
    [1, 4, 9, 16, 25],
    [3, 4, 5, 6, 7, 8],
  ];

  cariNilai(data, 2);
  print('');
  cariNilai(data, 11);
}

void cariNilai(List<List<int>> data, int nilai) {
  print('Isi List:');

  for (int i = 0; i < data.length; i++) {
    print(data[i].join(' '));
  }

  print('\nBilangan yang dicari: $nilai');

  bool ditemukan = false;

  for (int i = 0; i < data.length; i++) {
    for (int j = 0; j < data[i].length; j++) {
      if (data[i][j] == nilai) {
        print('$nilai berada di:');
        print('baris ${i + 1} kolom ${j + 1}');
        ditemukan = true;
      }
    }
  }

  if (!ditemukan) {
    print('$nilai tidak ditemukan di dalam List.');
  }
}
