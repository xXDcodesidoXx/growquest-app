import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/providers/profile_provider.dart';

class XpBarWidget extends ConsumerStatefulWidget {
  final int? level;
  final int? currentXp;
  final int? requiredXp;
  final double? percent;
  final VoidCallback? onLevelUp;

  const XpBarWidget({
    super.key,
    this.level,
    this.currentXp,
    this.requiredXp,
    this.percent,
    this.onLevelUp,
  });

  @override
  ConsumerState<XpBarWidget> createState() => _XpBarWidgetState();
}

class _XpBarWidgetState extends ConsumerState<XpBarWidget> {
  int? _prevLevel;

  @override
  Widget build(BuildContext context) {
    final int displayLevel = widget.level ?? ref.watch(currentLevelProvider);
    final xpProgress = ref.watch(xpProgressProvider);

    final displayCurrent = widget.currentXp ?? xpProgress.current;
    final displayRequired = widget.requiredXp ?? xpProgress.required;
    final displayPercent = widget.percent ?? xpProgress.percent;

    // Detect level up
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        if (_prevLevel != null &&
            displayLevel > _prevLevel! &&
            widget.onLevelUp != null) {
          widget.onLevelUp!();
        }
        _prevLevel = displayLevel;
      }
    });

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.surface, AppColors.surfaceVariant],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderSubtle, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.10),
            blurRadius: 24,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        children: [
          // Circular XP ring
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: displayPercent),
            duration: const Duration(milliseconds: 1200),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) {
              return SizedBox(
                width: 76,
                height: 76,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(76, 76),
                      painter: _XpRingPainter(
                        progress: value,
                        trackColor: AppColors.surfaceHighlight,
                        arcColors: const [
                          AppColors.xpGoldDim,
                          AppColors.xpGold,
                          AppColors.xpGoldGlow,
                        ],
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$displayLevel',
                          style: GoogleFonts.exo2(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 22,
                            height: 1,
                          ),
                        ),
                        Text(
                          'NIV',
                          style: GoogleFonts.exo2(
                            color: AppColors.textMuted,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(width: 16),
          // Text info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Nivel $displayLevel',
                      style: GoogleFonts.exo2(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        letterSpacing: 0.3,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.xpGold.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '$displayCurrent XP',
                        style: const TextStyle(
                          color: AppColors.xpGold,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Stack(
                    children: [
                      Container(
                        height: 8,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceHighlight,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      FractionallySizedBox(
                        widthFactor: displayPercent.clamp(0.0, 1.0),
                        child: Container(
                          height: 8,
                          decoration: BoxDecoration(
                            gradient: AppColors.xpGradient,
                            borderRadius: BorderRadius.circular(6),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.xpGold.withValues(alpha: 0.4),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$displayCurrent / $displayRequired XP → Nivel ${displayLevel + 1}',
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Custom painter for the circular XP ring
// ---------------------------------------------------------------------------

class _XpRingPainter extends CustomPainter {
  final double progress;
  final Color trackColor;
  final List<Color> arcColors;

  const _XpRingPainter({
    required this.progress,
    required this.trackColor,
    required this.arcColors,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - 6;

    // Track ring
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;
    canvas.drawCircle(center, radius, trackPaint);

    if (progress > 0.001) {
      final rect = Rect.fromCircle(center: center, radius: radius);
      final clampedProgress = progress.clamp(0.0, 1.0);

      // Arc with gradient
      final arcPaint = Paint()
        ..shader = LinearGradient(
          colors: arcColors,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ).createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        rect,
        -pi / 2,
        2 * pi * clampedProgress,
        false,
        arcPaint,
      );

      // Glow dot at arc end
      final endAngle = -pi / 2 + 2 * pi * clampedProgress;
      final endX = center.dx + radius * cos(endAngle);
      final endY = center.dy + radius * sin(endAngle);
      final glowPaint = Paint()
        ..color = arcColors.last.withValues(alpha: 0.6)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);
      canvas.drawCircle(Offset(endX, endY), 5, glowPaint);
    }
  }

  @override
  bool shouldRepaint(_XpRingPainter old) =>
      old.progress != progress || old.trackColor != trackColor;
}
