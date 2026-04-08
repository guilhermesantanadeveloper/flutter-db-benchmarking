import 'package:drift/drift.dart';

import '../../../../domain/models/localization_entry.dart';
import '../localization_datasource.dart';
import 'drift_database.dart';

class DriftLocalizationDataSource implements LocalizationDataSource {
  AppDriftDatabase? _db;

  AppDriftDatabase _requireDb() {
    final db = _db;
    if (db == null) {
      throw StateError('DriftLocalizationDataSource not initialized. Call init() first.');
    }
    return db;
  }

  @override
  Future<void> init() async {
    _db ??= AppDriftDatabase();
    await _db!.customSelect('SELECT 1').getSingle();
  }

  @override
  Future<void> clear() async {
    final db = _requireDb();
    await db.delete(db.translations).go();
  }

  @override
  Future<void> saveAll(List<LocalizationEntry> entries) async {
    final db = _requireDb();

    await db.batch((batch) {
      batch.insertAllOnConflictUpdate(
        db.translations,
        entries.map((entry) {
          return TranslationsCompanion.insert(
            locale: entry.locale,
            namespace: entry.namespace,
            key: entry.key,
            value: entry.value,
          );
        }).toList(),
      );
    });
  }

  @override
  Future<String?> getValue({
    required String locale,
    required String namespace,
    required String key,
  }) async {
    final db = _requireDb();

    final query = db.select(db.translations)
      ..where((tbl) =>
      tbl.locale.equals(locale) &
      tbl.namespace.equals(namespace) &
      tbl.key.equals(key))
      ..limit(1);

    final row = await query.getSingleOrNull();
    return row?.value;
  }

  @override
  Future<List<LocalizationEntry>> getNamespace({
    required String locale,
    required String namespace,
    int? limit,
  }) async {
    final db = _requireDb();

    final query = db.select(db.translations)
      ..where((tbl) =>
      tbl.locale.equals(locale) &
      tbl.namespace.equals(namespace));

    if (limit != null) {
      query.limit(limit);
    }

    final rows = await query.get();

    return rows
        .map(
          (row) => LocalizationEntry(
        locale: row.locale,
        namespace: row.namespace,
        key: row.key,
        value: row.value,
      ),
    )
        .toList();
  }
}