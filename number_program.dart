import 'dart:io';

void main() {
  List<int> numbers = [];

  print('Please enter 6 whole numbers, one at a time:');

  for (int i = 0; i < 6; i++) {
    String input = stdin.readLineSync() ?? '';
    int number = int.tryParse(input) ?? 0;
    numbers.add(number);
  }

  int sumOfOdds = 0;
  int smallest = numbers[0];

  for (int num in numbers) {
    if (num % 2 != 0) {
      sumOfOdds += num;
    }

    if (num < smallest) {
      smallest = num;
    }
  }

  print('The sum of all odd numbers you entered is: $sumOfOdds');
  print('The smallest number you entered is: $smallest');
}