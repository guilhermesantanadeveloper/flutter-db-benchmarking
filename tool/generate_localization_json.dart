import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  await generate(
    filePath: 'assets/localizations/pt-BR/core.json',
    namespacePrefix: 'core',
    count: 3000,
    fixed: {
      'app_name': 'Localization Benchmark',
      'retry': 'Tentar novamente',
    },
  );

  await generate(
    filePath: 'assets/localizations/pt-BR/home.json',
    namespacePrefix: 'home',
    count: 30000,
    fixed: {
      'title': 'Home Title',
      'subtitle': 'Home Subtitle',
    },
  );

  await generate(
    filePath: 'assets/localizations/pt-BR/details.json',
    namespacePrefix: 'details',
    count: 5000,
    fixed: {
      'title': 'Details Title',
    },
  );
}

Future<void> generate({
  required String filePath,
  required String namespacePrefix,
  required int count,
  required Map<String, String> fixed,
}) async {
  final map = <String, String>{...fixed};

  for (int i = 1; i <= count; i++) {
    final index = i.toString().padLeft(5, '0');
    map['${namespacePrefix}_key_$index'] = 'Value for $namespacePrefix $index';
  }

  final file = File(filePath);
  await file.create(recursive: true);
  await file.writeAsString(
    const JsonEncoder.withIndent('  ').convert(map),
  );
}