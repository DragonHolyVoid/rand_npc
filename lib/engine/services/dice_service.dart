import 'dart:math';

class DiceService {
  final Random _random = Random();

  int rollDie(int sides) {
    return _random.nextInt(sides) + 1; }

  int rollD4() => rollDie(4);
  int rollD6() => rollDie(6);
  int rollD8() => rollDie(8);
  int rollD10() => rollDie(10);
  int rollD12() => rollDie(12);
  int rollD20() => rollDie(20);

  int rollXdY(int numberOfDice, int dieSize) {
    int total = 0;

    for (int i = 0; i < numberOfDice; i++) {
      total += rollDie(dieSize); }

    return total;
  }

  int roll4d6DropLowest() {
    final rolls = [ rollD6(),rollD6(),rollD6(),rollD6() ];

    rolls.sort();

    return rolls[1] + rolls[2] + rolls[3];
  }
}