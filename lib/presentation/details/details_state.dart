import 'package:equatable/equatable.dart';

class DetailsState extends Equatable {
  final bool isLoading;
  final String title;
  final List<String> partialItems;
  final String? errorMessage;

  const DetailsState({
    this.isLoading = false,
    this.title = '',
    this.partialItems = const [],
    this.errorMessage,
  });

  DetailsState copyWith({
    bool? isLoading,
    String? title,
    List<String>? partialItems,
    String? errorMessage,
  }) {
    return DetailsState(
      isLoading: isLoading ?? this.isLoading,
      title: title ?? this.title,
      partialItems: partialItems ?? this.partialItems,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [isLoading, title, partialItems, errorMessage];
}