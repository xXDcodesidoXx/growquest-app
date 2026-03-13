import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/local/app_database.dart';
import '../../core/constants/xp_constants.dart';
import 'database_provider.dart';
import 'achievements_provider.dart';

final activitiesProvider = StreamProvider<List<Activity>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.activitiesDao.watchAll();
});

final activityLogsWeekProvider = StreamProvider<List<ActivityLog>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.activityLogsDao.watchWeek();
});

final activityLogsTodayProvider = StreamProvider<List<ActivityLog>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.activityLogsDao.watchToday();
});

class ActivityRepository {
  final AppDatabase _db;
  final Ref _ref;

  ActivityRepository(this._db, this._ref);

  Future<void> logActivity(Activity activity) async {
    final profile = await _db.profileDao.getProfile();
    if (profile == null) return;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Calcular racha global
    int newGlobalStreak = profile.globalStreak;
    if (profile.lastActivityDate != null) {
      final lastDate = DateTime(
        profile.lastActivityDate!.year,
        profile.lastActivityDate!.month,
        profile.lastActivityDate!.day,
      );
      final diff = today.difference(lastDate).inDays;
      if (diff == 1) {
        newGlobalStreak++;
      } else if (diff > 1) {
        newGlobalStreak = 1;
      }
    } else {
      newGlobalStreak = 1;
    }

    // Calcular racha por actividad
    int activityStreak = 1;
    final lastLog = await _db.activityLogsDao.getLastLogForActivity(activity.id);
    if (lastLog != null) {
      final lastLogDate = DateTime(
        lastLog.loggedAt.year,
        lastLog.loggedAt.month,
        lastLog.loggedAt.day,
      );
      final diff = today.difference(lastLogDate).inDays;
      if (diff == 1) {
        activityStreak = lastLog.activityStreakAtLog + 1;
      } else if (diff == 0) {
        activityStreak = lastLog.activityStreakAtLog;
      }
    }

    // Calcular multiplicador (usa el mayor de los dos streaks)
    final multiplier = XpConstants.streakMultiplier(
      newGlobalStreak > activityStreak ? newGlobalStreak : activityStreak,
    );
    final totalXp = (activity.xpValue * multiplier).round();

    // Insertar log
    await _db.activityLogsDao.insertLog(ActivityLogsCompanion.insert(
      activityId: activity.id,
      loggedAt: now,
      baseXp: activity.xpValue,
      streakMultiplier: Value(multiplier),
      totalXpEarned: totalXp,
      globalStreakAtLog: Value(newGlobalStreak),
      activityStreakAtLog: Value(activityStreak),
    ));

    // Actualizar perfil
    await _db.profileDao.addXp(totalXp);
    await _db.profileDao.updateStreak(newGlobalStreak, now);

    // Comprobar logros
    await _ref.read(achievementsServiceProvider).checkAndUpdate();
  }
}

final activityRepositoryProvider = Provider<ActivityRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return ActivityRepository(db, ref);
});
