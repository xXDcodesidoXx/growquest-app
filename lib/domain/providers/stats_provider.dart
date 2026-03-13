import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/local/app_database.dart';
import 'database_provider.dart';
import 'activities_provider.dart';

/// Provider for weekly XP aggregation (Day of week -> Total XP)
final weeklyXpProvider = Provider<List<double>>((ref) {
  final logsAsync = ref.watch(activityLogsWeekProvider);
  
  return logsAsync.when(
    data: (logs) {
      final now = DateTime.now();
      // Find Monday of the current week (1 = Monday, 7 = Sunday)
      final monday = DateTime(now.year, now.month, now.day).subtract(Duration(days: now.weekday - 1));
      
      final weekXp = List.generate(7, (index) => 0.0);
      
      for (final log in logs) {
        final logDate = DateTime(log.loggedAt.year, log.loggedAt.month, log.loggedAt.day);
        final dayIndex = logDate.difference(monday).inDays;
        
        if (dayIndex >= 0 && dayIndex < 7) {
          weekXp[dayIndex] += log.totalXpEarned.toDouble();
        }
      }
      return weekXp;
    },
    loading: () => List.generate(7, (index) => 0.0),
    error: (_, __) => List.generate(7, (index) => 0.0),
  );
});

/// Provider for monthly history records
final monthlyHistoryRecordsProvider = StreamProvider<List<MonthlyHistoryData>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.monthlyHistoryDao.getAll().asStream(); // getAll is Future, converting to stream for easier watching if needed, or just use FutureProvider
});

/// Provider for daily XP throughout the current month (Line chart)
final monthlyDailyXpProvider = FutureProvider<List<double>>((ref) async {
  final db = ref.watch(databaseProvider);
  final now = DateTime.now();
  final logs = await db.activityLogsDao.getLogsForMonth(now.year, now.month);
  
  // Last day of current month
  final lastDay = DateTime(now.year, now.month + 1, 0).day;
  final dailyXp = List.generate(lastDay, (index) => 0.0);
  
  for (final log in logs) {
    dailyXp[log.loggedAt.day - 1] += log.totalXpEarned.toDouble();
  }
  
  // Return cumulative XP for the line chart if preferred, or just daily
  return dailyXp;
});
