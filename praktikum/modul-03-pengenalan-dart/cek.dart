import 'dart:io';

void main() {
  int suhu = int.parse(stdin.readLineSync()!);

  suhu > 27
      ? print("panas")
      : suhu <= 27 && suhu >= 20
      ? print("hangat")
      : print("dingin");
}

