import 'package:hive_flutter/hive_flutter.dart';

import '../../domain/models/localization_entry.dart';
import 'localization_datasource.dart';

class HiveLocalizationDataSource implements LocalizationDataSource {
  static const String _boxName = 'localizations_box';

  Box<Map>? _box;

  String _composeKey({
    required String locale,
    required String namespace,
    required String key,
  }) {
    return '$locale|$namespace|$key';
  }

  LocalizationEntry _mapToEntry(Map raw) {
    return LocalizationEntry(
      locale: raw['locale'] as String,
      namespace: raw['namespace'] as String,
      key: raw['key'] as String,
      value: raw['value'] as String,
    );
  }

  Map<String, dynamic> _entryToMap(LocalizationEntry entry) {
    return {
      'locale': entry.locale,
      'namespace': entry.namespace,
      'key': entry.key,
      'value': entry.value,
    };
  }

  @override
  Future<void> init() async {
    await Hive.initFlutter();

    if (Hive.isBoxOpen(_boxName)) {
      _box = Hive.box<Map>(_boxName);
      return;
    }

    _box = await Hive.openBox<Map>(_boxName);
  }

  @override
  Future<void> clear() async {
    final box = _requireBox();
    await box.clear();
    await box.flush();
  }

  @override
  Future<void> saveAll(List<LocalizationEntry> entries) async {
    final box = _requireBox();

    final Map<String, Map<String, dynamic>> records = {
      for (final entry in entries)
        _composeKey(
          locale: entry.locale,
          namespace: entry.namespace,
          key: entry.key,
        ): _entryToMap(entry),
    };

    await box.putAll(records);
    await box.flush();
  }

  @override
  Future<String?> getValue({
    required String locale,
    required String namespace,
    required String key,
  }) async {
    final box = _requireBox();

    final raw = box.get(
      _composeKey(
        locale: locale,
        namespace: namespace,
        key: key,
      ),
    );

    if (raw == null) return null;

    return raw['value'] as String?;
  }

  @override
  Future<List<LocalizationEntry>> getNamespace({
    required String locale,
    required String namespace,
    int? limit,
  }) async {
    final box = _requireBox();

    final results = <LocalizationEntry>[];

    for (final raw in box.values) {
      if (raw['locale'] == locale && raw['namespace'] == namespace) {
        results.add(_mapToEntry(raw));

        if (limit != null && results.length >= limit) {
          break;
        }
      }
    }

    return results;
  }

  Box<Map> _requireBox() {
    final box = _box;
    if (box == null) {
      throw StateError('HiveLocalizationDataSource not initialized. Call init() first.');
    }
    return box;
  }
}