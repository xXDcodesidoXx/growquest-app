import 'package:drift/drift.dart';

class Activities extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get description => text().nullable()();
  TextColumn get icon => text().withDefault(const Constant('🎯'))();
  TextColumn get colorHex => text().withDefault(const Constant('#6C63FF'))();
  IntColumn get difficulty => integer().withDefault(const Constant(1))(); // 1-5
  IntColumn get xpValue => integer().withDefault(const Constant(10))();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
