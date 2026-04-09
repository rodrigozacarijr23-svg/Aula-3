import 'dart:io';
import 'dart:math';

void main() {
  print("======================================");
  print("   SISTEMA DE EXERCÍCIOS EM DART");
  print("======================================\n");

  // 1. Soma dos pares
  print("1) SOMA DOS NÚMEROS PARES");
  stdout.write("Digite N: ");
  int n = int.parse(stdin.readLineSync()!);

  int soma = 0;
  for (int i = 1; i <= n; i++) {
    if (i % 2 == 0) soma += i;
  }
  print("Resultado: $soma\n");

  // 2. Fatorial
  print("2) FATORIAL");
  stdout.write("Digite um número: ");
  int fatNum = int.parse(stdin.readLineSync()!);

  int fatorial = 1;
  for (int i = 1; i <= fatNum; i++) {
    fatorial *= i;
  }
  print("Resultado: $fatorial\n");

  // 3. Número primo
  print("3) VERIFICAÇÃO DE NÚMERO PRIMO");
  stdout.write("Digite um número: ");
  int primoNum = int.parse(stdin.readLineSync()!);

  bool ehPrimo = true;
  if (primoNum <= 1) ehPrimo = false;

  for (int i = 2; i <= sqrt(primoNum); i++) {
    if (primoNum % i == 0) {
      ehPrimo = false;
      break;
    }
  }

  print(ehPrimo ? "Resultado: É primo\n" : "Resultado: Não é primo\n");

  // 4. Palíndromo
  print("4) PALÍNDROMO");
  stdout.write("Digite uma palavra: ");
  String palavra = stdin.readLineSync()!;

  String invertida = palavra.split('').reversed.join('');
  if (palavra == invertida) {
    print("Resultado: É palíndromo\n");
  } else {
    print("Resultado: Não é palíndromo\n");
  }

  // 5. Temperatura
  print("5) CONVERSÃO DE TEMPERATURA");
  stdout.write("Digite Celsius: ");
  double c = double.parse(stdin.readLineSync()!);

  double f = (c * 9 / 5) + 32;
  print("Resultado: $f °F\n");

  // 6. IMC
  print("6) CÁLCULO DE IMC");
  stdout.write("Peso (kg): ");
  double peso = double.parse(stdin.readLineSync()!);

  stdout.write("Altura (m): ");
  double altura = double.parse(stdin.readLineSync()!);

  double imc = peso / (altura * altura);
  print("Resultado: IMC = ${imc.toStringAsFixed(2)}\n");

  // 7. Tabuada
  print("7) TABUADA");
  stdout.write("Digite um número: ");
  int tab = int.parse(stdin.readLineSync()!);

  print("\nTabuada de $tab:");
  for (int i = 1; i <= 10; i++) {
    print("$tab x $i = ${tab * i}");
  }

  print("\n======================================");
  print("        FIM DA EXECUÇÃO");
  print("======================================");
}