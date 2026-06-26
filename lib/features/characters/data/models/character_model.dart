import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/character.dart';
import '../../domain/enums/character_gender.dart';
import '../../domain/enums/character_status.dart';
import 'character_location_model.dart';

part 'character_model.freezed.dart';
part 'character_model.g.dart';

@freezed
abstract class CharacterModel with _$CharacterModel {
  const CharacterModel._();

  const factory CharacterModel({
    required int id,
    required String name,
    required String status,
    required String species,
    required String type,
    required String gender,
    required CharacterLocationModel origin,
    required CharacterLocationModel location,
    required String image,
    required List<String> episode,
    required String url,
    required String created,
  }) = _CharacterModel;

  factory CharacterModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterModelFromJson(json);

  Character toEntity() => Character(
        id: id,
        name: name,
        status: CharacterStatus.fromString(status),
        species: species,
        type: type,
        gender: CharacterGender.fromString(gender),
        origin: origin.toEntity(),
        location: location.toEntity(),
        image: image,
        episodes: episode,
        url: url,
        created: created,
      );
}
