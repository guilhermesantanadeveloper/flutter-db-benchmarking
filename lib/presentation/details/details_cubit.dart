import 'package:bloc/bloc.dart';

import '../../core/metrics/benchmark_logger.dart';
import '../../data/repository/localization_repository.dart';
import 'details_state.dart';

class DetailsCubit extends Cubit<DetailsState> {
  final LocalizationRepository repository;

  DetailsCubit(this.repository) : super(const DetailsState());

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    try {
      final titleWatch = Stopwatch()..start();
      final title = await repository.getValue(
        locale: 'pt-BR',
        namespace: 'details',
        key: 'title',
      );
      titleWatch.stop();
      BenchmarkLogger.log('lookup_details_title', titleWatch.elapsed);

      final partialWatch = Stopwatch()..start();
      final partial = await repository.getNamespace(
        locale: 'pt-BR',
        namespace: 'details',
        limit: 500,
      );
      partialWatch.stop();
      BenchmarkLogger.log(
        'read_details_namespace_partial',
        partialWatch.elapsed,
        extra: {'count': partial.length},
      );

      emit(
        state.copyWith(
          isLoading: false,
          title: title ?? 'Sem title',
          partialItems: partial.map((e) => '${e.key}: ${e.value}').toList(),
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