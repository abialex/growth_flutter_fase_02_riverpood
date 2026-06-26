import '../entities/character.dart';

abstract class CharacterRepository {
  Future<List<Character>> getCharacters({
    String? name,
    String? status,
    String? species,
    String? type,
    String? gender,
  });
  Future<Character> getCharacterById(int id);
}
