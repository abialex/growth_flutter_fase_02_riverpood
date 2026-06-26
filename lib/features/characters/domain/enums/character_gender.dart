enum CharacterGender {
  female,
  male,
  genderless,
  unknown;

  static CharacterGender fromString(String value) {
    return switch (value.toLowerCase()) {
      'female' => CharacterGender.female,
      'male' => CharacterGender.male,
      'genderless' => CharacterGender.genderless,
      _ => CharacterGender.unknown,
    };
  }
}

extension CharacterGenderX on CharacterGender {
  String get label => switch (this) {
        CharacterGender.female => 'Femenino',
        CharacterGender.male => 'Masculino',
        CharacterGender.genderless => 'Sin género',
        CharacterGender.unknown => 'Desconocido',
      };
}
