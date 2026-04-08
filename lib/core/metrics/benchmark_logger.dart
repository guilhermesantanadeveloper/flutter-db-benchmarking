import 'dart:developer' as developer;

class BenchmarkLogger {
  static void log(String label, Duration duration, {Map<String, Object?>? extra}) {
    final extras = extra == null
        ? ''
        : extra.entries.map((e) => '${e.key}=${e.value}').join(', ');

    developer.log(
      '[BENCHMARK] $label -> ${duration.inMilliseconds} ms ${extras.isNotEmpty ? "| $extras" : ""}',
      name: 'localization_benchmark',
    );
  }

  static void info(String message) {
    developer.log(
      '[INFO] $message',
      name: 'localization_benchmark',
    );
  }
}