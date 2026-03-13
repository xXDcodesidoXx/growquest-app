import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/achievements_table.dart';

part 'achievements_dao.g.dart';

@DriftAccessor(tables: [UserAchievements])
class AchievementsDao extends DatabaseAccessor<AppDatabase>
    with _$AchievementsDaoMixin {
  AchievementsDao(super.db);

  Stream<List<UserAchievement>> watchAll() =>
      select(userAchievements).watch();

  Future<List<UserAchievement>> getAll() =>
      select(userAchievements).get();

  Future<UserAchievement?> getByAchievementId(String achievementId) =>
      (select(userAchievements)
            ..where((a) => a.achievementId.equals(achievementId)))
          .getSingleOrNull();

  Future<void> upsertProgress(String achievementId, int progress) async {
    final existing = await getByAchievementId(achievementId);
    if (existing == null) {
      await into(userAchievements).insert(UserAchievementsCompanion.insert(
        achievementId: achievementId,
        currentProgress: Value(progress),
      ));
    } else {
      await (update(userAchievements)
            ..where((a) => a.achievementId.equals(achievementId)))
          .write(UserAchievementsCompanion(
        currentProgress: Value(progress),
      ));
    }
  }

  Future<void> unlock(String achievementId) async {
    final now = DateTime.now();
    await (update(userAchievements)
          ..where((a) => a.achievementId.equals(achievementId)))
        .write(UserAchievementsCompanion(
      isUnlocked: const Value(true),
      unlockedAt: Value(now),
    ));
  }

  Future<List<UserAchievement>> getUnlocked() =>
      (select(userAchievements)
            ..where((a) => a.isUnlocked.equals(true))
            ..orderBy([(a) => OrderingTerm.desc(a.unlockedAt)]))
          .get();
}
