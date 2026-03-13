import 'dart:math' as math;

class XpConstants {
  XpConstants._();

  /// XP necesaria para ir de nivel N a N+1: 100 * N^1.5
  static int xpToNextLevel(int currentLevel) {
    return (100 * math.pow(currentLevel, 1.5)).round();
  }

  /// Calcula el nivel actual dado el XP total lifetime
  static int levelFromXp(int totalXp) {
    int level = 1;
    int accumulated = 0;
    while (true) {
      final needed = xpToNextLevel(level);
      if (accumulated + needed > totalXp) break;
      accumulated += needed;
      level++;
      if (level >= 100) break;
    }
    return level;
  }

  /// XP acumulada hasta el inicio del nivel actual
  static int xpAtLevelStart(int level) {
    int total = 0;
    for (int i = 1; i < level; i++) {
      total += xpToNextLevel(i);
    }
    return total;
  }

  /// Multiplicador de bonus por racha
  static double streakMultiplier(int streakDays) {
    if (streakDays >= 30) return 2.0;
    if (streakDays >= 14) return 1.5;
    if (streakDays >= 7) return 1.25;
    if (streakDays >= 3) return 1.15;
    return 1.0;
  }
}
