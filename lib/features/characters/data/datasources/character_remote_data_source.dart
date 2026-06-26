import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/api_exception.dart';
import '../../../../core/network/http_client.dart';
import '../models/character_model.dart';

class CharacterRemoteDataSource {
  final HttpClient _httpClient;

  CharacterRemoteDataSource(this._httpClient);

  Future<List<CharacterModel>> getCharacters({
    String? name,
    String? status,
    String? species,
    String? type,
    String? gender,
  }) async {
    final queryParameters = <String, dynamic>{
      if (name != null && name.isNotEmpty) 'name': name,
      if (status != null && status.isNotEmpty) 'status': status,
      if (species != null && species.isNotEmpty) 'species': species,
      if (type != null && type.isNotEmpty) 'type': type,
      if (gender != null && gender.isNotEmpty) 'gender': gender,
    };

    try {
      final response = await _httpClient.get(
        ApiConstants.characters,
        queryParameters: queryParameters.isNotEmpty ? queryParameters : null,
      );

      final results = response['results'] as List<dynamic>;
      return results
          .map((json) => CharacterModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on ApiException catch (error) {
      // La API retorna 404 cuando no hay resultados, no es un error real.
      if (error.statusCode == 404) return [];
      rethrow;
    }
  }

  Future<CharacterModel> getCharacterById(int characterId) async {
    final response = await _httpClient.get(
      '${ApiConstants.characters}/$characterId',
    );
    return CharacterModel.fromJson(response);
  }
}
