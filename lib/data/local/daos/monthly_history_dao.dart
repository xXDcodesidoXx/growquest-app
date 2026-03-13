import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/monthly_history_table.dart';

part 'monthly_history_dao.g.dart';

@DriftAccessor(tables: [MonthlyHistory])
class MonthlyHistoryDao extends DatabaseAccessor<AppDatabase>
    with _$MonthlyHistoryDaoMixin {
  MonthlyHistoryDao(super.db);

  Future<List<MonthlyHistoryData>> getAll() =>
      (select(monthlyHistory)
            ..orderBy([(m) => OrderingTerm.desc(m.monthYear)]))
          .get();

  Future<MonthlyHistoryData?> getMonth(int monthYear) =>
      (select(monthlyHistory)..where((m) => m.monthYear.equals(monthYear)))
          .getSingleOrNull();

  Future<int> insertMonth(MonthlyHistoryCompanion entry) =>
      into(monthlyHistory).insertOnConflictUpdate(entry);
}
