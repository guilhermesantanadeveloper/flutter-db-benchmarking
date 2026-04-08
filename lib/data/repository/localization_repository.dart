import '../../domain/models/localization_entry.dart';
import '../datasource/localization_datasource.dart';

class LocalizationRepository {
  final LocalizationDataSource dataSource;

  LocalizationRepository(this.dataSource);

  Future<void> init() => dataSource.init();

  Future<void> clear() => dataSource.clear();

  Future<void> saveAll(List<LocalizationEntry> entries) {
    return dataSource.saveAll(entries);
  }

  Future<String?> getValue({
    required String locale,
    required String namespace,
    required String key,
  }) {
    return dataSource.getValue(
      locale: locale,
      namespace: namespace,
      key: key,
    );
  }

  Future<List<LocalizationEntry>> getNamespace({
    required String locale,
    required String namespace,
    int? limit,
  }) {
    return dataSource.getNamespace(
      locale: locale,
      namespace: namespace,
      limit: limit,
    );
  }
}