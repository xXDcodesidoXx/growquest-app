import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/local/app_database.dart';
import '../../../domain/providers/profile_provider.dart';
import '../../../domain/providers/activities_provider.dart';
import '../../widgets/xp/xp_bar_widget.dart';
import '../../widgets/level_up_overlay.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const _quotes = [
    '¡Cada pequeño paso cuenta!',
    'La constancia es la clave del éxito.',
    'Hoy es un buen día para mejorar.',
    'El progreso, no la perfección.',
    'Un hábito a la vez.',
    'Tu yo del futuro te lo agradecerá.',
    'La disciplina es libertad.',
    'Pequeñas victorias, grandes resultados.',
    'Cada día es una nueva oportunidad.',
    'La motivación te pone en marcha, el hábito te mantiene.',
  ];

  static String get _dailyQuote {
    final dayOfYear =
        DateTime.now().difference(DateTime(DateTime.now().year)).inDays;
    return _quotes[dayOfYear % _quotes.length];
  }

  static String _formattedDate() {
    final now = DateTime.now();
    const weekdays = ['lun', 'mar', 'mié', 'jue', 'vie', 'sáb', 'dom'];
    const months = [
      'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio',
      'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre',
    ];
    final wd = weekdays[now.weekday - 1];
    final mo = months[now.month - 1];
    return '$wd ${now.day} de $mo';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileProvider);
    final weekLogsAsync = ref.watch(activityLogsWeekProvider);
    final activitiesAsync = ref.watch(activitiesProvider);
    final todayLogsAsync = ref.watch(activityLogsTodayProvider);
    final level = ref.watch(currentLevelProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(profileProvider),
        color: AppColors.primary,
        backgroundColor: AppColors.surface,
        child: CustomScrollView(
          slivers: [
            // ── App Bar ──────────────────────────────────────────────────
            SliverAppBar(
              floating: true,
              snap: true,
              backgroundColor: AppColors.background,
              surfaceTintColor: Colors.transparent,
              titleSpacing: 20,
              title: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          profileAsync.whenOrNull(
                                data: (p) => p != null
                                    ? 'Hola, ${p.displayName?.split(' ').first ?? p.username} 👋'
                                    : 'Hola 👋',
                              ) ??
                              'Hola 👋',
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            height: 1.1,
                          ),
                        ),
                        Text(
                          _formattedDate(),
                          style: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Avatar with level badge
                  profileAsync.whenOrNull(
                        data: (profile) => profile != null
                            ? _AvatarWithLevel(profile: profile, level: level)
                            : const SizedBox.shrink(),
                      ) ??
                      const SizedBox.shrink(),
                  const SizedBox(width: 16),
                ],
              ),
            ),

            // ── Content ──────────────────────────────────────────────────
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Daily quote card
                  FadeInDown(
                    duration: const Duration(milliseconds: 500),
                    delay: const Duration(milliseconds: 50),
                    child: _QuoteCard(quote: _dailyQuote),
                  ),
                  const SizedBox(height: 14),

                  // XP widget with level up detection
                  FadeInUp(
                    duration: const Duration(milliseconds: 500),
                    delay: const Duration(milliseconds: 100),
                    child: XpBarWidget(
                      onLevelUp: () {
                        LevelUpOverlay.show(context, level);
                      },
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Streak card
                  FadeInUp(
                    duration: const Duration(milliseconds: 500),
                    delay: const Duration(milliseconds: 180),
                    child: profileAsync.when(
                      data: (profile) =>
                          _StreakCard(streak: profile?.globalStreak ?? 0),
                      loading: () => const _StreakCard(streak: 0),
                      error: (e, s) => const SizedBox.shrink(),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Weekly summary
                  FadeInUp(
                    duration: const Duration(milliseconds: 500),
                    delay: const Duration(milliseconds: 260),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Esta semana',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 12),
                        weekLogsAsync.when(
                          data: (logs) => _WeekSummary(logs: logs),
                          loading: () => const Center(
                            child: CircularProgressIndicator(
                                color: AppColors.primary),
                          ),
                          error: (e, _) => Text('Error: $e',
                              style:
                                  const TextStyle(color: AppColors.error)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Today's activities
                  FadeInUp(
                    duration: const Duration(milliseconds: 500),
                    delay: const Duration(milliseconds: 340),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Actividades de hoy',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _TodayActivities(
                          activitiesAsync: activitiesAsync,
                          todayLogsAsync: todayLogsAsync,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Monthly XP card
                  FadeInUp(
                    duration: const Duration(milliseconds: 500),
                    delay: const Duration(milliseconds: 420),
                    child: profileAsync.when(
                      data: (profile) =>
                          _MonthlyXpCard(monthlyXp: profile?.monthlyXp ?? 0),
                      loading: () => const _MonthlyXpCard(monthlyXp: 0),
                      error: (e, s) => const SizedBox.shrink(),
                    ),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Avatar with level badge
// ---------------------------------------------------------------------------

class _AvatarWithLevel extends StatelessWidget {
  final dynamic profile;
  final int level;
  const _AvatarWithLevel({required this.profile, required this.level});

  @override
  Widget build(BuildContext context) {
    final name = (profile.displayName?.isNotEmpty == true
            ? profile.displayName!
            : profile.username as String)
        .substring(0, 1)
        .toUpperCase();

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [AppColors.primaryDark, AppColors.primary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.45),
                blurRadius: 10,
              ),
            ],
          ),
          child: Center(
            child: Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -4,
          right: -4,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.xpGold,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.background, width: 1.5),
            ),
            child: Text(
              'Lv$level',
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 9,
                fontWeight: FontWeight.w800,
                height: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Daily quote card
// ---------------------------------------------------------------------------

class _QuoteCard extends StatelessWidget {
  final String quote;
  const _QuoteCard({required this.quote});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.12),
            AppColors.surface,
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border(
          left: BorderSide(
            color: AppColors.primary.withValues(alpha: 0.8),
            width: 3,
          ),
        ),
      ),
      child: Row(
        children: [
          const Text('✨', style: TextStyle(fontSize: 16)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              quote,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
                fontStyle: FontStyle.italic,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Today's activities
// ---------------------------------------------------------------------------

class _TodayActivities extends StatelessWidget {
  final AsyncValue<List<Activity>> activitiesAsync;
  final AsyncValue<List<ActivityLog>> todayLogsAsync;

  const _TodayActivities({
    required this.activitiesAsync,
    required this.todayLogsAsync,
  });

  @override
  Widget build(BuildContext context) {
    return activitiesAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (e, _) => const SizedBox.shrink(),
      data: (activities) => todayLogsAsync.when(
        loading: () => const SizedBox.shrink(),
        error: (e, _) => const SizedBox.shrink(),
        data: (todayLogs) {
          final loggedIds =
              todayLogs.map((l) => l.activityId).toSet();
          final pending = activities
              .where((a) => !loggedIds.contains(a.id))
              .take(3)
              .toList();

          if (activities.isEmpty) return const SizedBox.shrink();

          if (pending.isEmpty) {
            return Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.success.withValues(alpha: 0.12),
                    AppColors.surface,
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: AppColors.success.withValues(alpha: 0.3)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('🎉', style: TextStyle(fontSize: 24)),
                  SizedBox(width: 12),
                  Text(
                    '¡Todo completado hoy!',
                    style: TextStyle(
                      color: AppColors.success,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            );
          }

          return Wrap(
            spacing: 8,
            runSpacing: 8,
            children:
                pending.map((a) => _ActivityPill(activity: a)).toList(),
          );
        },
      ),
    );
  }
}

class _ActivityPill extends StatelessWidget {
  final Activity activity;
  const _ActivityPill({required this.activity});

  Color _parseColor(String hex) {
    try {
      return Color(int.parse(hex.replaceFirst('#', '0xFF')));
    } catch (_) {
      return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _parseColor(activity.colorHex ?? '#7C6FFF');
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(activity.icon ?? '🎯',
              style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 6),
          Text(
            activity.name,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.xpGold.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '+${activity.xpValue}',
              style: const TextStyle(
                color: AppColors.xpGold,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Streak card
// ---------------------------------------------------------------------------

class _StreakCard extends StatelessWidget {
  final int streak;
  const _StreakCard({required this.streak});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: streak > 0
              ? [
                  AppColors.streakFire.withValues(alpha: 0.18),
                  AppColors.surface,
                ]
              : [AppColors.surfaceVariant, AppColors.surface],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: streak > 0
              ? AppColors.streakFire.withValues(alpha: 0.35)
              : AppColors.borderSubtle,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: streak > 0
                  ? const LinearGradient(
                      colors: [Color(0xFFFF6B35), Color(0xFFFF9F1C)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
              color: streak > 0
                  ? null
                  : AppColors.surfaceHighlight,
              borderRadius: BorderRadius.circular(14),
              boxShadow: streak > 0
                  ? [
                      BoxShadow(
                        color: AppColors.streakFire.withValues(alpha: 0.4),
                        blurRadius: 12,
                      )
                    ]
                  : null,
            ),
            child: const Text('🔥', style: TextStyle(fontSize: 28)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  streak == 0
                      ? '¡Empieza hoy!'
                      : '$streak ${streak == 1 ? 'día' : 'días'}',
                  style: TextStyle(
                    color: streak > 0
                        ? AppColors.streakFire
                        : AppColors.textPrimary,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  streak == 0
                      ? 'Registra tu primera actividad'
                      : 'Racha actual — ¡no la rompas!',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          if (streak > 0)
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.streakFire.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                '🔥',
                style: TextStyle(fontSize: 20),
              ),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Weekly summary
// ---------------------------------------------------------------------------

class _WeekSummary extends StatelessWidget {
  final List logs;
  const _WeekSummary({required this.logs});

  @override
  Widget build(BuildContext context) {
    final totalXp =
        logs.fold<int>(0, (sum, l) => sum + (l.totalXpEarned as int));
    final days = <int>{};
    for (final log in logs) {
      days.add(log.loggedAt.weekday);
    }
    final now = DateTime.now();
    final weekDays = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.surface, AppColors.surfaceVariant],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.05),
            blurRadius: 16,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(7, (i) {
              final weekdayIndex = i + 1;
              final done = days.contains(weekdayIndex);
              final isToday = weekdayIndex == now.weekday;

              return Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: done
                          ? AppColors.primaryGradient
                          : null,
                      color: done ? null : AppColors.surfaceHighlight,
                      border: isToday
                          ? Border.all(
                              color: AppColors.xpGold, width: 2)
                          : null,
                      boxShadow: done
                          ? [
                              BoxShadow(
                                color: AppColors.primary
                                    .withValues(alpha: 0.35),
                                blurRadius: 10,
                              )
                            ]
                          : null,
                    ),
                    child: Center(
                      child: done
                          ? const Icon(Icons.check,
                              color: Colors.white, size: 16)
                          : null,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    weekDays[i],
                    style: TextStyle(
                      color: isToday
                          ? AppColors.xpGold
                          : AppColors.textMuted,
                      fontSize: 12,
                      fontWeight: isToday
                          ? FontWeight.w700
                          : FontWeight.w400,
                    ),
                  ),
                ],
              );
            }),
          ),
          const SizedBox(height: 20),
          Container(height: 1, color: AppColors.divider),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _StatChip(
                label: 'Actividades',
                value: '${logs.length}',
                icon: Icons.check_circle_outline,
              ),
              _StatChip(
                label: 'XP ganada',
                value: '$totalXp',
                icon: Icons.star_outline,
                valueColor: AppColors.xpGold,
              ),
              _StatChip(
                label: 'Días activos',
                value: '${days.length}/7',
                icon: Icons.calendar_today_outlined,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color? valueColor;

  const _StatChip({
    required this.label,
    required this.value,
    required this.icon,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: valueColor ?? AppColors.primary, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: valueColor ?? AppColors.textPrimary,
            fontWeight: FontWeight.w800,
            fontSize: 18,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
              color: AppColors.textMuted, fontSize: 11),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Monthly XP card
// ---------------------------------------------------------------------------

class _MonthlyXpCard extends StatelessWidget {
  final int monthlyXp;
  const _MonthlyXpCard({required this.monthlyXp});

  @override
  Widget build(BuildContext context) {
    const months = [
      'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
      'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre',
    ];
    final now = DateTime.now();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.xpGold.withValues(alpha: 0.12),
            AppColors.surface,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.xpGold.withValues(alpha: 0.25)),
        boxShadow: [
          BoxShadow(
            color: AppColors.xpGold.withValues(alpha: 0.06),
            blurRadius: 16,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: AppColors.xpGradient,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: AppColors.xpGold.withValues(alpha: 0.35),
                  blurRadius: 12,
                ),
              ],
            ),
            child: const Text('⚡', style: TextStyle(fontSize: 26)),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$monthlyXp XP',
                style: const TextStyle(
                  color: AppColors.xpGold,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                '${months[now.month - 1]} ${now.year}',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
