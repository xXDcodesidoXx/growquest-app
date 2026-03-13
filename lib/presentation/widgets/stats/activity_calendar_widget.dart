import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/providers/database_provider.dart';

final calendarDataProvider = FutureProvider<Map<DateTime, int>>((ref) async {
  final db = ref.watch(databaseProvider);
  final now = DateTime.now();
  final xpByDay = <DateTime, int>{};
  for (int i = 0; i < 3; i++) {
    final d = DateTime(now.year, now.month - i, 1);
    final logs = await db.activityLogsDao.getLogsForMonth(d.year, d.month);
    for (final log in logs) {
      final day = DateTime(log.loggedAt.year, log.loggedAt.month, log.loggedAt.day);
      xpByDay[day] = (xpByDay[day] ?? 0) + log.totalXpEarned;
    }
  }
  return xpByDay;
});

class ActivityCalendarWidget extends ConsumerWidget {
  const ActivityCalendarWidget({super.key});

  Color _cellColor(int xp) {
    if (xp <= 0) return AppColors.surfaceVariant;
    if (xp < 30) return AppColors.primary.withValues(alpha: 0.3);
    if (xp < 60) return AppColors.primary.withValues(alpha: 0.55);
    if (xp < 100) return AppColors.primary.withValues(alpha: 0.8);
    return AppColors.primary;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataAsync = ref.watch(calendarDataProvider);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Actividad (últimas 12 semanas)',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),
          dataAsync.when(
            data: (xpByDay) =>
                _CalendarGrid(xpByDay: xpByDay, cellColor: _cellColor),
            loading: () => const SizedBox(
              height: 80,
              child: Center(
                  child: CircularProgressIndicator(strokeWidth: 2,
                      color: AppColors.primary)),
            ),
            error: (_, __) => const SizedBox(
              height: 48,
              child: Center(
                child: Text('No se pudo cargar el calendario',
                    style: TextStyle(
                        color: AppColors.textMuted, fontSize: 12)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CalendarGrid extends StatelessWidget {
  final Map<DateTime, int> xpByDay;
  final Color Function(int xp) cellColor;

  const _CalendarGrid(
      {required this.xpByDay, required this.cellColor});

  @override
  Widget build(BuildContext context) {
    const cellSize = 7.0;
    const gap = 2.5;
    const weeks = 12;
    const days = 7;

    final today = DateTime.now();
    final endDay = DateTime(today.year, today.month, today.day);
    final startDay =
        endDay.subtract(const Duration(days: weeks * days - 1));

    const dayLabels = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: List.generate(days, (i) {
            return SizedBox(
              width: 12,
              height: cellSize + gap,
              child: Center(
                child: Text(
                  dayLabels[i],
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Column(
            children: [
              SizedBox(
                height: days * (cellSize + gap),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(weeks, (col) {
                    return Column(
                      children: List.generate(days, (row) {
                        final dayIndex = col * days + row;
                        final date =
                            startDay.add(Duration(days: dayIndex));
                        final xp = xpByDay[date] ?? 0;
                        return Container(
                          width: cellSize,
                          height: cellSize,
                          margin: const EdgeInsets.only(bottom: gap),
                          decoration: BoxDecoration(
                            color: cellColor(xp),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        );
                      }),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text('Menos',
                      style: TextStyle(
                          color: AppColors.textMuted, fontSize: 9)),
                  const SizedBox(width: 4),
                  ...[0, 20, 50, 80, 110].map((xp) => Container(
                        width: cellSize,
                        height: cellSize,
                        margin: const EdgeInsets.only(left: 2),
                        decoration: BoxDecoration(
                          color: cellColor(xp),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      )),
                  const SizedBox(width: 4),
                  const Text('Más',
                      style: TextStyle(
                          color: AppColors.textMuted, fontSize: 9)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
