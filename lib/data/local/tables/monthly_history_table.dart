import 'package:drift/drift.dart';

class MonthlyHistory extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get monthYear => integer()(); // YYYYMM
  IntColumn get totalXp => integer().withDefault(const Constant(0))();
  IntColumn get activitiesCount => integer().withDefault(const Constant(0))();
  IntColumn get maxStreak => integer().withDefault(const Constant(0))();
  IntColumn get distinctActivities => integer().withDefault(const Constant(0))();
  IntColumn get levelReached => integer().withDefault(const Constant(1))();
}
