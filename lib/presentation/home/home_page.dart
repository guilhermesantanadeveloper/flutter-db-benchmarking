import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/database/database_type.dart';
import '../details/details_page.dart';
import '../splash/splash_page.dart';
import 'home_cubit.dart';
import 'home_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<HomeCubit>().load());
  }

  Future<void> _resetAndRestart(BuildContext context) async {
    await context.read<HomeCubit>().resetBenchmark();

    if (!mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const SplashPage()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final databaseType = RepositoryProvider.of<DatabaseType>(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.arrow_back)
        ),
        title: Text('Home - ${databaseType.label}'),
        actions: [
          IconButton(
            onPressed: () => _resetAndRestart(context),
            icon: const Icon(Icons.restart_alt),
            tooltip: 'Reset benchmark',
          ),
        ],
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.errorMessage != null) {
            return Center(child: Text('Erro: ${state.errorMessage}'));
          }

          final summary = state.benchmarkSummary;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Resumo do benchmark',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text('Banco: ${databaseType.label}'),
                      Text('Modo: ${summary['lastMode'] ?? '-'}'),
                      Text('Já importou: ${summary['hasImported'] ?? false}'),
                      Text('Qtd. importada: ${summary['lastImportedCount'] ?? '-'}'),
                      Text('DB init: ${summary['lastDbInitMs'] ?? '-'} ms'),
                      Text('Assets load: ${summary['lastAssetLoadMs'] ?? '-'} ms'),
                      Text('Importação: ${summary['lastImportMs'] ?? '-'} ms'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                state.title,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(state.subtitle),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const DetailsPage()),
                  );
                },
                child: const Text('Ir para detalhes'),
              ),
              const SizedBox(height: 24),
              const Text('Amostra de chaves do namespace home'),
              const SizedBox(height: 12),
              ...state.sampleKeys.map(
                    (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(item),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}