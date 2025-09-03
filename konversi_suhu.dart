import 'dart:io';

void main() {
  print('Aplikasi Konversi Suhu dari Fahrenheit');
  stdout.write('Masukkan suhu dalam Fahrenheit: ');
  String? input = stdin.readLineSync();

  if (input == null || input.isEmpty) {
    print('Input tidak valid.');
    return;
  }

  double fahrenheit = double.tryParse(input) ?? double.nan;
  if (fahrenheit.isNaN) {
    print('Input bukan angka.');
    return;
  }

  double celsius = (fahrenheit - 32) * 5 / 9;
  double reamur = (fahrenheit - 32) * 4 / 9;
  double kelvin = celsius + 273.15;

  print('\nHasil Konversi:');
  print('Celsius: ${celsius.toStringAsFixed(2)} °C');
  print('Reamur: ${reamur.toStringAsFixed(2)} °R');
  print('Kelvin: ${kelvin.toStringAsFixed(2)} K');
}
