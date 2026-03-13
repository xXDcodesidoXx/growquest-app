import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/profile_table.dart';

part 'profile_dao.g.dart';

@DriftAccessor(tables: [Profile])
class ProfileDao extends DatabaseAccessor<AppDatabase>
    with _$ProfileDaoMixin {
  ProfileDao(super.db);

  Stream<ProfileData?> watchProfile() =>
      (select(profile)..limit(1)).watchSingleOrNull();

  Future<ProfileData?> getProfile() =>
      (select(profile)..limit(1)).getSingleOrNull();

  Future<int> createProfile(ProfileCompanion entry) =>
      into(profile).insert(entry);

  Future<bool> updateProfile(ProfileCompanion entry) =>
      update(profile).replace(entry);

  Future<void> saveCurrentMonthToHistory() async {
    final p = await getProfile();
    if (p == null) return;

    final db = attachedDatabase;
    final year = p.currentMonthYear ~/ 100;
    final month = p.currentMonthYear % 100;
    final start = DateTime(year, month, 1);
    final end = month < 12
        ? DateTime(year, month + 1, 1)
        : DateTime(year + 1, 1, 1);

    final logs = await (db.select(db.activityLogs)
          ..where((l) => l.loggedAt.isBetweenValues(start, end)))
        .get();

    final activitiesCount = logs.length;
    final distinctActivities = logs.map((l) => l.activityId).toSet().length;

    await db.monthlyHistoryDao.insertMonth(MonthlyHistoryCompanion.insert(
      monthYear: p.currentMonthYear,
      totalXp: Value(p.monthlyXp),
      activitiesCount: Value(activitiesCount),
      maxStreak: Value(p.globalStreak),
      distinctActivities: Value(distinctActivities),
      levelReached: Value(0),
    ));
  }

  Future<void> resetMonthlyXp(int newMonthYear) async {
    final p = await getProfile();
    if (p == null) return;
    await updateProfile(p.toCompanion(true).copyWith(
          monthlyXp: const Value(0),
          currentMonthYear: Value(newMonthYear),
        ));
  }

  Future<void> addXp(int xp) async {
    final p = await getProfile();
    if (p == null) return;

    final now = DateTime.now();
    final currentMonthYear = now.year * 100 + now.month;

    int newMonthlyXp = p.monthlyXp + xp;
    if (p.currentMonthYear != currentMonthYear) {
      await saveCurrentMonthToHistory();
      newMonthlyXp = xp;
    }

    await updateProfile(p.toCompanion(true).copyWith(
          totalXpLifetime: Value(p.totalXpLifetime + xp),
          monthlyXp: Value(newMonthlyXp),
          currentMonthYear: Value(currentMonthYear),
        ));
  }

  Future<void> updateStreak(int newStreak, DateTime lastDate) async {
    final p = await getProfile();
    if (p == null) return;
    await updateProfile(p.toCompanion(true).copyWith(
          globalStreak: Value(newStreak),
          lastActivityDate: Value(lastDate),
        ));
  }
}
