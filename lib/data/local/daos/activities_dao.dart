import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/activities_table.dart';

part 'activities_dao.g.dart';

@DriftAccessor(tables: [Activities])
class ActivitiesDao extends DatabaseAccessor<AppDatabase>
    with _$ActivitiesDaoMixin {
  ActivitiesDao(super.db);

  Stream<List<Activity>> watchAll() =>
      (select(activities)..where((a) => a.isDeleted.equals(false))).watch();

  Future<List<Activity>> getAll() =>
      (select(activities)..where((a) => a.isDeleted.equals(false))).get();

  Future<Activity?> getById(int id) =>
      (select(activities)..where((a) => a.id.equals(id))).getSingleOrNull();

  Future<int> insertActivity(ActivitiesCompanion entry) =>
      into(activities).insert(entry);

  Future<bool> updateActivity(ActivitiesCompanion entry) =>
      update(activities).replace(entry);

  Future<int> deleteActivity(int id) =>
      (delete(activities)..where((a) => a.id.equals(id))).go();

  Future<void> softDelete(int id) => (update(activities)
        ..where((a) => a.id.equals(id)))
      .write(const ActivitiesCompanion(isDeleted: Value(true)));
}
