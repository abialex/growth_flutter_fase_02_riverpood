import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

import '../constants/api_constants.dart';
import '../network/dio_client.dart';
import '../network/http_client.dart';
import '../../features/characters/data/datasources/character_remote_data_source.dart';
import '../../features/characters/data/repositories/character_repository_impl.dart';
import '../../features/characters/domain/repositories/character_repository.dart';

// ─── HTTP Client ──────────────────────────────────────────────────────────────

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  dio.interceptors.add(
    TalkerDioLogger(
      settings: const TalkerDioLoggerSettings(
        printRequestHeaders: false,
        printResponseHeaders: false,
        printResponseMessage: true,
      ),
    ),
  );

  return dio;
});

final httpClientProvider = Provider<HttpClient>((ref) {
  return DioClient(ref.watch(dioProvider));
});

// ─── Data Sources ─────────────────────────────────────────────────────────────

final characterRemoteDataSourceProvider = Provider<CharacterRemoteDataSource>(
  (ref) => CharacterRemoteDataSource(ref.watch(httpClientProvider)),
);

// final episodeRemoteDataSourceProvider = Provider<EpisodeRemoteDataSource>(
//   (ref) => EpisodeRemoteDataSource(ref.watch(httpClientProvider)),
// );

// final locationRemoteDataSourceProvider = Provider<LocationRemoteDataSource>(
//   (ref) => LocationRemoteDataSource(ref.watch(httpClientProvider)),
// );

// ─── Repositories ─────────────────────────────────────────────────────────────

final characterRepositoryProvider = Provider<CharacterRepository>(
  (ref) => CharacterRepositoryImpl(ref.watch(characterRemoteDataSourceProvider)),
);

// final episodeRepositoryProvider = Provider<EpisodeRepository>(
//   (ref) => EpisodeRepositoryImpl(ref.watch(episodeRemoteDataSourceProvider)),
// );

// final locationRepositoryProvider = Provider<LocationRepository>(
//   (ref) => LocationRepositoryImpl(ref.watch(locationRemoteDataSourceProvider)),
// );
