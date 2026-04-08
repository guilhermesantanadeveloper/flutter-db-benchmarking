class AppMetricResult {
  final String name;
  final Duration duration;
  final Map<String, Object?> metadata;

  const AppMetricResult({
    required this.name,
    required this.duration,
    this.metadata = const {},
  });
}