import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'tables/activities_table.dart';
import 'tables/activity_logs_table.dart';
import 'tables/profile_table.dart';
import 'tables/achievements_table.dart';
import 'tables/monthly_history_table.dart';
import 'daos/activities_dao.dart';
import 'daos/activity_logs_dao.dart';
import 'daos/profile_dao.dart';
import 'daos/achievements_dao.dart';
import 'daos/monthly_history_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Activities,
    ActivityLogs,
    Profile,
    UserAchievements,
    MonthlyHistory,
  ],
  daos: [
    ActivitiesDao,
    ActivityLogsDao,
    ProfileDao,
    AchievementsDao,
    MonthlyHistoryDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _seedDefaultActivities();
        },
      );

  Future<void> _seedDefaultActivities() async {
    final defaults = [
      ActivitiesCompanion.insert(
        name: 'Ejercicio',
        description: const Value('Actividad física o deporte'),
        icon: const Value('🏃'),
        colorHex: const Value('#FF6B35'),
        difficulty: const Value(3),
        xpValue: const Value(30),
        isDefault: const Value(true),
      ),
      ActivitiesCompanion.insert(
        name: 'Lectura',
        description: const Value('Leer un libro o artículo'),
        icon: const Value('📚'),
        colorHex: const Value('#4FC3F7'),
        difficulty: const Value(2),
        xpValue: const Value(20),
        isDefault: const Value(true),
      ),
      ActivitiesCompanion.insert(
        name: 'Meditación',
        description: const Value('Práctica de mindfulness'),
        icon: const Value('🧘'),
        colorHex: const Value('#9C27B0'),
        difficulty: const Value(2),
        xpValue: const Value(20),
        isDefault: const Value(true),
      ),
      ActivitiesCompanion.insert(
        name: 'Estudio',
        description: const Value('Aprender algo nuevo'),
        icon: const Value('🎓'),
        colorHex: const Value('#6C63FF'),
        difficulty: const Value(3),
        xpValue: const Value(25),
        isDefault: const Value(true),
      ),
      ActivitiesCompanion.insert(
        name: 'Nutrición',
        description: const Value('Comer de forma saludable'),
        icon: const Value('🥗'),
        colorHex: const Value('#4CAF50'),
        difficulty: const Value(2),
        xpValue: const Value(15),
        isDefault: const Value(true),
      ),
      ActivitiesCompanion.insert(
        name: 'Hidratación',
        description: const Value('Beber suficiente agua'),
        icon: const Value('💧'),
        colorHex: const Value('#03A9F4'),
        difficulty: const Value(1),
        xpValue: const Value(10),
        isDefault: const Value(true),
      ),
      ActivitiesCompanion.insert(
        name: 'Sueño',
        description: const Value('Dormir las horas necesarias'),
        icon: const Value('😴'),
        colorHex: const Value('#3F51B5'),
        difficulty: const Value(1),
        xpValue: const Value(15),
        isDefault: const Value(true),
      ),
    ];

    for (final activity in defaults) {
      await into(activities).insert(activity);
    }
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'growquest.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
