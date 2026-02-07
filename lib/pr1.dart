import 'dart:math';

num? basicOperations(double a, double b, String op) {
  switch (op) {
    case "+":
      return a + b;
    case "-":
      return a - b;
    case "*":
      return a * b;
    case "/":
      return a / b;
    case "~/":
      return a ~/ b;
    case "%":
      return a % b;
    case "**":
      return pow(a, b);
    default:
      return null;
  }
}

bool? compare(double a, double b, String op) {
  switch (op) {
    case "==":
      return a == b;
    case "!=":
      return a!= b;
    case ">":
      return a > b;
    case "<":
      return a < b;
    case ">=":
      return a >= b;
    case "<=":
      return a <= b;
    default:
      return null;
  }
}

bool? logicOperations(bool a, bool b, String op) {
  switch(op) {
    case "&&":
      return a && b;
    case "||":
      return a || b;
    case "!1":
      return !a;
    case "!2":
      return !b;
    default:
      return null;
  }
}