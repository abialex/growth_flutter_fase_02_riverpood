import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/di.dart';
import '../../domain/entities/character.dart';

part 'character_list_provider.g.dart';

@riverpod
class CharacterList extends _$CharacterList {
  Timer? _debounceTimer;
  String _currentName = '';
  String? _currentStatus;
  String? _currentSpecies;
  String? _currentType;
  String? _currentGender;

  @override
  Future<List<Character>> build() async {
    ref.onDispose(() => _debounceTimer?.cancel());
    return _fetchCharacters();
  }

  Future<List<Character>> _fetchCharacters() {
    return ref.read(characterRepositoryProvider).getCharacters(
          name: _currentName.isEmpty ? null : _currentName,
          status: _currentStatus,
          species: _currentSpecies,
          type: _currentType,
          gender: _currentGender,
        );
  }

  void onSearch(String name) {
    _currentName = name;
    _debounceTimer?.cancel();
    state = const AsyncValue.loading();
    _debounceTimer = Timer(
      const Duration(milliseconds: 500),
      () async {
        state = await AsyncValue.guard(_fetchCharacters);
      },
    );
  }

  Future<void> onRetry() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(_fetchCharacters);
  }
}
