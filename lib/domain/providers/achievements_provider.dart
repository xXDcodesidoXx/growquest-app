import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/achievement_constants.dart';
import '../../data/local/app_database.dart';
import 'database_provider.dart';

final achievementsProvider = StreamProvider<List<UserAchievement>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.achievementsDao.watchAll();
});

class AchievementsService {
  final AppDatabase _db;

  AchievementsService(this._db);

  Future<List<String>> checkAndUpdate() async {
    final profile = await _db.profileDao.getProfile();
    if (profile == null) return [];

    final totalActivities = await _db.activityLogsDao.getTotalActivitiesCount();
    final distinctActivities = await _db.activityLogsDao.getDistinctActivitiesCount();
    final level = _levelFromXp(profile.totalXpLifetime);
    final unlocked = <String>[];

    for (final def in AchievementConstants.all) {
      final existing = await _db.achievementsDao.getByAchievementId(def.id);
      if (existing?.isUnlocked == true) continue;

      int progress = 0;

      switch (def.category) {
        case AchievementCategory.streak:
          progress = profile.globalStreak;
        case AchievementCategory.activities:
          progress = totalActivities;
        case AchievementCategory.levels:
          progress = level;
        case AchievementCategory.variety:
          progress = distinctActivities;
        case AchievementCategory.xp:
          progress = profile.totalXpLifetime;
        case AchievementCategory.social:
          // Social achievements are handled via Firebase
          continue;
      }

      await _db.achievementsDao.upsertProgress(def.id, progress);

      if (progress >= def.targetValue) {
        await _db.achievementsDao.unlock(def.id);
        unlocked.add(def.id);
      }
    }

    return unlocked;
  }

  int _levelFromXp(int xp) {
    int level = 1;
    int accumulated = 0;
    while (true) {
      final needed = (100 * _pow15(level)).round();
      if (accumulated + needed > xp) break;
      accumulated += needed;
      level++;
      if (level >= 100) break;
    }
    return level;
  }

  double _pow15(int n) {
    double result = 1;
    double base = n.toDouble();
    // n^1 * n^0.5
    result = base;
    double sqrt = base;
    double guess = base / 2;
    for (int i = 0; i < 20; i++) {
      guess = (guess + base / guess) / 2;
    }
    sqrt = guess;
    return result * sqrt;
  }
}

final achievementsServiceProvider = Provider<AchievementsService>((ref) {
  final db = ref.watch(databaseProvider);
  return AchievementsService(db);
});
