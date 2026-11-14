import 'dart:math';

class NameGenerationService {
  final Random _random = Random();

  static const _names = [
    'Aric',
    'Borin',
    'Lyra',
    'Thorne',
    'Kael',
    'Mira'
  ];

  String generateName() {
    return _names[_random.nextInt(_names.length)];
  }
}