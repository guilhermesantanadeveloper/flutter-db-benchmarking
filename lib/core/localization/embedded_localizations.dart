import 'dart:convert';

import 'package:flutter/services.dart';
import '../../domain/models/localization_entry.dart';

class EmbeddedLocalizations {
  static const _locale = 'pt-BR';

  static const Map<String, String> _namespaceAssets = {
    'core': 'assets/localizations/pt-BR/core.json',
    'home': 'assets/localizations/pt-BR/home.json',
    'details': 'assets/localizations/pt-BR/details.json'
  };

  String get locale => _locale;
  List<String> get availableNamespaces => _namespaceAssets.keys.toList();


  Future<List<LocalizationEntry>> loadAll() async {
    final allEntries = <LocalizationEntry>[];

    for (final entry in _namespaceAssets.entries) {
      final namespace = entry.key;
      final assetPath = entry.value;

      final raw = await rootBundle.loadString(assetPath);
      final map = jsonDecode(raw) as Map<String, dynamic>;

      map.forEach((key, value) {
        allEntries.add(
          LocalizationEntry(
              locale: _locale,
              namespace: namespace,
              key: key,
              value: value.toString())
        );
      });
    }

    return allEntries;
  }

  Future<List<LocalizationEntry>> loadNamespace(String namespace) async {
    final assetPath = _namespaceAssets[namespace];
    if (assetPath == null) {
      return [];
    }

    final raw = await rootBundle.loadString(assetPath);
    final map = jsonDecode(raw) as Map<String, dynamic>;

    return map.entries
        .map(
          (e) => LocalizationEntry(
        locale: _locale,
        namespace: namespace,
        key: e.key,
        value: e.value.toString(),
      ),
    ).toList();
  }
}