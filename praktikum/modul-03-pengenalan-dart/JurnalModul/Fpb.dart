
void cariFPB(int bilangan1, int bilangan2) {
  int a = bilangan1;
  int b = bilangan2;

  while (b != 0) {
    int sisa = a % b;
    a = b;
    b = sisa;
  }

  print('Bilangan 1: $bilangan1');
  print('Bilangan 2: $bilangan2');
  print('FPB $bilangan1 dan $bilangan2 = $a');
}

void main() {
  cariFPB(48, 18);
  print('');
  cariFPB(27, 18);
}
