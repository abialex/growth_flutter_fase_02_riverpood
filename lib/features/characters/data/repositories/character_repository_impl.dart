import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';
import '../datasources/character_remote_data_source.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final CharacterRemoteDataSource _dataSource;

  CharacterRepositoryImpl(this._dataSource);

  @override
  Future<List<Character>> getCharacters({
    String? name,
    String? status,
    String? species,
    String? type,
    String? gender,
  }) async {
    final models = await _dataSource.getCharacters(
      name: name,
      status: status,
      species: species,
      type: type,
      gender: gender,
    );
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Character> getCharacterById(int id) async {
    final model = await _dataSource.getCharacterById(id);
    return model.toEntity();
  }
}
