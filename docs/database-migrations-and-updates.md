# Database Migrations and Application Updates

## Current storage

- Flutter/Dart: Flutter 3.50.2 and Dart 3.14.2.
- Local database: Drift 2.36.0 backed by SQLite.
- Database name: `kitty_manager.sqlite`.
- Drift database location: the application's documents directory on Android and iOS.
- Current Drift schema version: 2.
- Secure settings: `flutter_secure_storage` for the app-lock PIN and lock state.
- No Hive, Isar, sqflite, or SharedPreferences storage is currently used.

## Update behavior

Android and iOS application updates keep the existing app sandbox and database files when the
platform identifier and signing identity remain unchanged.

- Android application ID: `com.example.kitty_manager`.
- iOS bundle identifier: `com.example.kittyManager`.
- Android release currently uses the debug signing configuration. A production release must use
  a persistent release keystore.
- iOS signing and distribution are managed through Xcode and Apple provisioning.
- The application version is `1.0.0+1` in `pubspec.yaml`. Android uses `1.0.0` and build number
  `1`; iOS uses the corresponding build name and build number.

Android release builds can use `android/key.properties` with `storeFile`, `storePassword`,
`keyAlias`, and `keyPassword`. Keep this file outside source control and keep the same
keystore for every published update.

Do not change the Android application ID or iOS bundle identifier. Do not replace the Android
release keystore or iOS distribution certificate/team when producing an update for an already
published app.

## Migration safety

Before Drift migrates an older database, the app creates a pre-migration copy in:

`<database directory>/kitty_manager_backups/`

The app retains the five newest backups. Existing data is never cleared as part of migration.
Migration is transaction-managed by Drift where supported. Unsupported future schemas stop
startup instead of resetting or overwriting data.

After opening, the app:

- enables SQLite foreign-key enforcement;
- validates SQLite integrity with `PRAGMA integrity_check`;
- does not run a destructive migration automatically;
- preserves secure-storage values used by app lock and settings.

## Adding a future schema migration

1. Increment `_databaseSchemaVersion` in `lib/core/database/app_database.dart`.
2. Update the Drift table definitions and regenerate generated code with
   `dart run build_runner build --delete-conflicting-outputs`.
3. Add a bounded migration branch in `onUpgrade` for each supported `from` version.
4. Use `migrator.addColumn`, `migrator.createIndex`, `migrator.createTable`, or idempotent
   SQL only for additive migrations.
5. Preserve legacy values and use defaults for missing fields.
6. Never add an automatic database deletion or table recreation for normal migrations.
7. Add record-count and integrity tests for the old and new schemas.

## Validation

```powershell
flutter pub get
dart format lib test integration_test
flutter test
flutter analyze lib test integration_test
flutter build apk --release --build-name 1.0.1 --build-number 2
flutter build ipa --build-name 1.0.1 --build-number 2
```

Before publishing:

- verify upgrade installation using the same Android application ID and release keystore;
- verify upgrade installation using the same iOS bundle identifier and distribution signing;
- test with representative small and thousands-of-record databases;
- compare table record counts, balances, payment totals, and preference values before and after;
- test migration interruption and failure recovery from the backup directory;
- test that a database from a newer unsupported schema produces an error instead of reset.
