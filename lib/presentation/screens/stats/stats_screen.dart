import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/achievement_constants.dart';
import '../../../domain/providers/profile_provider.dart';
import '../../../domain/providers/achievements_provider.dart';
import '../../../domain/providers/stats_provider.dart';
import '../../../domain/providers/profile_provider.dart' show monthlyResetProvider;
import '../../../data/local/app_database.dart';
import '../../widgets/xp/xp_bar_widget.dart';
import '../../widgets/stats/activity_calendar_widget.dart';

class StatsScreen extends ConsumerWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileProvider);
    final achievementsAsync = ref.watch(achievementsProvider);
    final level = ref.watch(currentLevelProvider);
    final xpProgress = ref.watch(xpProgressProvider);
    ref.watch(monthlyResetProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text(
          'Estadísticas',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // XP Progress Bar
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.borderSubtle),
              ),
              child: XpBarWidget(
                level: level,
                currentXp: xpProgress.current,
                requiredXp: xpProgress.required,
                percent: xpProgress.percent,
              ),
            ),
            const SizedBox(height: 20),

            // Stats header cards (2x2 grid)
            profileAsync.when(
              data: (profile) => profile != null
                  ? GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.4,
                      children: [
                        _StatCard(
                          icon: '⚡',
                          label: 'XP Total',
                          value: '${profile.totalXpLifetime}',
                          color: AppColors.xpGold,
                        ),
                        _StatCard(
                          icon: '🏆',
                          label: 'Nivel',
                          value: '$level',
                          color: AppColors.primary,
                        ),
                        _StatCard(
                          icon: '🔥',
                          label: 'Racha',
                          value: '${profile.globalStreak} días',
                          color: AppColors.streakFire,
                        ),
                        _StatCard(
                          icon: '📅',
                          label: 'XP Este Mes',
                          value: '${profile.monthlyXp}',
                          color: AppColors.primaryLight,
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => const SizedBox.shrink(),
            ),
            const SizedBox(height: 24),

            // Activity heatmap calendar
            const ActivityCalendarWidget(),
            const SizedBox(height: 20),

            // Weekly XP Bar Chart
            _WeeklyBarChart(),
            const SizedBox(height: 20),

            // Monthly Line Chart
            _MonthlyLineChart(),
            const SizedBox(height: 24),

            // Achievements section
            const Text(
              'Logros',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            achievementsAsync.when(
              data: (userAchievements) =>
                  _AchievementsSection(userAchievements: userAchievements),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text(
                'Error: $e',
                style: const TextStyle(color: AppColors.error),
              ),
            ),
            const SizedBox(height: 24),

            // Monthly history section
            _MonthlyHistorySection(),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.05), blurRadius: 12),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon, style: const TextStyle(fontSize: 28)),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _WeeklyBarChart extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final xpValues = ref.watch(weeklyXpProvider);
    final todayWeekday = DateTime.now().weekday; // 1-7 (Mon-Sun)
    final maxY = xpValues.fold<double>(100, (m, v) => v > m ? v + 100 : m);

    return Container(
      height: 220,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Actividad esta semana',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: maxY,
                barTouchData: BarTouchData(
                  enabled: true,
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (_) => AppColors.surfaceVariant,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      return BarTooltipItem(
                        '${rod.toY.round()} XP',
                        const TextStyle(
                          color: AppColors.xpGold,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    },
                  ),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const days = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];
                        final idx = value.toInt();
                        if (idx < 0 || idx >= 7) return const SizedBox.shrink();
                        return Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Text(
                            days[idx],
                            style: TextStyle(
                              color: (idx + 1) == todayWeekday ? AppColors.primary : AppColors.textMuted,
                              fontSize: 12,
                              fontWeight: (idx + 1) == todayWeekday ? FontWeight.w800 : FontWeight.normal,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 100,
                  getDrawingHorizontalLine: (value) => const FlLine(
                    color: AppColors.borderSubtle,
                    strokeWidth: 1,
                  ),
                ),
                borderData: FlBorderData(show: false),
                barGroups: List.generate(7, (i) {
                  final isToday = (i + 1) == todayWeekday;
                  return BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: xpValues[i],
                        width: 18,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                        gradient: LinearGradient(
                          colors: isToday
                              ? [AppColors.xpGold, AppColors.xpGoldGlow]
                              : [AppColors.primaryDark, AppColors.primary],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthlyLineChart extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dailyXpAsync = ref.watch(monthlyDailyXpProvider);

    return dailyXpAsync.when(
      data: (dailyXp) {
        if (dailyXp.isEmpty) return const SizedBox.shrink();
        
        double cumulative = 0;
        final spots = <FlSpot>[];
        for (int i = 0; i < dailyXp.length; i++) {
          cumulative += dailyXp[i];
          spots.add(FlSpot(i.toDouble() + 1, cumulative));
        }

        return Container(
          height: 200,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Progreso mensual',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: LineChart(
                  LineChartData(
                    lineBarsData: [
                      LineChartBarData(
                        spots: spots,
                        isCurved: true,
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.primaryLight],
                        ),
                        barWidth: 2.5,
                        isStrokeCapRound: true,
                        belowBarData: BarAreaData(
                          show: true,
                          gradient: LinearGradient(
                            colors: [
                              AppColors.primary.withOpacity(0.3),
                              AppColors.primary.withOpacity(0.0),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                        dotData: const FlDotData(show: false),
                      ),
                    ],
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 7,
                          getTitlesWidget: (v, m) => Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              'D${v.toInt()}',
                              style: const TextStyle(color: AppColors.textMuted, fontSize: 10),
                            ),
                          ),
                        ),
                      ),
                      leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    ),
                    gridData: FlGridData(
                      drawVerticalLine: false,
                      getDrawingHorizontalLine: (_) => const FlLine(color: AppColors.borderSubtle, strokeWidth: 1),
                    ),
                    borderData: FlBorderData(show: false),
                  ),
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

class _AchievementsSection extends StatelessWidget {
  final List<UserAchievement> userAchievements;

  const _AchievementsSection({required this.userAchievements});

  @override
  Widget build(BuildContext context) {
    final progressMap = <String, int>{};
    final unlockedMap = <String, bool>{};
    for (final ua in userAchievements) {
      progressMap[ua.achievementId] = ua.currentProgress;
      unlockedMap[ua.achievementId] = ua.isUnlocked;
    }

    final grouped = <AchievementCategory, List<AchievementDefinition>>{};
    for (final def in AchievementConstants.all) {
      grouped.putIfAbsent(def.category, () => []).add(def);
    }

    const categoryNames = {
      AchievementCategory.streak: 'Rachas',
      AchievementCategory.activities: 'Actividades',
      AchievementCategory.levels: 'Niveles',
      AchievementCategory.variety: 'Variedad',
      AchievementCategory.xp: 'XP',
      AchievementCategory.social: 'Social',
    };

    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount = screenWidth > 600 ? 3 : 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: grouped.entries.map((entry) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  Container(
                    width: 3,
                    height: 16,
                    decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(2)),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    categoryNames[entry.key] ?? '',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${entry.value.where((d) => unlockedMap[d.id] == true).length}/${entry.value.length}',
                    style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                  ),
                ],
              ),
            ),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.85,
              children: entry.value.map((def) {
                final unlocked = unlockedMap[def.id] ?? false;
                final progress = progressMap[def.id] ?? 0;
                return _AchievementCard(def: def, progress: progress, isUnlocked: unlocked);
              }).toList(),
            ),
            const SizedBox(height: 8),
          ],
        );
      }).toList(),
    );
  }
}

