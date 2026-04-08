import '../../core/database/database_type.dart';
import 'drift/drift_localization_datasource.dart';
import 'hive_localization_datasource.dart';
import 'localization_datasource.dart';

class LocalizationDataSourceFactory {
  static LocalizationDataSource create(DatabaseType type) {
    switch (type) {
      case DatabaseType.hive:
        return HiveLocalizationDataSource();
      case DatabaseType.drift:
        return DriftLocalizationDataSource();
      case DatabaseType.isar:
        throw UnimplementedError('Isar datasource ainda não foi implementado.');
    }
  }
}