import 'dart:math';

class NameGenerator {

  static final Random _random = Random();

  static String generate(String race) {
    switch (race.toLowerCase()) {
      case 'elf': return _generateElfName();
      case 'dwarf': return _generateDwarfName();
      case 'dragonborn': return _generateDBName();
      case 'gnome': return _generateGnomeName();
      case 'half-elf': return _generateHEName();
      case 'half-orc': return _generateHOName();
      case 'halfling': return _generateHalflingName();
      case 'tiefling': return _generateTieflingName();
      default: return _generateHumanName();
    }
  }

  static String _pick(List<String> list) {
    return list[_random.nextInt(list.length)];
  }

  static String _generateElfName(){
    const prefixes = [ 'Ae', 'Ara', 'Eli', 'Lia', 'Syl', 'Tha', 'Val', 'Fae'];
    const middles = [ 'lan', 'riel', 'thir', 'wyn', 'nor', 'dor', 'vian'];
    const endings = [ 'a', 'iel', 'ion', 'is', 'or', 'eth'];

    return _pick(prefixes) + _pick(middles) + _pick(endings);
  }

  static String _generateDwarfName() {
    const starts = [ 'Brok', 'Thor', 'Dur', 'Gar', 'Mor', 'Bal', 'Dor'];
    const ends =  [ 'in', 'ar', 'grim', 'rak', 'din', 'gar', 'drum'];

    return _pick(starts) + _pick(ends);
  }

  static String _generateDBName() {
    const prefixes = [ 'Ara', 'Bal', 'Don', 'Ghesh', 'Hesk', 'Kriv', 'Med', 'Nad', 'Pand', 'Rhog', 'Tor', 'Uad'];
    const middles = [ 'ar', 'ash', 'eth', 'ir', 'or', 'rax', 'gar'];
    const endings = [ 'jhan', 'thar', 'drax', 'mir', 'vull', 'ash', 'ion'];

    return _pick(prefixes) + _pick(middles) + _pick(endings);
  }

  static String _generateGnomeName() {
    const firstparts = [ 'Bim', 'Fizz', 'Nib', 'Pip', 'Tink', 'Wob', 'Zook', 'Dab'];
    const secondparts = [ 'ble', 'wick', 'nock', 'leton', 'whistle', 'spark', 'gear'];
    const surname = [ 'Cogspinner', 'Nimblefoot', 'Geargrin', 'Wobblecog', 'Brightspark', 'Copperpot'];

    return '${_pick(firstparts)} ${_pick(secondparts)} ${_pick(surname)}';
  }

  static String _generateHEName() {
    const last = [ 'Backwood', 'Riverstone', 'Ashford', 'Briar', 'Stormwind', 'Silverlake'];
    return '${_generateElfName()} ${_pick(last)}';
  }

  static String _generateHOName() {
    const starts = [ 'Gor', 'Thok', 'Mug', 'Rag', 'Dur', 'Ur', 'Karg'];
    const ends = [ 'nak', 'gash', 'ruk', 'mog', 'thar', 'zug', 'ash'];

    return _pick(starts) + _pick(ends);
  }

  static String _generateHalflingName() {
    const first = [ 'Pip', 'Rosie', 'Milo', 'Tilly', 'Sam', 'Poppy'];
    const last = [ 'Goodbarrel', 'Tealeaf', 'Brushgather', 'Hilltopple', 'Underbough'];

    return '${_pick(first)} ${_pick(last)}';
  }

  static String _generateTieflingName() {
    if (_random.nextBool()) {
      return _generateVirtueName();
    }
    return _generateInfernalName();
  }

  static String _generateVirtueName() {
    const virtue = [ 'Hope', 'Glory', 'Despair', 'Justice', 'Mercy', 'Patience', 'Fear', 'Sorrow', 'Valor', 'Triumph', 'Misery', 'Wonder'];

    return _pick(virtue);
  }

  static String _generateInfernalName() {
    const starts = [ 'Aza', 'Bel', 'Feri', 'Levi', 'Mala', 'Neme', 'Zar'];
    const middles = [ 'ra', 'zi', 'the', 'vra', 'sha', 'ryl'];
    const ends = [ 'th', 'iel', 'ra', 'xis', 'on', 'eth'];

    return _pick(starts) + _pick(middles) + _pick(ends);
  }

  static String _generateHumanName() {
    const first = [ 'Alden', 'Rowan', 'Elara', 'Cedric', 'Lena', 'Marcus', 'Diana'];
    const last = [ 'Backwood', 'Riverstone', 'Ashford', 'Briar', 'Stormwind', 'Silverlake'];

    return '${_pick(first)} ${_pick(last)}';
  }
}