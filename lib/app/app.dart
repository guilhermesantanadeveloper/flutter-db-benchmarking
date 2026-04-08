import 'package:database_comparison/core/database/database_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/localization/embedded_localizations.dart';
import '../core/metrics/benchmark_prefs.dart';
import '../data/datasource/localization_datasource.dart';
import '../data/repository/localization_repository.dart';
import '../presentation/details/details_cubit.dart';
import '../presentation/home/home_cubit.dart';
import '../presentation/splash/splash_cubit.dart';
import '../presentation/splash/splash_page.dart';

class BenchmarkApp extends StatelessWidget {
  final LocalizationDataSource dataSource;
  final DatabaseType databaseType;

  const BenchmarkApp({
    super.key,
    required this.dataSource,
    required this.databaseType
  });

  @override
  Widget build(BuildContext context) {
    final repository = LocalizationRepository(dataSource);
    final embedded = EmbeddedLocalizations();
    final benchmarkPrefs = BenchmarkPrefs();

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: repository),
        RepositoryProvider.value(value: embedded),
        RepositoryProvider.value(value: benchmarkPrefs),
        RepositoryProvider.value(value: databaseType),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => SplashCubit(
              repository: repository,
              embeddedLocalizations: embedded,
              benchmarkPrefs: benchmarkPrefs,
            ),
          ),
          BlocProvider(create: (_) => HomeCubit(repository, benchmarkPrefs)),
          BlocProvider(create: (_) => DetailsCubit(repository)),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Localization Benchmark',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
            useMaterial3: true,
          ),
          home: const SplashPage(),
        ),
      ),
    );
  }
}