class _AchievementCard extends StatelessWidget {
  final AchievementDefinition def;
  final int progress;
  final bool isUnlocked;

  const _AchievementCard({required this.def, required this.progress, required this.isUnlocked});

  Color _rarityColor() {
    switch (def.rarity) {
      case AchievementRarity.legendary: return AppColors.rarityLegendary;
      case AchievementRarity.epic: return AppColors.rarityEpic;
      case AchievementRarity.rare: return AppColors.rarityRare;
      case AchievementRarity.uncommon: return AppColors.rarityUncommon;
      case AchievementRarity.common: return AppColors.rarityCommon;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _rarityColor();
    final progressPct = (progress / def.targetValue).clamp(0.0, 1.0);

    return GestureDetector(
      onTap: () => _showDetail(context),
      child: Opacity(
        opacity: isUnlocked ? 1.0 : 0.55,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isUnlocked ? color.withOpacity(0.6) : AppColors.borderSubtle, width: isUnlocked ? 1.5 : 1.0),
            boxShadow: isUnlocked ? [BoxShadow(color: color.withOpacity(0.15), blurRadius: 12)] : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(def.icon, style: const TextStyle(fontSize: 24)),
                  const Spacer(),
                  if (!isUnlocked) const Icon(Icons.lock_outline, size: 16, color: AppColors.textMuted)
                  else Icon(Icons.check_circle_rounded, size: 16, color: color),
                ],
              ),
              const SizedBox(height: 8),
              Text(def.title, style: TextStyle(color: isUnlocked ? AppColors.textPrimary : AppColors.textSecondary, fontSize: 13, fontWeight: FontWeight.w600), maxLines: 2, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 4),
              Text(def.description, style: const TextStyle(color: AppColors.textMuted, fontSize: 11), maxLines: 2, overflow: TextOverflow.ellipsis),
              const Spacer(),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progressPct,
                  minHeight: 4,
                  backgroundColor: AppColors.surfaceVariant,
                  valueColor: AlwaysStoppedAnimation<Color>(isUnlocked ? color : color.withOpacity(0.6)),
                ),
              ),
              const SizedBox(height: 4),
              Text('$progress / ${def.targetValue}', style: const TextStyle(color: AppColors.textMuted, fontSize: 10)),
            ],
          ),
        ),
      ),
    );
  }

  void _showDetail(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surfaceVariant,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Text(def.icon, style: const TextStyle(fontSize: 28)),
            const SizedBox(width: 12),
            Expanded(child: Text(def.title, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700))),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(def.description, style: const TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 12),
            Text('Progreso: $progress / ${def.targetValue}', style: const TextStyle(color: AppColors.textPrimary)),
            if (isUnlocked) const Padding(padding: EdgeInsets.only(top: 8), child: Row(children: [Icon(Icons.check_circle, color: AppColors.success, size: 16), SizedBox(width: 6), Text('Desbloqueado', style: TextStyle(color: AppColors.success))])),
          ],
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cerrar'))],
      ),
    );
  }
}

