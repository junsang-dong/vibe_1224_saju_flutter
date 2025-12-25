import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../storage/readings_repository.dart';
import '../storage/settings_repository.dart';
import '../saju_engine/saju_engine.dart';
import '../saju_engine/placeholder_saju_engine.dart';
import '../saju_engine/text_generator.dart';
import '../models/saju_models.dart';
import '../models/app_settings.dart';
import 'package:uuid/uuid.dart';

/// Readings Repository Provider
final readingsRepositoryProvider = FutureProvider<ReadingsRepository>((ref) async {
  final repo = ReadingsRepository();
  await repo.init();
  return repo;
});

/// Settings Repository Provider
final settingsRepositoryProvider = FutureProvider<SettingsRepository>((ref) async {
  final repo = SettingsRepository();
  await repo.init();
  return repo;
});

/// Saju Engine Provider
final sajuEngineProvider = Provider<SajuEngine>((ref) {
  final textGenerator = TextGenerator();
  return PlaceholderSajuEngine(textGenerator);
});

/// Settings Provider
final settingsProvider = FutureProvider<AppSettings>((ref) async {
  final repoAsync = ref.watch(settingsRepositoryProvider);
  return repoAsync.when(
    data: (repo) => repo.getSettings(),
    loading: () => const AppSettings(),
    error: (_, __) => const AppSettings(),
  );
});

/// Readings List Provider
final readingsListProvider = FutureProvider<List<StoredReading>>((ref) async {
  final repoAsync = ref.watch(readingsRepositoryProvider);
  return repoAsync.when(
    data: (repo) => repo.getAllReadings(),
    loading: () => <StoredReading>[],
    error: (_, __) => <StoredReading>[],
  );
});

/// Recent Readings Provider (최대 3개)
final recentReadingsProvider = FutureProvider<List<StoredReading>>((ref) async {
  final repoAsync = ref.watch(readingsRepositoryProvider);
  return repoAsync.when(
    data: (repo) => repo.getRecentReadings(3),
    loading: () => <StoredReading>[],
    error: (_, __) => <StoredReading>[],
  );
});

/// Reading Generator Provider
final readingGeneratorProvider = FutureProvider<ReadingGenerator>((ref) async {
  final engine = ref.read(sajuEngineProvider);
  final readingsRepoAsync = ref.watch(readingsRepositoryProvider);
  return readingsRepoAsync.when(
    data: (readingsRepo) => ReadingGenerator(engine, readingsRepo),
    loading: () => throw Exception('Repository not initialized'),
    error: (_, __) => throw Exception('Repository initialization failed'),
  );
});

/// Reading Generator 클래스
class ReadingGenerator {
  final SajuEngine _engine;
  final ReadingsRepository _readingsRepo;
  final _uuid = const Uuid();

  ReadingGenerator(this._engine, this._readingsRepo);

  /// 사주 생성
  SajuReading generate(SajuInput input) {
    return _engine.generate(input);
  }

  /// 사주 저장
  Future<StoredReading> saveReading(SajuReading reading) async {
    final stored = StoredReading(
      id: _uuid.v4(),
      createdAt: DateTime.now(),
      input: reading.input,
      reading: reading,
    );
    
    await _readingsRepo.saveReading(stored);
    return stored;
  }
}

