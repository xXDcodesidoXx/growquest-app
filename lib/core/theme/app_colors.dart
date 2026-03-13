import 'package:flutter/material.dart';

class AppColors {
  // Primary purple gradient
  static const Color primary = Color(0xFF7C6FFF);
  static const Color primaryLight = Color(0xFF9D94FF);
  static const Color primaryDark = Color(0xFF5A4FD9);

  // Backgrounds (deep dark blue-black)
  static const Color background = Color(0xFF0A0A1A);
  static const Color surface = Color(0xFF12122A);
  static const Color surfaceVariant = Color(0xFF1A1A35);
  static const Color surfaceHighlight = Color(0xFF22224A);

  // XP / Gamification
  static const Color xpGold = Color(0xFFFFD700);
  static const Color xpGoldDim = Color(0xFFB8980A);
  static const Color xpGoldGlow = Color(0xFFFFE657);

  // Streaks
  static const Color streakFire = Color(0xFFFF6B35);
  static const Color streakFireDim = Color(0xFFCC4400);

  // Status
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFFF5252);
  static const Color warning = Color(0xFFFFB830);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0CC);
  static const Color textMuted = Color(0xFF6A6A8A);

  // Borders/Dividers
  static const Color divider = Color(0xFF2A2A4A);
  static const Color borderSubtle = Color(0xFF1E1E3E);

  // Glass / overlay helpers
  static const Color glassOverlay = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x22FFFFFF);

  // Difficulty colors
  static const Color diffEasy = Color(0xFF4CAF50);
  static const Color diffMedium = Color(0xFFFFB830);
  static const Color diffHard = Color(0xFFFF6B35);
  static const Color diffExpert = Color(0xFFFF5252);
  static const Color diffLegendary = Color(0xFF9C27B0);

  // Achievement rarities
  static const Color rarityCommon = Color(0xFF78909C);
  static const Color rarityUncommon = Color(0xFF4CAF50);
  static const Color rarityRare = Color(0xFF2196F3);
  static const Color rarityEpic = Color(0xFF9C27B0);
  static const Color rarityLegendary = Color(0xFFFFD700);

  // Gradients helpers
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryDark, primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient xpGradient = LinearGradient(
    colors: [Color(0xFFB8980A), xpGold, xpGoldGlow],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [surface, surfaceVariant],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Hero header gradient (rich deep purple)
  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF2A1B6E), Color(0xFF1A1444), Color(0xFF12122A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Streak gradient
  static const LinearGradient streakGradient = LinearGradient(
    colors: [Color(0xFFFF6B35), Color(0xFFFF9F1C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
