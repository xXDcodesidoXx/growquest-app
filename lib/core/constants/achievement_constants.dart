enum AchievementRarity { common, uncommon, rare, epic, legendary }

enum AchievementCategory { streak, activities, levels, variety, xp, social }

class AchievementDefinition {
  final String id;
  final String title;
  final String description;
  final AchievementCategory category;
  final AchievementRarity rarity;
  final String icon;
  final int targetValue;

  const AchievementDefinition({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.rarity,
    required this.icon,
    required this.targetValue,
  });
}

class AchievementConstants {
  AchievementConstants._();

  static const List<AchievementDefinition> all = [
    // --- RACHAS ---
    AchievementDefinition(
      id: 'streak_3',
      title: 'Calentando motores',
      description: 'Mantén una racha de 3 días',
      category: AchievementCategory.streak,
      rarity: AchievementRarity.common,
      icon: '🔥',
      targetValue: 3,
    ),
    AchievementDefinition(
      id: 'streak_7',
      title: 'Semana perfecta',
      description: 'Mantén una racha de 7 días',
      category: AchievementCategory.streak,
      rarity: AchievementRarity.uncommon,
      icon: '🔥',
      targetValue: 7,
    ),
    AchievementDefinition(
      id: 'streak_15',
      title: 'Quincenal',
      description: 'Mantén una racha de 15 días',
      category: AchievementCategory.streak,
      rarity: AchievementRarity.rare,
      icon: '⚡',
      targetValue: 15,
    ),
    AchievementDefinition(
      id: 'streak_30',
      title: 'Mes de hierro',
      description: 'Mantén una racha de 30 días',
      category: AchievementCategory.streak,
      rarity: AchievementRarity.epic,
      icon: '💪',
      targetValue: 30,
    ),
    AchievementDefinition(
      id: 'streak_60',
      title: 'Invicto',
      description: 'Mantén una racha de 60 días',
      category: AchievementCategory.streak,
      rarity: AchievementRarity.epic,
      icon: '🛡️',
      targetValue: 60,
    ),
    AchievementDefinition(
      id: 'streak_100',
      title: 'Leyenda viva',
      description: 'Mantén una racha de 100 días',
      category: AchievementCategory.streak,
      rarity: AchievementRarity.legendary,
      icon: '👑',
      targetValue: 100,
    ),

    // --- ACTIVIDADES REGISTRADAS ---
    AchievementDefinition(
      id: 'activities_1',
      title: 'Primer paso',
      description: 'Registra tu primera actividad',
      category: AchievementCategory.activities,
      rarity: AchievementRarity.common,
      icon: '🌱',
      targetValue: 1,
    ),
    AchievementDefinition(
      id: 'activities_10',
      title: 'Arrancando',
      description: 'Registra 10 actividades',
      category: AchievementCategory.activities,
      rarity: AchievementRarity.common,
      icon: '🚀',
      targetValue: 10,
    ),
    AchievementDefinition(
      id: 'activities_50',
      title: 'En forma',
      description: 'Registra 50 actividades',
      category: AchievementCategory.activities,
      rarity: AchievementRarity.uncommon,
      icon: '💪',
      targetValue: 50,
    ),
    AchievementDefinition(
      id: 'activities_100',
      title: 'Centurión',
      description: 'Registra 100 actividades',
      category: AchievementCategory.activities,
      rarity: AchievementRarity.rare,
      icon: '⚔️',
      targetValue: 100,
    ),
    AchievementDefinition(
      id: 'activities_250',
      title: 'Máquina',
      description: 'Registra 250 actividades',
      category: AchievementCategory.activities,
      rarity: AchievementRarity.epic,
      icon: '🤖',
      targetValue: 250,
    ),
    AchievementDefinition(
      id: 'activities_500',
      title: 'Sin límites',
      description: 'Registra 500 actividades',
      category: AchievementCategory.activities,
      rarity: AchievementRarity.legendary,
      icon: '♾️',
      targetValue: 500,
    ),

    // --- NIVELES ---
    AchievementDefinition(
      id: 'level_5',
      title: 'Novato',
      description: 'Alcanza el nivel 5',
      category: AchievementCategory.levels,
      rarity: AchievementRarity.common,
      icon: '⭐',
      targetValue: 5,
    ),
    AchievementDefinition(
      id: 'level_10',
      title: 'Aprendiz',
      description: 'Alcanza el nivel 10',
      category: AchievementCategory.levels,
      rarity: AchievementRarity.uncommon,
      icon: '⭐',
      targetValue: 10,
    ),
    AchievementDefinition(
      id: 'level_15',
      title: 'Comprometido',
      description: 'Alcanza el nivel 15',
      category: AchievementCategory.levels,
      rarity: AchievementRarity.uncommon,
      icon: '🌟',
      targetValue: 15,
    ),
    AchievementDefinition(
      id: 'level_20',
      title: 'Veterano',
      description: 'Alcanza el nivel 20',
      category: AchievementCategory.levels,
      rarity: AchievementRarity.rare,
      icon: '💫',
      targetValue: 20,
    ),
    AchievementDefinition(
      id: 'level_30',
      title: 'Élite',
      description: 'Alcanza el nivel 30',
      category: AchievementCategory.levels,
      rarity: AchievementRarity.epic,
      icon: '🏆',
      targetValue: 30,
    ),
    AchievementDefinition(
      id: 'level_50',
      title: 'Leyenda',
      description: 'Alcanza el nivel 50',
      category: AchievementCategory.levels,
      rarity: AchievementRarity.legendary,
      icon: '👑',
      targetValue: 50,
    ),

    // --- VARIEDAD ---
    AchievementDefinition(
      id: 'variety_5',
      title: 'Explorador',
      description: 'Realiza 5 actividades distintas',
      category: AchievementCategory.variety,
      rarity: AchievementRarity.common,
      icon: '🗺️',
      targetValue: 5,
    ),
    AchievementDefinition(
      id: 'variety_10',
      title: 'Versátil',
      description: 'Realiza 10 actividades distintas',
      category: AchievementCategory.variety,
      rarity: AchievementRarity.uncommon,
      icon: '🎯',
      targetValue: 10,
    ),
    AchievementDefinition(
      id: 'variety_20',
      title: 'Todoterreno',
      description: 'Realiza 20 actividades distintas',
      category: AchievementCategory.variety,
      rarity: AchievementRarity.rare,
      icon: '🦋',
      targetValue: 20,
    ),

    // --- XP TOTAL (lifetime) ---
    AchievementDefinition(
      id: 'xp_1000',
      title: 'Primer millar',
      description: 'Acumula 1.000 XP total',
      category: AchievementCategory.xp,
      rarity: AchievementRarity.common,
      icon: '✨',
      targetValue: 1000,
    ),
    AchievementDefinition(
      id: 'xp_5000',
      title: 'Acumulador',
      description: 'Acumula 5.000 XP total',
      category: AchievementCategory.xp,
      rarity: AchievementRarity.uncommon,
      icon: '💎',
      targetValue: 5000,
    ),
    AchievementDefinition(
      id: 'xp_10000',
      title: 'Poderoso',
      description: 'Acumula 10.000 XP total',
      category: AchievementCategory.xp,
      rarity: AchievementRarity.rare,
      icon: '⚡',
      targetValue: 10000,
    ),
    AchievementDefinition(
      id: 'xp_50000',
      title: 'Imparable',
      description: 'Acumula 50.000 XP total',
      category: AchievementCategory.xp,
      rarity: AchievementRarity.legendary,
      icon: '🌌',
      targetValue: 50000,
    ),

    // --- SOCIAL ---
    AchievementDefinition(
      id: 'social_friend_1',
      title: 'Conectado',
      description: 'Añade tu primer amigo',
      category: AchievementCategory.social,
      rarity: AchievementRarity.common,
      icon: '🤝',
      targetValue: 1,
    ),
    AchievementDefinition(
      id: 'social_friend_5',
      title: 'Sociable',
      description: 'Añade 5 amigos',
      category: AchievementCategory.social,
      rarity: AchievementRarity.uncommon,
      icon: '👥',
      targetValue: 5,
    ),
    AchievementDefinition(
      id: 'social_friend_15',
      title: 'Popular',
      description: 'Añade 15 amigos',
      category: AchievementCategory.social,
      rarity: AchievementRarity.rare,
      icon: '🌐',
      targetValue: 15,
    ),
    AchievementDefinition(
      id: 'social_follower_1',
      title: 'Inspiración',
      description: 'Alguien te añade como amigo',
      category: AchievementCategory.social,
      rarity: AchievementRarity.uncommon,
      icon: '💡',
      targetValue: 1,
    ),
    AchievementDefinition(
      id: 'social_follower_10',
      title: 'Referente',
      description: '10 personas te añaden como amigo',
      category: AchievementCategory.social,
      rarity: AchievementRarity.epic,
      icon: '🌟',
      targetValue: 10,
    ),
  ];

  static AchievementDefinition? findById(String id) {
    try {
      return all.firstWhere((a) => a.id == id);
    } catch (_) {
      return null;
    }
  }
}
