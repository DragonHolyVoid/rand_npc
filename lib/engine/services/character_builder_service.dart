import '../database/repositories/character_repo.dart';

class CharacterBuilderService {
  CharacterBuilderService(this._characterRepo);

  final CharacterRepository _characterRepo;

  Future<int> saveCharacter(Map<String,dynamic> character) async {
    return await _characterRepo.createCharacter(character); } 
}