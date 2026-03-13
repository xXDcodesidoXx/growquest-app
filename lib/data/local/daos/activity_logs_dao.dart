import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/activity_logs_table.dart';
import '../tables/activities_table.dart';

part 'activity_logs_dao.g.dart';

class ActivityLogWithActivity {
  final ActivityLog log;
  final Activity activity;

  ActivityLogWithActivity(this.log, this.activity);
}

@DriftAccessor(tables: [ActivityLogs, Activities])
class ActivityLogsDao extends DatabaseAccessor<AppDatabase>
    with _$ActivityLogsDaoMixin {
  ActivityLogsDao(super.db);

  Future<int> insertLog(ActivityLogsCompanion entry) =>
      into(activityLogs).insert(entry);

  Stream<List<ActivityLog>> watchToday() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = start.add(const Duration(days: 1));
    return (select(activityLogs)
          ..where((l) => l.loggedAt.isBetweenValues(start, end))
          ..orderBy([(l) => OrderingTerm.desc(l.loggedAt)]))
        .watch();
  }

  Stream<List<ActivityLog>> watchWeek() {
    final now = DateTime.now();
    final start = now.subtract(Duration(days: now.weekday - 1));
    final weekStart = DateTime(start.year, start.month, start.day);
    return (select(activityLogs)
          ..where((l) => l.loggedAt.isBiggerOrEqualValue(weekStart))
          ..orderBy([(l) => OrderingTerm.desc(l.loggedAt)]))
        .watch();
  }

  Future<List<ActivityLog>> getLogsForMonth(int year, int month) {
    final start = DateTime(year, month, 1);
    final end = DateTime(year, month + 1, 1);
    return (select(activityLogs)
          ..where((l) => l.loggedAt.isBetweenValues(start, end)))
        .get();
  }

  Future<int> getTotalXpForMonth(int year, int month) async {
    final logs = await getLogsForMonth(year, month);
    return logs.fold<int>(0, (sum, l) => sum + l.totalXpEarned);
  }

  Future<int> getTotalActivitiesCount() async {
    final result = await activityLogs.count().getSingle();
    return result;
  }

  Future<int> getDistinctActivitiesCount() async {
    final query = selectOnly(activityLogs, distinct: true)
      ..addColumns([activityLogs.activityId]);
    final result = await query.get();
    return result.length;
  }

  Future<List<ActivityLog>> getRecentLogs({int limit = 20}) =>
      (select(activityLogs)
            ..orderBy([(l) => OrderingTerm.desc(l.loggedAt)])
            ..limit(limit))
          .get();

  Future<ActivityLog?> getLastLogForActivity(int activityId) =>
      (select(activityLogs)
            ..where((l) => l.activityId.equals(activityId))
            ..orderBy([(l) => OrderingTerm.desc(l.loggedAt)])
            ..limit(1))
          .getSingleOrNull();
}
