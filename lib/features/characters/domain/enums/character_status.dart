import 'package:flutter/material.dart';

enum CharacterStatus {
  alive,
  dead,
  unknown;

  static CharacterStatus fromString(String value) {
    return switch (value.toLowerCase()) {
      'alive' => CharacterStatus.alive,
      'dead' => CharacterStatus.dead,
      _ => CharacterStatus.unknown,
    };
  }
}

extension CharacterStatusX on CharacterStatus {
  Color get color => switch (this) {
        CharacterStatus.alive => const Color(0xFF55CC44),
        CharacterStatus.dead => const Color(0xFFD63D2E),
        CharacterStatus.unknown => const Color(0xFF9E9E9E),
      };

  String get label => switch (this) {
        CharacterStatus.alive => 'Vivo',
        CharacterStatus.dead => 'Muerto',
        CharacterStatus.unknown => 'Desconocido',
      };
}
