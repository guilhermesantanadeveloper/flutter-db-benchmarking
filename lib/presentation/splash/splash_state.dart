import 'package:equatable/equatable.dart';

enum SplashStatus {
  initial,
  loading,
  success,
  error,
}

enum StartupMode {
  cold,
  warm,
}

class SplashState extends Equatable {
  final SplashStatus status;
  final String? errorMessage;
  final int importedCount;
  final StartupMode? startupMode;
  final int dbInitMs;
  final int assetLoadMs;
  final int importMs;
  final bool didImport;

  const SplashState({
    this.status = SplashStatus.initial,
    this.errorMessage,
    this.importedCount = 0,
    this.startupMode,
    this.dbInitMs = 0,
    this.assetLoadMs = 0,
    this.importMs = 0,
    this.didImport = false,
  });

  SplashState copyWith({
    SplashStatus? status,
    String? errorMessage,
    int? importedCount,
    StartupMode? startupMode,
    int? dbInitMs,
    int? assetLoadMs,
    int? importMs,
    bool? didImport,
  }) {
    return SplashState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      importedCount: importedCount ?? this.importedCount,
      startupMode: startupMode ?? this.startupMode,
      dbInitMs: dbInitMs ?? this.dbInitMs,
      assetLoadMs: assetLoadMs ?? this.assetLoadMs,
      importMs: importMs ?? this.importMs,
      didImport: didImport ?? this.didImport,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    importedCount,
    startupMode,
    dbInitMs,
    assetLoadMs,
    importMs,
    didImport,
  ];
}