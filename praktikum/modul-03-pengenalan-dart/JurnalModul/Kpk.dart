
void cariKPK(int bilangan1, int bilangan2) {
  int hasil = bilangan1 > bilangan2 ? bilangan1 : bilangan2;

  while (hasil % bilangan1 != 0 || hasil % bilangan2 != 0) {
    hasil++;
  }

  print('Bilangan 1: $bilangan1');
  print('Bilangan 2: $bilangan2');
  print('KPK $bilangan1 dan $bilangan2 = $hasil');
}

void main() {
  cariKPK(12, 8);
  print('');
  cariKPK(15, 20);
}
