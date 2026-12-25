import 'dart:io';

class DatabaseBackupSupport {
  const DatabaseBackupSupport._();

  static File createPreMigrationBackup({
    required File databaseFile,
    required int fromVersion,
    required int toVersion,
  }) {
    if (!databaseFile.existsSync()) {
      throw StateError('Database file not found: ${databaseFile.path}');
    }

    final backupDirectory = Directory(
      '${databaseFile.parent.path}${Platform.pathSeparator}'
      'kitty_manager_backups',
    );
    backupDirectory.createSync(recursive: true);

    final timestamp = DateTime.now().toUtc().toIso8601String().replaceAll(
      ':',
      '-',
    );
    final backupFile = File(
      '${backupDirectory.path}${Platform.pathSeparator}'
      'kitty_manager-v$fromVersion-to-v$toVersion-$timestamp.sqlite',
    );
    databaseFile.copySync(backupFile.path);
    _pruneOldBackups(backupDirectory);
    return backupFile;
  }

  static void _pruneOldBackups(Directory backupDirectory) {
    final backups =
        backupDirectory
            .listSync()
            .whereType<File>()
            .where((file) => file.path.endsWith('.sqlite'))
            .toList()
          ..sort((left, right) => right.path.compareTo(left.path));

    for (final oldBackup in backups.skip(5)) {
      oldBackup.deleteSync();
    }
  }
}
