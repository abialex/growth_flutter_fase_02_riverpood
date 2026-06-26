import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/di.dart';
import '../../domain/entities/character.dart';

part 'character_detail_provider.g.dart';

@riverpod
Future<Character> characterDetail(Ref ref, int characterId) {
  return ref.read(characterRepositoryProvider).getCharacterById(characterId);
}
