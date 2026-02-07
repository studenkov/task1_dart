import 'dart:io';
import 'package:pr1/pr1.dart';

late int? choice;

void menu() {
  do {
    print("1. Базовые операции");
    print("2. Сравнение чисел");
    print("3. Логические операции");
    stdout.write("Выберите действие: ");
    choice = int.tryParse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        stdout.write("Введите первое число: ");
        double a = double.parse(stdin.readLineSync()!);
        stdout.write("Введите второе число: ");
        double b = double.parse(stdin.readLineSync()!);
        stdout.write("Введите оператор (+, -, *, /, ~/, %, **): ");
        String op = stdin.readLineSync()!;

        num? result = basicOperations(a, b, op);
        if (result != null) {
          print("Результат: $result");
        }
        else {
          print("Ошибка");
        }
        break;
      case 2:
        stdout.write("Введите первое число: ");
        double a = double.parse(stdin.readLineSync()!);
        stdout.write("Введите второе число: ");
        double b = double.parse(stdin.readLineSync()!);
        stdout.write("Введите оператор (==, !=, >, <, >=, <=): ");
        String op = stdin.readLineSync()!;

        bool? result = compare(a, b, op);
        if (result != null) {
          print("Результат: $result");
        }
        else {
          print("Ошибка");
        }
        break;
      case 3:
        stdout.write("Введите первое булево значение: ");
        bool a = bool.parse(stdin.readLineSync()!);
        stdout.write("Введите второе булево значение: ");
        bool b = bool.parse(stdin.readLineSync()!);
        stdout.write("Введите оператор (&&, ||, !1, !2): ");
        String op = stdin.readLineSync()!;
        bool? result = logicOperations(a, b, op);

        if (result != null) {
          print("Результат: $result");
        }
        else {
          print("Ошибка");
        }
        break;
      default:
        print("Неверный выбор");
        break;
    }
    print("");
  } while (choice != 0);
}