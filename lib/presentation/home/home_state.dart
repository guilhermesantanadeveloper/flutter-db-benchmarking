import 'package:equatable/equatable.dart';

class HomeState extends Equatable {
  final bool isLoading;
  final String title;
  final String subtitle;
  final List<String> sampleKeys;
  final String? errorMessage;
  final Map<String, Object?> benchmarkSummary;

  const HomeState({
    this.isLoading = false,
    this.title = '',
    this.subtitle = '',
    this.sampleKeys = const [],
    this.errorMessage,
    this.benchmarkSummary = const {},
  });

  HomeState copyWith({
    bool? isLoading,
    String? title,
    String? subtitle,
    List<String>? sampleKeys,
    String? errorMessage,
    Map<String, Object?>? benchmarkSummary,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      sampleKeys: sampleKeys ?? this.sampleKeys,
      errorMessage: errorMessage ?? this.errorMessage,
      benchmarkSummary: benchmarkSummary ?? this.benchmarkSummary,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    title,
    subtitle,
    sampleKeys,
    errorMessage,
    benchmarkSummary,
  ];
}