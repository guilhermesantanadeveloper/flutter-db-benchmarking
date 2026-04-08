import 'package:database_comparison/domain/models/localization_entry.dart';

abstract class LocalizationDataSource {
  Future<void> init();
  Future<void> clear();
  Future<void> saveAll(List<LocalizationEntry> entries);

  Future<String?> getValue({
    required String locale,
    required String namespace,
    required String key
  });

  Future<List<LocalizationEntry>> getNamespace({
    required String locale,
    required String namespace,
    int? limit
  });
}