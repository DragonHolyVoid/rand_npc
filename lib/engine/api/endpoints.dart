class Open5EEndpoints {
  static const String baseUrl = 'https://api.open5e.com/v2';

  // =========================
  // Search
  // =========================

  static const String search = '/search';

  // =========================
  // Character Options
  // =========================

  static const String species = '/species';
  static const String classes = '/classes';
  static const String backgrounds = '/backgrounds';
  static const String feats = '/feats';

  // =========================
  // Magic
  // =========================

  static const String spells = '/spells';
  static const String spellSchools = '/spellschools';

  // =========================
  // Creatures
  // =========================

  static const String creatures = '/creatures';
  static const String creatureTypes = '/creaturetypes';
  static const String creatureSets = '/creaturesets';
  static const String environments = '/environments';

  // =========================
  // Equipment
  // =========================

  static const String items = '/items';
  static const String itemSets = '/itemsets';
  static const String itemCategories = '/itemcategories';
  static const String itemRarities = '/itemrarities';

  static const String weapons = '/weapons';
  static const String weaponProperties = '/weaponproperties';

  static const String armor = '/armor';

  // =========================
  // Rules
  // =========================

  static const String rules = '/rules';
  static const String ruleSets = '/rulesets';

  static const String skills = '/skills';
  static const String languages = '/languages';
  static const String damageTypes = '/damagetypes';

  // =========================
  // Services
  // =========================

  static const String services = '/services';

  // =========================
  // Sources / Metadata
  // =========================

  static const String documents = '/documents';
  static const String publishers = '/publishers';
  static const String licenses = '/licenses';
  static const String gameSystems = '/gamesystems';

  // =========================
  // Reference Data
  // =========================

  static const String enums = '/enums';
}