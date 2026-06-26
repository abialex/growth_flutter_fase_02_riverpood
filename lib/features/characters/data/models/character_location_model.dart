import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/character_location.dart';

part 'character_location_model.freezed.dart';
part 'character_location_model.g.dart';

@freezed
abstract class CharacterLocationModel with _$CharacterLocationModel {
  const CharacterLocationModel._();

  const factory CharacterLocationModel({
    required String name,
    required String url,
  }) = _CharacterLocationModel;

  factory CharacterLocationModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterLocationModelFromJson(json);

  CharacterLocation toEntity() => CharacterLocation(name: name, url: url);
}
