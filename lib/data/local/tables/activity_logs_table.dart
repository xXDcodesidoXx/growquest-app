import 'package:drift/drift.dart';
import 'activities_table.dart';

class ActivityLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get activityId =>
      integer().references(Activities, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get loggedAt => dateTime()();
  IntColumn get baseXp => integer()();
  RealColumn get streakMultiplier => real().withDefault(const Constant(1.0))();
  IntColumn get totalXpEarned => integer()();
  IntColumn get globalStreakAtLog => integer().withDefault(const Constant(0))();
  IntColumn get activityStreakAtLog => integer().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();
}
