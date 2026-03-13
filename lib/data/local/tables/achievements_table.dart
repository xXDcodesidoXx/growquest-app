import 'package:drift/drift.dart';

class UserAchievements extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get achievementId => text()();
  IntColumn get currentProgress => integer().withDefault(const Constant(0))();
  BoolColumn get isUnlocked => boolean().withDefault(const Constant(false))();
  DateTimeColumn get unlockedAt => dateTime().nullable()();
}
