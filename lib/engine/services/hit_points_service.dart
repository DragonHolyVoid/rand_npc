import '../../character/models/character_class.dart';

class HitPointsService {
  int calculateLevelOneHP(CharacterClass dndClass, int conScore) {
    final conMod = ((conScore - 10) / 2).floor();

    final hitDie = _parseHitDie(dndClass.hitDie);

    return hitDie + conMod;
  }

  int _parseHitDie(String hitDie) {
    return int.parse(hitDie.replaceFirst('D', ''));
  }
}