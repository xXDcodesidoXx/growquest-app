import 'package:drift/drift.dart';

class Profile extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get username => text().withLength(min: 1, max: 50)();
  TextColumn get displayName => text().nullable()();
  TextColumn get avatarUrl => text().nullable()();
  TextColumn get friendCode => text().unique()();
  IntColumn get totalXpLifetime => integer().withDefault(const Constant(0))();
  IntColumn get monthlyXp => integer().withDefault(const Constant(0))();
  IntColumn get currentMonthYear => integer()(); // YYYYMM
  IntColumn get globalStreak => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastActivityDate => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
