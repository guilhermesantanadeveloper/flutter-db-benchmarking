enum DatabaseType {
  hive,
  drift,
  isar,
}

extension DatabaseTypeX on DatabaseType {
  String get label {
    switch (this) {
      case DatabaseType.hive:
        return 'Hive';
      case DatabaseType.drift:
        return 'Drift';
      case DatabaseType.isar:
        return 'Isar';
    }
  }

  String get description {
    switch (this) {
      case DatabaseType.hive:
        return 'Key-value simples com chave composta';
      case DatabaseType.drift:
        return 'SQLite reativo com índice por locale/namespace/key';
      case DatabaseType.isar:
        return 'NoSQL local orientado a objetos';
    }
  }
}