class _MonthlyHistorySection extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(monthlyHistoryRecordsProvider);

    return historyAsync.when(
      data: (history) {
        if (history.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Column(children: [
              const Text('Historial mensual',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  )),
              const SizedBox(height: 20),
              Icon(Icons.calendar_month_rounded,
                  size: 48,
                  color: AppColors.primary.withValues(alpha: 0.4)),
              const SizedBox(height: 12),
              const Text('Tu historial mensual aparecerá aquí',
                  style: TextStyle(
                      color: AppColors.textSecondary, fontSize: 14),
                  textAlign: TextAlign.center),
            ]),
          );
        }

        final maxXp = history.fold<int>(1000, (m, h) => h.totalXp > m ? h.totalXp : m);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Historial mensual',
              style: TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            ...history.map((m) {
              final year = m.monthYear ~/ 100;
              final month = m.monthYear % 100;
              final label = _monthName(month, year);
              final pct = (m.totalXp / maxXp).clamp(0.0, 1.0);
              
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.borderSubtle)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(label, style: const TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w600)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(color: AppColors.xpGold.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                          child: Text('${m.totalXp} XP', style: const TextStyle(color: AppColors.xpGold, fontSize: 13, fontWeight: FontWeight.w700)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(value: pct, minHeight: 6, backgroundColor: AppColors.surfaceVariant, valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary)),
                    ),
                  ],
                ),
              );
            }),
          ],
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }

  String _monthName(int month, int year) {
    const months = ['', 'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio', 'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'];
    return '${months[month]} $year';
  }
}
