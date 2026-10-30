import '../character.dart';

abstract class CharacterRepository {
  Future<void> saveCharacter( Character character );
  Future<void> deleteCharacter( String characterId );
  Future<List<Character>> getCharacters();
  Future<Character?> getCharacter( String characterId );
  Future<void> updateCharacter( Character character );
  Future<List<Character>> getCharactersByCampaign( String campaignId );
}