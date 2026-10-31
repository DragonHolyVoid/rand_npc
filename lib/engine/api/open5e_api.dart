import 'api_client.dart';
import 'endpoints.dart';

class Open5EApi {
  final ApiClient _client;

  Open5EApi(this._client);

  // CHARACTER OPTIONS

  Future<Map<String, dynamic>> getSpecies() => _client.get(Open5EEndpoints.species);
  Future<Map<String, dynamic>> getClasses() => _client.get(Open5EEndpoints.classes);
  Future<Map<String, dynamic>> getBackgrounds() => _client.get(Open5EEndpoints.backgrounds);
  Future<Map<String, dynamic>> getFeats() => _client.get(Open5EEndpoints.feats);

  // SPELLS

  Future<Map<String, dynamic>> getSpells() => _client.get(Open5EEndpoints.spells);
  Future<Map<String, dynamic>> getSpellSchools() => _client.get(Open5EEndpoints.spellSchools);

  // CREATURES

  Future<Map<String, dynamic>> getCreatures() => _client.get(Open5EEndpoints.creatures);
  Future<Map<String, dynamic>> getCreatureTypes() => _client.get(Open5EEndpoints.creatureTypes);
  Future<Map<String, dynamic>> getCreatureSets() => _client.get(Open5EEndpoints.creatureSets);
  Future<Map<String, dynamic>> getEnvironments() => _client.get(Open5EEndpoints.environments);

  // ITEMS

  Future<Map<String, dynamic>> getItems() => _client.get(Open5EEndpoints.items);
  Future<Map<String, dynamic>> getItemSets() => _client.get(Open5EEndpoints.itemSets);
  Future<Map<String, dynamic>> getItemCategories() => _client.get(Open5EEndpoints.itemCategories);
  Future<Map<String, dynamic>> getItemRarities() => _client.get(Open5EEndpoints.itemRarities);
  Future<Map<String, dynamic>> getWeapons() => _client.get(Open5EEndpoints.weapons);
  Future<Map<String, dynamic>> getWeaponProperties() => _client.get(Open5EEndpoints.weaponProperties);
  Future<Map<String, dynamic>> getArmor() => _client.get(Open5EEndpoints.armor);

  // RULES

  Future<Map<String, dynamic>> getRules() => _client.get(Open5EEndpoints.rules);
  Future<Map<String, dynamic>> getRuleSets() => _client.get(Open5EEndpoints.ruleSets);
  Future<Map<String, dynamic>> getSkills() => _client.get(Open5EEndpoints.skills);
  Future<Map<String, dynamic>> getLanguages() => _client.get(Open5EEndpoints.languages);
  Future<Map<String, dynamic>> getDamageTypes() => _client.get(Open5EEndpoints.damageTypes);

  // SERVICES

  Future<Map<String, dynamic>> getServices() => _client.get(Open5EEndpoints.services);

  // SOURCES

  Future<Map<String, dynamic>> getDocuments() => _client.get(Open5EEndpoints.documents);
  Future<Map<String, dynamic>> getPublishers() => _client.get(Open5EEndpoints.publishers);
  Future<Map<String, dynamic>> getLicenses() => _client.get(Open5EEndpoints.licenses);
  Future<Map<String, dynamic>> getGameSystems() => _client.get(Open5EEndpoints.gameSystems);
}