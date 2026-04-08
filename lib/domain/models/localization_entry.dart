class LocalizationEntry {
  final String locale;
  final String namespace;
  final String key;
  final String value;

  const LocalizationEntry({
    required this.locale,
    required this.namespace,
    required this.key,
    required this.value,
  });

  @override
  String toString() {
    return 'LocalizationEntry (locale: $locale, namespace: $namespace, key: $key, value: $value';
  }
}