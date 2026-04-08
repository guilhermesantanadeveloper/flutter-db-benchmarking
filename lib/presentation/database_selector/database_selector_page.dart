import 'package:flutter/material.dart';

import '../../app/app.dart';
import '../../core/database/database_type.dart';
import '../../data/datasource/localization_datasource_factory.dart';

class DatabaseSelectorPage extends StatelessWidget {
  const DatabaseSelectorPage({super.key});

  void _openBenchmark(BuildContext context, DatabaseType type) {
    try {
      final dataSource = LocalizationDataSourceFactory.create(type);

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => BenchmarkApp(
            dataSource: dataSource,
            databaseType: type,
          ),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Banco ainda não disponível: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final types = DatabaseType.values;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Selecionar banco'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: types.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final type = types[index];

          return Card(
            child: ListTile(
              title: Text(type.label),
              subtitle: Text(type.description),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _openBenchmark(context, type),
            ),
          );
        },
      ),
    );
  }
}