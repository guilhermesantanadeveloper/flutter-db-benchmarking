import 'package:bloc/bloc.dart';

import '../../core/localization/embedded_localizations.dart';
import '../../core/metrics/benchmark_logger.dart';
import '../../core/metrics/benchmark_prefs.dart';
import '../../data/repository/localization_repository.dart';
import 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final LocalizationRepository repository;
  final EmbeddedLocalizations embeddedLocalizations;
  final BenchmarkPrefs benchmarkPrefs;

  SplashCubit({
    required this.repository,
    required this.embeddedLocalizations,
    required this.benchmarkPrefs,
  }) : super(const SplashState());

  Future<void> bootstrap() async {
    BenchmarkLogger.info('Splash bootstrap started');
    emit(state.copyWith(status: SplashStatus.loading));

    try {
      final dbInitWatch = Stopwatch()..start();
      await repository.init();
      dbInitWatch.stop();
      BenchmarkLogger.log('db_init', dbInitWatch.elapsed);

      final alreadyImported = await benchmarkPrefs.hasImported();

      if (alreadyImported) {
        BenchmarkLogger.info('Warm startup detected: skipping import');

        await benchmarkPrefs.markWarmStart(
          dbInitMs: dbInitWatch.elapsedMilliseconds,
          mode: 'warm',
        );

        emit(
          state.copyWith(
            status: SplashStatus.success,
            startupMode: StartupMode.warm,
            importedCount: 0,
            dbInitMs: dbInitWatch.elapsedMilliseconds,
            assetLoadMs: 0,
            importMs: 0,
            didImport: false,
          ),
        );
        return;
      }

      BenchmarkLogger.info('Cold startup detected: importing embedded assets');

      final assetLoadWatch = Stopwatch()..start();
      final entries = await embeddedLocalizations.loadAll();
      assetLoadWatch.stop();
      BenchmarkLogger.log(
        'embedded_assets_load',
        assetLoadWatch.elapsed,
        extra: {'count': entries.length},
      );

      final importWatch = Stopwatch()..start();
      await repository.saveAll(entries);
      importWatch.stop();
      BenchmarkLogger.log(
        'bulk_save_all',
        importWatch.elapsed,
        extra: {'count': entries.length},
      );

      await benchmarkPrefs.markImported(
        importedCount: entries.length,
        importMs: importWatch.elapsedMilliseconds,
        dbInitMs: dbInitWatch.elapsedMilliseconds,
        assetLoadMs: assetLoadWatch.elapsedMilliseconds,
        mode: 'cold',
      );

      emit(
        state.copyWith(
          status: SplashStatus.success,
          startupMode: StartupMode.cold,
          importedCount: entries.length,
          dbInitMs: dbInitWatch.elapsedMilliseconds,
          assetLoadMs: assetLoadWatch.elapsedMilliseconds,
          importMs: importWatch.elapsedMilliseconds,
          didImport: true,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: SplashStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> resetBenchmark() async {
    emit(state.copyWith(status: SplashStatus.loading));

    try {
      await repository.init();
      await repository.clear();
      await benchmarkPrefs.reset();

      emit(const SplashState(status: SplashStatus.initial));
    } catch (e) {
      emit(
        state.copyWith(
          status: SplashStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}