import '../enums/character_gender.dart';
import '../enums/character_status.dart';
import 'character_location.dart';

class Character {
  final int id;
  final String name;
  final CharacterStatus status;
  final String species;
  final String type;
  final CharacterGender gender;
  final CharacterLocation origin;
  final CharacterLocation location;
  final String image;
  final List<String> episodes;
  final String url;
  final String created;

  const Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.origin,
    required this.location,
    required this.image,
    required this.episodes,
    required this.url,
    required this.created,
  });
}
