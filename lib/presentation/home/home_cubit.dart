import 'package:bloc/bloc.dart';

import '../../core/metrics/benchmark_logger.dart';
import '../../core/metrics/benchmark_prefs.dart';
import '../../data/repository/localization_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final LocalizationRepository repository;
  final BenchmarkPrefs benchmarkPrefs;

  HomeCubit(this.repository, this.benchmarkPrefs) : super(const HomeState());

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    try {
      final titleWatch = Stopwatch()..start();
      final title = await repository.getValue(
        locale: 'pt-BR',
        namespace: 'home',
        key: 'title',
      );
      titleWatch.stop();
      BenchmarkLogger.log('lookup_home_title', titleWatch.elapsed);

      final subtitleWatch = Stopwatch()..start();
      final subtitle = await repository.getValue(
        locale: 'pt-BR',
        namespace: 'home',
        key: 'subtitle',
      );
      subtitleWatch.stop();
      BenchmarkLogger.log('lookup_home_subtitle', subtitleWatch.elapsed);

      final namespaceWatch = Stopwatch()..start();
      final partial = await repository.getNamespace(
        locale: 'pt-BR',
        namespace: 'home',
        limit: 500,
      );
      namespaceWatch.stop();
      BenchmarkLogger.log(
        'read_home_namespace_partial',
        namespaceWatch.elapsed,
        extra: {'count': partial.length},
      );

      final summary = await benchmarkPrefs.readSummary();

      emit(
        state.copyWith(
          isLoading: false,
          title: title ?? 'Sem title',
          subtitle: subtitle ?? 'Sem subtitle',
          sampleKeys: partial.map((e) => '${e.key}: ${e.value}').toList(),
          benchmarkSummary: summary,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> resetBenchmark() async {
    emit(state.copyWith(isLoading: true));

    try {
      await repository.clear();
      await benchmarkPrefs.reset();

      emit(
        state.copyWith(
          isLoading: false,
          benchmarkSummary: const {},
          sampleKeys: const [],
          title: '',
          subtitle: '',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}