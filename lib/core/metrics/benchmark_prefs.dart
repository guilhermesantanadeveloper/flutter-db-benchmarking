import 'package:shared_preferences/shared_preferences.dart';

class BenchmarkPrefs {
  static const _hasImportedKey = 'benchmark_has_imported';
  static const _lastImportedCountKey = 'benchmark_last_imported_count';
  static const _lastImportMsKey = 'benchmark_last_import_ms';
  static const _lastDbInitMsKey = 'benchmark_last_db_init_ms';
  static const _lastAssetLoadMsKey = 'benchmark_last_asset_load_ms';
  static const _lastModeKey = 'benchmark_last_mode';

  Future<bool> hasImported() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_hasImportedKey) ?? false;
  }

  Future<void> markImported({
    required int importedCount,
    required int importMs,
    required int dbInitMs,
    required int assetLoadMs,
    required String mode,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hasImportedKey, true);
    await prefs.setInt(_lastImportedCountKey, importedCount);
    await prefs.setInt(_lastImportMsKey, importMs);
    await prefs.setInt(_lastDbInitMsKey, dbInitMs);
    await prefs.setInt(_lastAssetLoadMsKey, assetLoadMs);
    await prefs.setString(_lastModeKey, mode);
  }

  Future<void> markWarmStart({
    required int dbInitMs,
    required String mode,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastModeKey, mode);
    await prefs.setInt(_lastDbInitMsKey, dbInitMs);
  }

  Future<Map<String, Object?>> readSummary() async {
    final prefs = await SharedPreferences.getInstance();

    return {
      'hasImported': prefs.getBool(_hasImportedKey) ?? false,
      'lastImportedCount': prefs.getInt(_lastImportedCountKey),
      'lastImportMs': prefs.getInt(_lastImportMsKey),
      'lastDbInitMs': prefs.getInt(_lastDbInitMsKey),
      'lastAssetLoadMs': prefs.getInt(_lastAssetLoadMsKey),
      'lastMode': prefs.getString(_lastModeKey),
    };
  }

  Future<void> reset() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_hasImportedKey);
    await prefs.remove(_lastImportedCountKey);
    await prefs.remove(_lastImportMsKey);
    await prefs.remove(_lastDbInitMsKey);
    await prefs.remove(_lastAssetLoadMsKey);
    await prefs.remove(_lastModeKey);
  }
}