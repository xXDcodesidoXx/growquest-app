// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ActivitiesTable extends Activities
    with TableInfo<$ActivitiesTable, Activity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActivitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('🎯'),
  );
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
    'color_hex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('#6C63FF'),
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  @override
  late final GeneratedColumn<int> difficulty = GeneratedColumn<int>(
    'difficulty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _xpValueMeta = const VerificationMeta(
    'xpValue',
  );
  @override
  late final GeneratedColumn<int> xpValue = GeneratedColumn<int>(
    'xp_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
    'is_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    icon,
    colorHex,
    difficulty,
    xpValue,
    isDefault,
    isActive,
    isDeleted,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'activities';
  @override
  VerificationContext validateIntegrity(
    Insertable<Activity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    }
    if (data.containsKey('xp_value')) {
      context.handle(
        _xpValueMeta,
        xpValue.isAcceptableOrUnknown(data['xp_value']!, _xpValueMeta),
      );
    }
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Activity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Activity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_hex'],
      )!,
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}difficulty'],
      )!,
      xpValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}xp_value'],
      )!,
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_default'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ActivitiesTable createAlias(String alias) {
    return $ActivitiesTable(attachedDatabase, alias);
  }
}

class Activity extends DataClass implements Insertable<Activity> {
  final int id;
  final String name;
  final String? description;
  final String icon;
  final String colorHex;
  final int difficulty;
  final int xpValue;
  final bool isDefault;
  final bool isActive;
  final bool isDeleted;
  final DateTime createdAt;
  const Activity({
    required this.id,
    required this.name,
    this.description,
    required this.icon,
    required this.colorHex,
    required this.difficulty,
    required this.xpValue,
    required this.isDefault,
    required this.isActive,
    required this.isDeleted,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['icon'] = Variable<String>(icon);
    map['color_hex'] = Variable<String>(colorHex);
    map['difficulty'] = Variable<int>(difficulty);
    map['xp_value'] = Variable<int>(xpValue);
    map['is_default'] = Variable<bool>(isDefault);
    map['is_active'] = Variable<bool>(isActive);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ActivitiesCompanion toCompanion(bool nullToAbsent) {
    return ActivitiesCompanion(
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      icon: Value(icon),
      colorHex: Value(colorHex),
      difficulty: Value(difficulty),
      xpValue: Value(xpValue),
      isDefault: Value(isDefault),
      isActive: Value(isActive),
      isDeleted: Value(isDeleted),
      createdAt: Value(createdAt),
    );
  }

  factory Activity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Activity(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      icon: serializer.fromJson<String>(json['icon']),
      colorHex: serializer.fromJson<String>(json['colorHex']),
      difficulty: serializer.fromJson<int>(json['difficulty']),
      xpValue: serializer.fromJson<int>(json['xpValue']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'icon': serializer.toJson<String>(icon),
      'colorHex': serializer.toJson<String>(colorHex),
      'difficulty': serializer.toJson<int>(difficulty),
      'xpValue': serializer.toJson<int>(xpValue),
      'isDefault': serializer.toJson<bool>(isDefault),
      'isActive': serializer.toJson<bool>(isActive),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Activity copyWith({
    int? id,
    String? name,
    Value<String?> description = const Value.absent(),
    String? icon,
    String? colorHex,
    int? difficulty,
    int? xpValue,
    bool? isDefault,
    bool? isActive,
    bool? isDeleted,
    DateTime? createdAt,
  }) => Activity(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    icon: icon ?? this.icon,
    colorHex: colorHex ?? this.colorHex,
    difficulty: difficulty ?? this.difficulty,
    xpValue: xpValue ?? this.xpValue,
    isDefault: isDefault ?? this.isDefault,
    isActive: isActive ?? this.isActive,
    isDeleted: isDeleted ?? this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
  );
  Activity copyWithCompanion(ActivitiesCompanion data) {
    return Activity(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      icon: data.icon.present ? data.icon.value : this.icon,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      xpValue: data.xpValue.present ? data.xpValue.value : this.xpValue,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Activity(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('icon: $icon, ')
          ..write('colorHex: $colorHex, ')
          ..write('difficulty: $difficulty, ')
          ..write('xpValue: $xpValue, ')
          ..write('isDefault: $isDefault, ')
          ..write('isActive: $isActive, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    description,
    icon,
    colorHex,
    difficulty,
    xpValue,
    isDefault,
    isActive,
    isDeleted,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Activity &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.icon == this.icon &&
          other.colorHex == this.colorHex &&
          other.difficulty == this.difficulty &&
          other.xpValue == this.xpValue &&
          other.isDefault == this.isDefault &&
          other.isActive == this.isActive &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt);
}

class ActivitiesCompanion extends UpdateCompanion<Activity> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<String> icon;
  final Value<String> colorHex;
  final Value<int> difficulty;
  final Value<int> xpValue;
  final Value<bool> isDefault;
  final Value<bool> isActive;
  final Value<bool> isDeleted;
  final Value<DateTime> createdAt;
  const ActivitiesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.icon = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.xpValue = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ActivitiesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    this.icon = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.xpValue = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Activity> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? icon,
    Expression<String>? colorHex,
    Expression<int>? difficulty,
    Expression<int>? xpValue,
    Expression<bool>? isDefault,
    Expression<bool>? isActive,
    Expression<bool>? isDeleted,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (icon != null) 'icon': icon,
      if (colorHex != null) 'color_hex': colorHex,
      if (difficulty != null) 'difficulty': difficulty,
      if (xpValue != null) 'xp_value': xpValue,
      if (isDefault != null) 'is_default': isDefault,
      if (isActive != null) 'is_active': isActive,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ActivitiesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? description,
    Value<String>? icon,
    Value<String>? colorHex,
    Value<int>? difficulty,
    Value<int>? xpValue,
    Value<bool>? isDefault,
    Value<bool>? isActive,
    Value<bool>? isDeleted,
    Value<DateTime>? createdAt,
  }) {
    return ActivitiesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      colorHex: colorHex ?? this.colorHex,
      difficulty: difficulty ?? this.difficulty,
      xpValue: xpValue ?? this.xpValue,
      isDefault: isDefault ?? this.isDefault,
      isActive: isActive ?? this.isActive,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<int>(difficulty.value);
    }
    if (xpValue.present) {
      map['xp_value'] = Variable<int>(xpValue.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActivitiesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('icon: $icon, ')
          ..write('colorHex: $colorHex, ')
          ..write('difficulty: $difficulty, ')
          ..write('xpValue: $xpValue, ')
          ..write('isDefault: $isDefault, ')
          ..write('isActive: $isActive, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ActivityLogsTable extends ActivityLogs
    with TableInfo<$ActivityLogsTable, ActivityLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActivityLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _activityIdMeta = const VerificationMeta(
    'activityId',
  );
  @override
  late final GeneratedColumn<int> activityId = GeneratedColumn<int>(
    'activity_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES activities (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<DateTime> loggedAt = GeneratedColumn<DateTime>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseXpMeta = const VerificationMeta('baseXp');
  @override
  late final GeneratedColumn<int> baseXp = GeneratedColumn<int>(
    'base_xp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _streakMultiplierMeta = const VerificationMeta(
    'streakMultiplier',
  );
  @override
  late final GeneratedColumn<double> streakMultiplier = GeneratedColumn<double>(
    'streak_multiplier',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  static const VerificationMeta _totalXpEarnedMeta = const VerificationMeta(
    'totalXpEarned',
  );
  @override
  late final GeneratedColumn<int> totalXpEarned = GeneratedColumn<int>(
    'total_xp_earned',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _globalStreakAtLogMeta = const VerificationMeta(
    'globalStreakAtLog',
  );
  @override
  late final GeneratedColumn<int> globalStreakAtLog = GeneratedColumn<int>(
    'global_streak_at_log',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _activityStreakAtLogMeta =
      const VerificationMeta('activityStreakAtLog');
  @override
  late final GeneratedColumn<int> activityStreakAtLog = GeneratedColumn<int>(
    'activity_streak_at_log',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    activityId,
    loggedAt,
    baseXp,
    streakMultiplier,
    totalXpEarned,
    globalStreakAtLog,
    activityStreakAtLog,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'activity_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActivityLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('activity_id')) {
      context.handle(
        _activityIdMeta,
        activityId.isAcceptableOrUnknown(data['activity_id']!, _activityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_activityIdMeta);
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('base_xp')) {
      context.handle(
        _baseXpMeta,
        baseXp.isAcceptableOrUnknown(data['base_xp']!, _baseXpMeta),
      );
    } else if (isInserting) {
      context.missing(_baseXpMeta);
    }
    if (data.containsKey('streak_multiplier')) {
      context.handle(
        _streakMultiplierMeta,
        streakMultiplier.isAcceptableOrUnknown(
          data['streak_multiplier']!,
          _streakMultiplierMeta,
        ),
      );
    }
    if (data.containsKey('total_xp_earned')) {
      context.handle(
        _totalXpEarnedMeta,
        totalXpEarned.isAcceptableOrUnknown(
          data['total_xp_earned']!,
          _totalXpEarnedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalXpEarnedMeta);
    }
    if (data.containsKey('global_streak_at_log')) {
      context.handle(
        _globalStreakAtLogMeta,
        globalStreakAtLog.isAcceptableOrUnknown(
          data['global_streak_at_log']!,
          _globalStreakAtLogMeta,
        ),
      );
    }
    if (data.containsKey('activity_streak_at_log')) {
      context.handle(
        _activityStreakAtLogMeta,
        activityStreakAtLog.isAcceptableOrUnknown(
          data['activity_streak_at_log']!,
          _activityStreakAtLogMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActivityLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActivityLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      activityId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}activity_id'],
      )!,
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}logged_at'],
      )!,
      baseXp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_xp'],
      )!,
      streakMultiplier: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}streak_multiplier'],
      )!,
      totalXpEarned: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_xp_earned'],
      )!,
      globalStreakAtLog: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}global_streak_at_log'],
      )!,
      activityStreakAtLog: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}activity_streak_at_log'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $ActivityLogsTable createAlias(String alias) {
    return $ActivityLogsTable(attachedDatabase, alias);
  }
}

class ActivityLog extends DataClass implements Insertable<ActivityLog> {
  final int id;
  final int activityId;
  final DateTime loggedAt;
  final int baseXp;
  final double streakMultiplier;
  final int totalXpEarned;
  final int globalStreakAtLog;
  final int activityStreakAtLog;
  final String? notes;
  const ActivityLog({
    required this.id,
    required this.activityId,
    required this.loggedAt,
    required this.baseXp,
    required this.streakMultiplier,
    required this.totalXpEarned,
    required this.globalStreakAtLog,
    required this.activityStreakAtLog,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['activity_id'] = Variable<int>(activityId);
    map['logged_at'] = Variable<DateTime>(loggedAt);
    map['base_xp'] = Variable<int>(baseXp);
    map['streak_multiplier'] = Variable<double>(streakMultiplier);
    map['total_xp_earned'] = Variable<int>(totalXpEarned);
    map['global_streak_at_log'] = Variable<int>(globalStreakAtLog);
    map['activity_streak_at_log'] = Variable<int>(activityStreakAtLog);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  ActivityLogsCompanion toCompanion(bool nullToAbsent) {
    return ActivityLogsCompanion(
      id: Value(id),
      activityId: Value(activityId),
      loggedAt: Value(loggedAt),
      baseXp: Value(baseXp),
      streakMultiplier: Value(streakMultiplier),
      totalXpEarned: Value(totalXpEarned),
      globalStreakAtLog: Value(globalStreakAtLog),
      activityStreakAtLog: Value(activityStreakAtLog),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory ActivityLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActivityLog(
      id: serializer.fromJson<int>(json['id']),
      activityId: serializer.fromJson<int>(json['activityId']),
      loggedAt: serializer.fromJson<DateTime>(json['loggedAt']),
      baseXp: serializer.fromJson<int>(json['baseXp']),
      streakMultiplier: serializer.fromJson<double>(json['streakMultiplier']),
      totalXpEarned: serializer.fromJson<int>(json['totalXpEarned']),
      globalStreakAtLog: serializer.fromJson<int>(json['globalStreakAtLog']),
      activityStreakAtLog: serializer.fromJson<int>(
        json['activityStreakAtLog'],
      ),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'activityId': serializer.toJson<int>(activityId),
      'loggedAt': serializer.toJson<DateTime>(loggedAt),
      'baseXp': serializer.toJson<int>(baseXp),
      'streakMultiplier': serializer.toJson<double>(streakMultiplier),
      'totalXpEarned': serializer.toJson<int>(totalXpEarned),
      'globalStreakAtLog': serializer.toJson<int>(globalStreakAtLog),
      'activityStreakAtLog': serializer.toJson<int>(activityStreakAtLog),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  ActivityLog copyWith({
    int? id,
    int? activityId,
    DateTime? loggedAt,
    int? baseXp,
    double? streakMultiplier,
    int? totalXpEarned,
    int? globalStreakAtLog,
    int? activityStreakAtLog,
    Value<String?> notes = const Value.absent(),
  }) => ActivityLog(
    id: id ?? this.id,
    activityId: activityId ?? this.activityId,
    loggedAt: loggedAt ?? this.loggedAt,
    baseXp: baseXp ?? this.baseXp,
    streakMultiplier: streakMultiplier ?? this.streakMultiplier,
    totalXpEarned: totalXpEarned ?? this.totalXpEarned,
    globalStreakAtLog: globalStreakAtLog ?? this.globalStreakAtLog,
    activityStreakAtLog: activityStreakAtLog ?? this.activityStreakAtLog,
    notes: notes.present ? notes.value : this.notes,
  );
  ActivityLog copyWithCompanion(ActivityLogsCompanion data) {
    return ActivityLog(
      id: data.id.present ? data.id.value : this.id,
      activityId: data.activityId.present
          ? data.activityId.value
          : this.activityId,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      baseXp: data.baseXp.present ? data.baseXp.value : this.baseXp,
      streakMultiplier: data.streakMultiplier.present
          ? data.streakMultiplier.value
          : this.streakMultiplier,
      totalXpEarned: data.totalXpEarned.present
          ? data.totalXpEarned.value
          : this.totalXpEarned,
      globalStreakAtLog: data.globalStreakAtLog.present
          ? data.globalStreakAtLog.value
          : this.globalStreakAtLog,
      activityStreakAtLog: data.activityStreakAtLog.present
          ? data.activityStreakAtLog.value
          : this.activityStreakAtLog,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActivityLog(')
          ..write('id: $id, ')
          ..write('activityId: $activityId, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('baseXp: $baseXp, ')
          ..write('streakMultiplier: $streakMultiplier, ')
          ..write('totalXpEarned: $totalXpEarned, ')
          ..write('globalStreakAtLog: $globalStreakAtLog, ')
          ..write('activityStreakAtLog: $activityStreakAtLog, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    activityId,
    loggedAt,
    baseXp,
    streakMultiplier,
    totalXpEarned,
    globalStreakAtLog,
    activityStreakAtLog,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActivityLog &&
          other.id == this.id &&
          other.activityId == this.activityId &&
          other.loggedAt == this.loggedAt &&
          other.baseXp == this.baseXp &&
          other.streakMultiplier == this.streakMultiplier &&
          other.totalXpEarned == this.totalXpEarned &&
          other.globalStreakAtLog == this.globalStreakAtLog &&
          other.activityStreakAtLog == this.activityStreakAtLog &&
          other.notes == this.notes);
}

class ActivityLogsCompanion extends UpdateCompanion<ActivityLog> {
  final Value<int> id;
  final Value<int> activityId;
  final Value<DateTime> loggedAt;
  final Value<int> baseXp;
  final Value<double> streakMultiplier;
  final Value<int> totalXpEarned;
  final Value<int> globalStreakAtLog;
  final Value<int> activityStreakAtLog;
  final Value<String?> notes;
  const ActivityLogsCompanion({
    this.id = const Value.absent(),
    this.activityId = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.baseXp = const Value.absent(),
    this.streakMultiplier = const Value.absent(),
    this.totalXpEarned = const Value.absent(),
    this.globalStreakAtLog = const Value.absent(),
    this.activityStreakAtLog = const Value.absent(),
    this.notes = const Value.absent(),
  });
  ActivityLogsCompanion.insert({
    this.id = const Value.absent(),
    required int activityId,
    required DateTime loggedAt,
    required int baseXp,
    this.streakMultiplier = const Value.absent(),
    required int totalXpEarned,
    this.globalStreakAtLog = const Value.absent(),
    this.activityStreakAtLog = const Value.absent(),
    this.notes = const Value.absent(),
  }) : activityId = Value(activityId),
       loggedAt = Value(loggedAt),
       baseXp = Value(baseXp),
       totalXpEarned = Value(totalXpEarned);
  static Insertable<ActivityLog> custom({
    Expression<int>? id,
    Expression<int>? activityId,
    Expression<DateTime>? loggedAt,
    Expression<int>? baseXp,
    Expression<double>? streakMultiplier,
    Expression<int>? totalXpEarned,
    Expression<int>? globalStreakAtLog,
    Expression<int>? activityStreakAtLog,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (activityId != null) 'activity_id': activityId,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (baseXp != null) 'base_xp': baseXp,
      if (streakMultiplier != null) 'streak_multiplier': streakMultiplier,
      if (totalXpEarned != null) 'total_xp_earned': totalXpEarned,
      if (globalStreakAtLog != null) 'global_streak_at_log': globalStreakAtLog,
      if (activityStreakAtLog != null)
        'activity_streak_at_log': activityStreakAtLog,
      if (notes != null) 'notes': notes,
    });
  }

  ActivityLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? activityId,
    Value<DateTime>? loggedAt,
    Value<int>? baseXp,
    Value<double>? streakMultiplier,
    Value<int>? totalXpEarned,
    Value<int>? globalStreakAtLog,
    Value<int>? activityStreakAtLog,
    Value<String?>? notes,
  }) {
    return ActivityLogsCompanion(
      id: id ?? this.id,
      activityId: activityId ?? this.activityId,
      loggedAt: loggedAt ?? this.loggedAt,
      baseXp: baseXp ?? this.baseXp,
      streakMultiplier: streakMultiplier ?? this.streakMultiplier,
      totalXpEarned: totalXpEarned ?? this.totalXpEarned,
      globalStreakAtLog: globalStreakAtLog ?? this.globalStreakAtLog,
      activityStreakAtLog: activityStreakAtLog ?? this.activityStreakAtLog,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (activityId.present) {
      map['activity_id'] = Variable<int>(activityId.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<DateTime>(loggedAt.value);
    }
    if (baseXp.present) {
      map['base_xp'] = Variable<int>(baseXp.value);
    }
    if (streakMultiplier.present) {
      map['streak_multiplier'] = Variable<double>(streakMultiplier.value);
    }
    if (totalXpEarned.present) {
      map['total_xp_earned'] = Variable<int>(totalXpEarned.value);
    }
    if (globalStreakAtLog.present) {
      map['global_streak_at_log'] = Variable<int>(globalStreakAtLog.value);
    }
    if (activityStreakAtLog.present) {
      map['activity_streak_at_log'] = Variable<int>(activityStreakAtLog.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActivityLogsCompanion(')
          ..write('id: $id, ')
          ..write('activityId: $activityId, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('baseXp: $baseXp, ')
          ..write('streakMultiplier: $streakMultiplier, ')
          ..write('totalXpEarned: $totalXpEarned, ')
          ..write('globalStreakAtLog: $globalStreakAtLog, ')
          ..write('activityStreakAtLog: $activityStreakAtLog, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $ProfileTable extends Profile with TableInfo<$ProfileTable, ProfileData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfileTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _avatarUrlMeta = const VerificationMeta(
    'avatarUrl',
  );
  @override
  late final GeneratedColumn<String> avatarUrl = GeneratedColumn<String>(
    'avatar_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _friendCodeMeta = const VerificationMeta(
    'friendCode',
  );
  @override
  late final GeneratedColumn<String> friendCode = GeneratedColumn<String>(
    'friend_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _totalXpLifetimeMeta = const VerificationMeta(
    'totalXpLifetime',
  );
  @override
  late final GeneratedColumn<int> totalXpLifetime = GeneratedColumn<int>(
    'total_xp_lifetime',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _monthlyXpMeta = const VerificationMeta(
    'monthlyXp',
  );
  @override
  late final GeneratedColumn<int> monthlyXp = GeneratedColumn<int>(
    'monthly_xp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _currentMonthYearMeta = const VerificationMeta(
    'currentMonthYear',
  );
  @override
  late final GeneratedColumn<int> currentMonthYear = GeneratedColumn<int>(
    'current_month_year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _globalStreakMeta = const VerificationMeta(
    'globalStreak',
  );
  @override
  late final GeneratedColumn<int> globalStreak = GeneratedColumn<int>(
    'global_streak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastActivityDateMeta = const VerificationMeta(
    'lastActivityDate',
  );
  @override
  late final GeneratedColumn<DateTime> lastActivityDate =
      GeneratedColumn<DateTime>(
        'last_activity_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    username,
    displayName,
    avatarUrl,
    friendCode,
    totalXpLifetime,
    monthlyXp,
    currentMonthYear,
    globalStreak,
    lastActivityDate,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profile';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProfileData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    }
    if (data.containsKey('avatar_url')) {
      context.handle(
        _avatarUrlMeta,
        avatarUrl.isAcceptableOrUnknown(data['avatar_url']!, _avatarUrlMeta),
      );
    }
    if (data.containsKey('friend_code')) {
      context.handle(
        _friendCodeMeta,
        friendCode.isAcceptableOrUnknown(data['friend_code']!, _friendCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_friendCodeMeta);
    }
    if (data.containsKey('total_xp_lifetime')) {
      context.handle(
        _totalXpLifetimeMeta,
        totalXpLifetime.isAcceptableOrUnknown(
          data['total_xp_lifetime']!,
          _totalXpLifetimeMeta,
        ),
      );
    }
    if (data.containsKey('monthly_xp')) {
      context.handle(
        _monthlyXpMeta,
        monthlyXp.isAcceptableOrUnknown(data['monthly_xp']!, _monthlyXpMeta),
      );
    }
    if (data.containsKey('current_month_year')) {
      context.handle(
        _currentMonthYearMeta,
        currentMonthYear.isAcceptableOrUnknown(
          data['current_month_year']!,
          _currentMonthYearMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentMonthYearMeta);
    }
    if (data.containsKey('global_streak')) {
      context.handle(
        _globalStreakMeta,
        globalStreak.isAcceptableOrUnknown(
          data['global_streak']!,
          _globalStreakMeta,
        ),
      );
    }
    if (data.containsKey('last_activity_date')) {
      context.handle(
        _lastActivityDateMeta,
        lastActivityDate.isAcceptableOrUnknown(
          data['last_activity_date']!,
          _lastActivityDateMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProfileData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfileData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      ),
      avatarUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_url'],
      ),
      friendCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}friend_code'],
      )!,
      totalXpLifetime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_xp_lifetime'],
      )!,
      monthlyXp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monthly_xp'],
      )!,
      currentMonthYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_month_year'],
      )!,
      globalStreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}global_streak'],
      )!,
      lastActivityDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_activity_date'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ProfileTable createAlias(String alias) {
    return $ProfileTable(attachedDatabase, alias);
  }
}

class ProfileData extends DataClass implements Insertable<ProfileData> {
  final int id;
  final String username;
  final String? displayName;
  final String? avatarUrl;
  final String friendCode;
  final int totalXpLifetime;
  final int monthlyXp;
  final int currentMonthYear;
  final int globalStreak;
  final DateTime? lastActivityDate;
  final DateTime createdAt;
  const ProfileData({
    required this.id,
    required this.username,
    this.displayName,
    this.avatarUrl,
    required this.friendCode,
    required this.totalXpLifetime,
    required this.monthlyXp,
    required this.currentMonthYear,
    required this.globalStreak,
    this.lastActivityDate,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['username'] = Variable<String>(username);
    if (!nullToAbsent || displayName != null) {
      map['display_name'] = Variable<String>(displayName);
    }
    if (!nullToAbsent || avatarUrl != null) {
      map['avatar_url'] = Variable<String>(avatarUrl);
    }
    map['friend_code'] = Variable<String>(friendCode);
    map['total_xp_lifetime'] = Variable<int>(totalXpLifetime);
    map['monthly_xp'] = Variable<int>(monthlyXp);
    map['current_month_year'] = Variable<int>(currentMonthYear);
    map['global_streak'] = Variable<int>(globalStreak);
    if (!nullToAbsent || lastActivityDate != null) {
      map['last_activity_date'] = Variable<DateTime>(lastActivityDate);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ProfileCompanion toCompanion(bool nullToAbsent) {
    return ProfileCompanion(
      id: Value(id),
      username: Value(username),
      displayName: displayName == null && nullToAbsent
          ? const Value.absent()
          : Value(displayName),
      avatarUrl: avatarUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarUrl),
      friendCode: Value(friendCode),
      totalXpLifetime: Value(totalXpLifetime),
      monthlyXp: Value(monthlyXp),
      currentMonthYear: Value(currentMonthYear),
      globalStreak: Value(globalStreak),
      lastActivityDate: lastActivityDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastActivityDate),
      createdAt: Value(createdAt),
    );
  }

  factory ProfileData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfileData(
      id: serializer.fromJson<int>(json['id']),
      username: serializer.fromJson<String>(json['username']),
      displayName: serializer.fromJson<String?>(json['displayName']),
      avatarUrl: serializer.fromJson<String?>(json['avatarUrl']),
      friendCode: serializer.fromJson<String>(json['friendCode']),
      totalXpLifetime: serializer.fromJson<int>(json['totalXpLifetime']),
      monthlyXp: serializer.fromJson<int>(json['monthlyXp']),
      currentMonthYear: serializer.fromJson<int>(json['currentMonthYear']),
      globalStreak: serializer.fromJson<int>(json['globalStreak']),
      lastActivityDate: serializer.fromJson<DateTime?>(
        json['lastActivityDate'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'username': serializer.toJson<String>(username),
      'displayName': serializer.toJson<String?>(displayName),
      'avatarUrl': serializer.toJson<String?>(avatarUrl),
      'friendCode': serializer.toJson<String>(friendCode),
      'totalXpLifetime': serializer.toJson<int>(totalXpLifetime),
      'monthlyXp': serializer.toJson<int>(monthlyXp),
      'currentMonthYear': serializer.toJson<int>(currentMonthYear),
      'globalStreak': serializer.toJson<int>(globalStreak),
      'lastActivityDate': serializer.toJson<DateTime?>(lastActivityDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ProfileData copyWith({
    int? id,
    String? username,
    Value<String?> displayName = const Value.absent(),
    Value<String?> avatarUrl = const Value.absent(),
    String? friendCode,
    int? totalXpLifetime,
    int? monthlyXp,
    int? currentMonthYear,
    int? globalStreak,
    Value<DateTime?> lastActivityDate = const Value.absent(),
    DateTime? createdAt,
  }) => ProfileData(
    id: id ?? this.id,
    username: username ?? this.username,
    displayName: displayName.present ? displayName.value : this.displayName,
    avatarUrl: avatarUrl.present ? avatarUrl.value : this.avatarUrl,
    friendCode: friendCode ?? this.friendCode,
    totalXpLifetime: totalXpLifetime ?? this.totalXpLifetime,
    monthlyXp: monthlyXp ?? this.monthlyXp,
    currentMonthYear: currentMonthYear ?? this.currentMonthYear,
    globalStreak: globalStreak ?? this.globalStreak,
    lastActivityDate: lastActivityDate.present
        ? lastActivityDate.value
        : this.lastActivityDate,
    createdAt: createdAt ?? this.createdAt,
  );
  ProfileData copyWithCompanion(ProfileCompanion data) {
    return ProfileData(
      id: data.id.present ? data.id.value : this.id,
      username: data.username.present ? data.username.value : this.username,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      avatarUrl: data.avatarUrl.present ? data.avatarUrl.value : this.avatarUrl,
      friendCode: data.friendCode.present
          ? data.friendCode.value
          : this.friendCode,
      totalXpLifetime: data.totalXpLifetime.present
          ? data.totalXpLifetime.value
          : this.totalXpLifetime,
      monthlyXp: data.monthlyXp.present ? data.monthlyXp.value : this.monthlyXp,
      currentMonthYear: data.currentMonthYear.present
          ? data.currentMonthYear.value
          : this.currentMonthYear,
      globalStreak: data.globalStreak.present
          ? data.globalStreak.value
          : this.globalStreak,
      lastActivityDate: data.lastActivityDate.present
          ? data.lastActivityDate.value
          : this.lastActivityDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfileData(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('displayName: $displayName, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('friendCode: $friendCode, ')
          ..write('totalXpLifetime: $totalXpLifetime, ')
          ..write('monthlyXp: $monthlyXp, ')
          ..write('currentMonthYear: $currentMonthYear, ')
          ..write('globalStreak: $globalStreak, ')
          ..write('lastActivityDate: $lastActivityDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    username,
    displayName,
    avatarUrl,
    friendCode,
    totalXpLifetime,
    monthlyXp,
    currentMonthYear,
    globalStreak,
    lastActivityDate,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfileData &&
          other.id == this.id &&
          other.username == this.username &&
          other.displayName == this.displayName &&
          other.avatarUrl == this.avatarUrl &&
          other.friendCode == this.friendCode &&
          other.totalXpLifetime == this.totalXpLifetime &&
          other.monthlyXp == this.monthlyXp &&
          other.currentMonthYear == this.currentMonthYear &&
          other.globalStreak == this.globalStreak &&
          other.lastActivityDate == this.lastActivityDate &&
          other.createdAt == this.createdAt);
}

class ProfileCompanion extends UpdateCompanion<ProfileData> {
  final Value<int> id;
  final Value<String> username;
  final Value<String?> displayName;
  final Value<String?> avatarUrl;
  final Value<String> friendCode;
  final Value<int> totalXpLifetime;
  final Value<int> monthlyXp;
  final Value<int> currentMonthYear;
  final Value<int> globalStreak;
  final Value<DateTime?> lastActivityDate;
  final Value<DateTime> createdAt;
  const ProfileCompanion({
    this.id = const Value.absent(),
    this.username = const Value.absent(),
    this.displayName = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    this.friendCode = const Value.absent(),
    this.totalXpLifetime = const Value.absent(),
    this.monthlyXp = const Value.absent(),
    this.currentMonthYear = const Value.absent(),
    this.globalStreak = const Value.absent(),
    this.lastActivityDate = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ProfileCompanion.insert({
    this.id = const Value.absent(),
    required String username,
    this.displayName = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    required String friendCode,
    this.totalXpLifetime = const Value.absent(),
    this.monthlyXp = const Value.absent(),
    required int currentMonthYear,
    this.globalStreak = const Value.absent(),
    this.lastActivityDate = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : username = Value(username),
       friendCode = Value(friendCode),
       currentMonthYear = Value(currentMonthYear);
  static Insertable<ProfileData> custom({
    Expression<int>? id,
    Expression<String>? username,
    Expression<String>? displayName,
    Expression<String>? avatarUrl,
    Expression<String>? friendCode,
    Expression<int>? totalXpLifetime,
    Expression<int>? monthlyXp,
    Expression<int>? currentMonthYear,
    Expression<int>? globalStreak,
    Expression<DateTime>? lastActivityDate,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (username != null) 'username': username,
      if (displayName != null) 'display_name': displayName,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
      if (friendCode != null) 'friend_code': friendCode,
      if (totalXpLifetime != null) 'total_xp_lifetime': totalXpLifetime,
      if (monthlyXp != null) 'monthly_xp': monthlyXp,
      if (currentMonthYear != null) 'current_month_year': currentMonthYear,
      if (globalStreak != null) 'global_streak': globalStreak,
      if (lastActivityDate != null) 'last_activity_date': lastActivityDate,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ProfileCompanion copyWith({
    Value<int>? id,
    Value<String>? username,
    Value<String?>? displayName,
    Value<String?>? avatarUrl,
    Value<String>? friendCode,
    Value<int>? totalXpLifetime,
    Value<int>? monthlyXp,
    Value<int>? currentMonthYear,
    Value<int>? globalStreak,
    Value<DateTime?>? lastActivityDate,
    Value<DateTime>? createdAt,
  }) {
    return ProfileCompanion(
      id: id ?? this.id,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      friendCode: friendCode ?? this.friendCode,
      totalXpLifetime: totalXpLifetime ?? this.totalXpLifetime,
      monthlyXp: monthlyXp ?? this.monthlyXp,
      currentMonthYear: currentMonthYear ?? this.currentMonthYear,
      globalStreak: globalStreak ?? this.globalStreak,
      lastActivityDate: lastActivityDate ?? this.lastActivityDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (avatarUrl.present) {
      map['avatar_url'] = Variable<String>(avatarUrl.value);
    }
    if (friendCode.present) {
      map['friend_code'] = Variable<String>(friendCode.value);
    }
    if (totalXpLifetime.present) {
      map['total_xp_lifetime'] = Variable<int>(totalXpLifetime.value);
    }
    if (monthlyXp.present) {
      map['monthly_xp'] = Variable<int>(monthlyXp.value);
    }
    if (currentMonthYear.present) {
      map['current_month_year'] = Variable<int>(currentMonthYear.value);
    }
    if (globalStreak.present) {
      map['global_streak'] = Variable<int>(globalStreak.value);
    }
    if (lastActivityDate.present) {
      map['last_activity_date'] = Variable<DateTime>(lastActivityDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfileCompanion(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('displayName: $displayName, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('friendCode: $friendCode, ')
          ..write('totalXpLifetime: $totalXpLifetime, ')
          ..write('monthlyXp: $monthlyXp, ')
          ..write('currentMonthYear: $currentMonthYear, ')
          ..write('globalStreak: $globalStreak, ')
          ..write('lastActivityDate: $lastActivityDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $UserAchievementsTable extends UserAchievements
    with TableInfo<$UserAchievementsTable, UserAchievement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserAchievementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _achievementIdMeta = const VerificationMeta(
    'achievementId',
  );
  @override
  late final GeneratedColumn<String> achievementId = GeneratedColumn<String>(
    'achievement_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentProgressMeta = const VerificationMeta(
    'currentProgress',
  );
  @override
  late final GeneratedColumn<int> currentProgress = GeneratedColumn<int>(
    'current_progress',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isUnlockedMeta = const VerificationMeta(
    'isUnlocked',
  );
  @override
  late final GeneratedColumn<bool> isUnlocked = GeneratedColumn<bool>(
    'is_unlocked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_unlocked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _unlockedAtMeta = const VerificationMeta(
    'unlockedAt',
  );
  @override
  late final GeneratedColumn<DateTime> unlockedAt = GeneratedColumn<DateTime>(
    'unlocked_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    achievementId,
    currentProgress,
    isUnlocked,
    unlockedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_achievements';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserAchievement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('achievement_id')) {
      context.handle(
        _achievementIdMeta,
        achievementId.isAcceptableOrUnknown(
          data['achievement_id']!,
          _achievementIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_achievementIdMeta);
    }
    if (data.containsKey('current_progress')) {
      context.handle(
        _currentProgressMeta,
        currentProgress.isAcceptableOrUnknown(
          data['current_progress']!,
          _currentProgressMeta,
        ),
      );
    }
    if (data.containsKey('is_unlocked')) {
      context.handle(
        _isUnlockedMeta,
        isUnlocked.isAcceptableOrUnknown(data['is_unlocked']!, _isUnlockedMeta),
      );
    }
    if (data.containsKey('unlocked_at')) {
      context.handle(
        _unlockedAtMeta,
        unlockedAt.isAcceptableOrUnknown(data['unlocked_at']!, _unlockedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserAchievement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserAchievement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      achievementId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}achievement_id'],
      )!,
      currentProgress: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_progress'],
      )!,
      isUnlocked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_unlocked'],
      )!,
      unlockedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}unlocked_at'],
      ),
    );
  }

  @override
  $UserAchievementsTable createAlias(String alias) {
    return $UserAchievementsTable(attachedDatabase, alias);
  }
}

class UserAchievement extends DataClass implements Insertable<UserAchievement> {
  final int id;
  final String achievementId;
  final int currentProgress;
  final bool isUnlocked;
  final DateTime? unlockedAt;
  const UserAchievement({
    required this.id,
    required this.achievementId,
    required this.currentProgress,
    required this.isUnlocked,
    this.unlockedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['achievement_id'] = Variable<String>(achievementId);
    map['current_progress'] = Variable<int>(currentProgress);
    map['is_unlocked'] = Variable<bool>(isUnlocked);
    if (!nullToAbsent || unlockedAt != null) {
      map['unlocked_at'] = Variable<DateTime>(unlockedAt);
    }
    return map;
  }

  UserAchievementsCompanion toCompanion(bool nullToAbsent) {
    return UserAchievementsCompanion(
      id: Value(id),
      achievementId: Value(achievementId),
      currentProgress: Value(currentProgress),
      isUnlocked: Value(isUnlocked),
      unlockedAt: unlockedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(unlockedAt),
    );
  }

  factory UserAchievement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserAchievement(
      id: serializer.fromJson<int>(json['id']),
      achievementId: serializer.fromJson<String>(json['achievementId']),
      currentProgress: serializer.fromJson<int>(json['currentProgress']),
      isUnlocked: serializer.fromJson<bool>(json['isUnlocked']),
      unlockedAt: serializer.fromJson<DateTime?>(json['unlockedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'achievementId': serializer.toJson<String>(achievementId),
      'currentProgress': serializer.toJson<int>(currentProgress),
      'isUnlocked': serializer.toJson<bool>(isUnlocked),
      'unlockedAt': serializer.toJson<DateTime?>(unlockedAt),
    };
  }

  UserAchievement copyWith({
    int? id,
    String? achievementId,
    int? currentProgress,
    bool? isUnlocked,
    Value<DateTime?> unlockedAt = const Value.absent(),
  }) => UserAchievement(
    id: id ?? this.id,
    achievementId: achievementId ?? this.achievementId,
    currentProgress: currentProgress ?? this.currentProgress,
    isUnlocked: isUnlocked ?? this.isUnlocked,
    unlockedAt: unlockedAt.present ? unlockedAt.value : this.unlockedAt,
  );
  UserAchievement copyWithCompanion(UserAchievementsCompanion data) {
    return UserAchievement(
      id: data.id.present ? data.id.value : this.id,
      achievementId: data.achievementId.present
          ? data.achievementId.value
          : this.achievementId,
      currentProgress: data.currentProgress.present
          ? data.currentProgress.value
          : this.currentProgress,
      isUnlocked: data.isUnlocked.present
          ? data.isUnlocked.value
          : this.isUnlocked,
      unlockedAt: data.unlockedAt.present
          ? data.unlockedAt.value
          : this.unlockedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserAchievement(')
          ..write('id: $id, ')
          ..write('achievementId: $achievementId, ')
          ..write('currentProgress: $currentProgress, ')
          ..write('isUnlocked: $isUnlocked, ')
          ..write('unlockedAt: $unlockedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, achievementId, currentProgress, isUnlocked, unlockedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserAchievement &&
          other.id == this.id &&
          other.achievementId == this.achievementId &&
          other.currentProgress == this.currentProgress &&
          other.isUnlocked == this.isUnlocked &&
          other.unlockedAt == this.unlockedAt);
}

class UserAchievementsCompanion extends UpdateCompanion<UserAchievement> {
  final Value<int> id;
  final Value<String> achievementId;
  final Value<int> currentProgress;
  final Value<bool> isUnlocked;
  final Value<DateTime?> unlockedAt;
  const UserAchievementsCompanion({
    this.id = const Value.absent(),
    this.achievementId = const Value.absent(),
    this.currentProgress = const Value.absent(),
    this.isUnlocked = const Value.absent(),
    this.unlockedAt = const Value.absent(),
  });
  UserAchievementsCompanion.insert({
    this.id = const Value.absent(),
    required String achievementId,
    this.currentProgress = const Value.absent(),
    this.isUnlocked = const Value.absent(),
    this.unlockedAt = const Value.absent(),
  }) : achievementId = Value(achievementId);
  static Insertable<UserAchievement> custom({
    Expression<int>? id,
    Expression<String>? achievementId,
    Expression<int>? currentProgress,
    Expression<bool>? isUnlocked,
    Expression<DateTime>? unlockedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (achievementId != null) 'achievement_id': achievementId,
      if (currentProgress != null) 'current_progress': currentProgress,
      if (isUnlocked != null) 'is_unlocked': isUnlocked,
      if (unlockedAt != null) 'unlocked_at': unlockedAt,
    });
  }

  UserAchievementsCompanion copyWith({
    Value<int>? id,
    Value<String>? achievementId,
    Value<int>? currentProgress,
    Value<bool>? isUnlocked,
    Value<DateTime?>? unlockedAt,
  }) {
    return UserAchievementsCompanion(
      id: id ?? this.id,
      achievementId: achievementId ?? this.achievementId,
      currentProgress: currentProgress ?? this.currentProgress,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (achievementId.present) {
      map['achievement_id'] = Variable<String>(achievementId.value);
    }
    if (currentProgress.present) {
      map['current_progress'] = Variable<int>(currentProgress.value);
    }
    if (isUnlocked.present) {
      map['is_unlocked'] = Variable<bool>(isUnlocked.value);
    }
    if (unlockedAt.present) {
      map['unlocked_at'] = Variable<DateTime>(unlockedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserAchievementsCompanion(')
          ..write('id: $id, ')
          ..write('achievementId: $achievementId, ')
          ..write('currentProgress: $currentProgress, ')
          ..write('isUnlocked: $isUnlocked, ')
          ..write('unlockedAt: $unlockedAt')
          ..write(')'))
        .toString();
  }
}

class $MonthlyHistoryTable extends MonthlyHistory
    with TableInfo<$MonthlyHistoryTable, MonthlyHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MonthlyHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _monthYearMeta = const VerificationMeta(
    'monthYear',
  );
  @override
  late final GeneratedColumn<int> monthYear = GeneratedColumn<int>(
    'month_year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalXpMeta = const VerificationMeta(
    'totalXp',
  );
  @override
  late final GeneratedColumn<int> totalXp = GeneratedColumn<int>(
    'total_xp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _activitiesCountMeta = const VerificationMeta(
    'activitiesCount',
  );
  @override
  late final GeneratedColumn<int> activitiesCount = GeneratedColumn<int>(
    'activities_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _maxStreakMeta = const VerificationMeta(
    'maxStreak',
  );
  @override
  late final GeneratedColumn<int> maxStreak = GeneratedColumn<int>(
    'max_streak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _distinctActivitiesMeta =
      const VerificationMeta('distinctActivities');
  @override
  late final GeneratedColumn<int> distinctActivities = GeneratedColumn<int>(
    'distinct_activities',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _levelReachedMeta = const VerificationMeta(
    'levelReached',
  );
  @override
  late final GeneratedColumn<int> levelReached = GeneratedColumn<int>(
    'level_reached',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    monthYear,
    totalXp,
    activitiesCount,
    maxStreak,
    distinctActivities,
    levelReached,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'monthly_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<MonthlyHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('month_year')) {
      context.handle(
        _monthYearMeta,
        monthYear.isAcceptableOrUnknown(data['month_year']!, _monthYearMeta),
      );
    } else if (isInserting) {
      context.missing(_monthYearMeta);
    }
    if (data.containsKey('total_xp')) {
      context.handle(
        _totalXpMeta,
        totalXp.isAcceptableOrUnknown(data['total_xp']!, _totalXpMeta),
      );
    }
    if (data.containsKey('activities_count')) {
      context.handle(
        _activitiesCountMeta,
        activitiesCount.isAcceptableOrUnknown(
          data['activities_count']!,
          _activitiesCountMeta,
        ),
      );
    }
    if (data.containsKey('max_streak')) {
      context.handle(
        _maxStreakMeta,
        maxStreak.isAcceptableOrUnknown(data['max_streak']!, _maxStreakMeta),
      );
    }
    if (data.containsKey('distinct_activities')) {
      context.handle(
        _distinctActivitiesMeta,
        distinctActivities.isAcceptableOrUnknown(
          data['distinct_activities']!,
          _distinctActivitiesMeta,
        ),
      );
    }
    if (data.containsKey('level_reached')) {
      context.handle(
        _levelReachedMeta,
        levelReached.isAcceptableOrUnknown(
          data['level_reached']!,
          _levelReachedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MonthlyHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MonthlyHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      monthYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month_year'],
      )!,
      totalXp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_xp'],
      )!,
      activitiesCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}activities_count'],
      )!,
      maxStreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_streak'],
      )!,
      distinctActivities: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}distinct_activities'],
      )!,
      levelReached: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level_reached'],
      )!,
    );
  }

  @override
  $MonthlyHistoryTable createAlias(String alias) {
    return $MonthlyHistoryTable(attachedDatabase, alias);
  }
}

class MonthlyHistoryData extends DataClass
    implements Insertable<MonthlyHistoryData> {
  final int id;
  final int monthYear;
  final int totalXp;
  final int activitiesCount;
  final int maxStreak;
  final int distinctActivities;
  final int levelReached;
  const MonthlyHistoryData({
    required this.id,
    required this.monthYear,
    required this.totalXp,
    required this.activitiesCount,
    required this.maxStreak,
    required this.distinctActivities,
    required this.levelReached,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['month_year'] = Variable<int>(monthYear);
    map['total_xp'] = Variable<int>(totalXp);
    map['activities_count'] = Variable<int>(activitiesCount);
    map['max_streak'] = Variable<int>(maxStreak);
    map['distinct_activities'] = Variable<int>(distinctActivities);
    map['level_reached'] = Variable<int>(levelReached);
    return map;
  }

  MonthlyHistoryCompanion toCompanion(bool nullToAbsent) {
    return MonthlyHistoryCompanion(
      id: Value(id),
      monthYear: Value(monthYear),
      totalXp: Value(totalXp),
      activitiesCount: Value(activitiesCount),
      maxStreak: Value(maxStreak),
      distinctActivities: Value(distinctActivities),
      levelReached: Value(levelReached),
    );
  }

  factory MonthlyHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MonthlyHistoryData(
      id: serializer.fromJson<int>(json['id']),
      monthYear: serializer.fromJson<int>(json['monthYear']),
      totalXp: serializer.fromJson<int>(json['totalXp']),
      activitiesCount: serializer.fromJson<int>(json['activitiesCount']),
      maxStreak: serializer.fromJson<int>(json['maxStreak']),
      distinctActivities: serializer.fromJson<int>(json['distinctActivities']),
      levelReached: serializer.fromJson<int>(json['levelReached']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'monthYear': serializer.toJson<int>(monthYear),
      'totalXp': serializer.toJson<int>(totalXp),
      'activitiesCount': serializer.toJson<int>(activitiesCount),
      'maxStreak': serializer.toJson<int>(maxStreak),
      'distinctActivities': serializer.toJson<int>(distinctActivities),
      'levelReached': serializer.toJson<int>(levelReached),
    };
  }

  MonthlyHistoryData copyWith({
    int? id,
    int? monthYear,
    int? totalXp,
    int? activitiesCount,
    int? maxStreak,
    int? distinctActivities,
    int? levelReached,
  }) => MonthlyHistoryData(
    id: id ?? this.id,
    monthYear: monthYear ?? this.monthYear,
    totalXp: totalXp ?? this.totalXp,
    activitiesCount: activitiesCount ?? this.activitiesCount,
    maxStreak: maxStreak ?? this.maxStreak,
    distinctActivities: distinctActivities ?? this.distinctActivities,
    levelReached: levelReached ?? this.levelReached,
  );
  MonthlyHistoryData copyWithCompanion(MonthlyHistoryCompanion data) {
    return MonthlyHistoryData(
      id: data.id.present ? data.id.value : this.id,
      monthYear: data.monthYear.present ? data.monthYear.value : this.monthYear,
      totalXp: data.totalXp.present ? data.totalXp.value : this.totalXp,
      activitiesCount: data.activitiesCount.present
          ? data.activitiesCount.value
          : this.activitiesCount,
      maxStreak: data.maxStreak.present ? data.maxStreak.value : this.maxStreak,
      distinctActivities: data.distinctActivities.present
          ? data.distinctActivities.value
          : this.distinctActivities,
      levelReached: data.levelReached.present
          ? data.levelReached.value
          : this.levelReached,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyHistoryData(')
          ..write('id: $id, ')
          ..write('monthYear: $monthYear, ')
          ..write('totalXp: $totalXp, ')
          ..write('activitiesCount: $activitiesCount, ')
          ..write('maxStreak: $maxStreak, ')
          ..write('distinctActivities: $distinctActivities, ')
          ..write('levelReached: $levelReached')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    monthYear,
    totalXp,
    activitiesCount,
    maxStreak,
    distinctActivities,
    levelReached,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MonthlyHistoryData &&
          other.id == this.id &&
          other.monthYear == this.monthYear &&
          other.totalXp == this.totalXp &&
          other.activitiesCount == this.activitiesCount &&
          other.maxStreak == this.maxStreak &&
          other.distinctActivities == this.distinctActivities &&
          other.levelReached == this.levelReached);
}

class MonthlyHistoryCompanion extends UpdateCompanion<MonthlyHistoryData> {
  final Value<int> id;
  final Value<int> monthYear;
  final Value<int> totalXp;
  final Value<int> activitiesCount;
  final Value<int> maxStreak;
  final Value<int> distinctActivities;
  final Value<int> levelReached;
  const MonthlyHistoryCompanion({
    this.id = const Value.absent(),
    this.monthYear = const Value.absent(),
    this.totalXp = const Value.absent(),
    this.activitiesCount = const Value.absent(),
    this.maxStreak = const Value.absent(),
    this.distinctActivities = const Value.absent(),
    this.levelReached = const Value.absent(),
  });
  MonthlyHistoryCompanion.insert({
    this.id = const Value.absent(),
    required int monthYear,
    this.totalXp = const Value.absent(),
    this.activitiesCount = const Value.absent(),
    this.maxStreak = const Value.absent(),
    this.distinctActivities = const Value.absent(),
    this.levelReached = const Value.absent(),
  }) : monthYear = Value(monthYear);
  static Insertable<MonthlyHistoryData> custom({
    Expression<int>? id,
    Expression<int>? monthYear,
    Expression<int>? totalXp,
    Expression<int>? activitiesCount,
    Expression<int>? maxStreak,
    Expression<int>? distinctActivities,
    Expression<int>? levelReached,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (monthYear != null) 'month_year': monthYear,
      if (totalXp != null) 'total_xp': totalXp,
      if (activitiesCount != null) 'activities_count': activitiesCount,
      if (maxStreak != null) 'max_streak': maxStreak,
      if (distinctActivities != null) 'distinct_activities': distinctActivities,
      if (levelReached != null) 'level_reached': levelReached,
    });
  }

  MonthlyHistoryCompanion copyWith({
    Value<int>? id,
    Value<int>? monthYear,
    Value<int>? totalXp,
    Value<int>? activitiesCount,
    Value<int>? maxStreak,
    Value<int>? distinctActivities,
    Value<int>? levelReached,
  }) {
    return MonthlyHistoryCompanion(
      id: id ?? this.id,
      monthYear: monthYear ?? this.monthYear,
      totalXp: totalXp ?? this.totalXp,
      activitiesCount: activitiesCount ?? this.activitiesCount,
      maxStreak: maxStreak ?? this.maxStreak,
      distinctActivities: distinctActivities ?? this.distinctActivities,
      levelReached: levelReached ?? this.levelReached,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (monthYear.present) {
      map['month_year'] = Variable<int>(monthYear.value);
    }
    if (totalXp.present) {
      map['total_xp'] = Variable<int>(totalXp.value);
    }
    if (activitiesCount.present) {
      map['activities_count'] = Variable<int>(activitiesCount.value);
    }
    if (maxStreak.present) {
      map['max_streak'] = Variable<int>(maxStreak.value);
    }
    if (distinctActivities.present) {
      map['distinct_activities'] = Variable<int>(distinctActivities.value);
    }
    if (levelReached.present) {
      map['level_reached'] = Variable<int>(levelReached.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyHistoryCompanion(')
          ..write('id: $id, ')
          ..write('monthYear: $monthYear, ')
          ..write('totalXp: $totalXp, ')
          ..write('activitiesCount: $activitiesCount, ')
          ..write('maxStreak: $maxStreak, ')
          ..write('distinctActivities: $distinctActivities, ')
          ..write('levelReached: $levelReached')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ActivitiesTable activities = $ActivitiesTable(this);
  late final $ActivityLogsTable activityLogs = $ActivityLogsTable(this);
  late final $ProfileTable profile = $ProfileTable(this);
  late final $UserAchievementsTable userAchievements = $UserAchievementsTable(
    this,
  );
  late final $MonthlyHistoryTable monthlyHistory = $MonthlyHistoryTable(this);
  late final ActivitiesDao activitiesDao = ActivitiesDao(this as AppDatabase);
  late final ActivityLogsDao activityLogsDao = ActivityLogsDao(
    this as AppDatabase,
  );
  late final ProfileDao profileDao = ProfileDao(this as AppDatabase);
  late final AchievementsDao achievementsDao = AchievementsDao(
    this as AppDatabase,
  );
  late final MonthlyHistoryDao monthlyHistoryDao = MonthlyHistoryDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    activities,
    activityLogs,
    profile,
    userAchievements,
    monthlyHistory,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'activities',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('activity_logs', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ActivitiesTableCreateCompanionBuilder =
    ActivitiesCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> description,
      Value<String> icon,
      Value<String> colorHex,
      Value<int> difficulty,
      Value<int> xpValue,
      Value<bool> isDefault,
      Value<bool> isActive,
      Value<bool> isDeleted,
      Value<DateTime> createdAt,
    });
typedef $$ActivitiesTableUpdateCompanionBuilder =
    ActivitiesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> description,
      Value<String> icon,
      Value<String> colorHex,
      Value<int> difficulty,
      Value<int> xpValue,
      Value<bool> isDefault,
      Value<bool> isActive,
      Value<bool> isDeleted,
      Value<DateTime> createdAt,
    });

final class $$ActivitiesTableReferences
    extends BaseReferences<_$AppDatabase, $ActivitiesTable, Activity> {
  $$ActivitiesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ActivityLogsTable, List<ActivityLog>>
  _activityLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.activityLogs,
    aliasName: $_aliasNameGenerator(
      db.activities.id,
      db.activityLogs.activityId,
    ),
  );

  $$ActivityLogsTableProcessedTableManager get activityLogsRefs {
    final manager = $$ActivityLogsTableTableManager(
      $_db,
      $_db.activityLogs,
    ).filter((f) => f.activityId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_activityLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ActivitiesTableFilterComposer
    extends Composer<_$AppDatabase, $ActivitiesTable> {
  $$ActivitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get xpValue => $composableBuilder(
    column: $table.xpValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> activityLogsRefs(
    Expression<bool> Function($$ActivityLogsTableFilterComposer f) f,
  ) {
    final $$ActivityLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.activityLogs,
      getReferencedColumn: (t) => t.activityId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivityLogsTableFilterComposer(
            $db: $db,
            $table: $db.activityLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ActivitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $ActivitiesTable> {
  $$ActivitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get xpValue => $composableBuilder(
    column: $table.xpValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ActivitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActivitiesTable> {
  $$ActivitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<int> get xpValue =>
      $composableBuilder(column: $table.xpValue, builder: (column) => column);

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> activityLogsRefs<T extends Object>(
    Expression<T> Function($$ActivityLogsTableAnnotationComposer a) f,
  ) {
    final $$ActivityLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.activityLogs,
      getReferencedColumn: (t) => t.activityId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivityLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.activityLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ActivitiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActivitiesTable,
          Activity,
          $$ActivitiesTableFilterComposer,
          $$ActivitiesTableOrderingComposer,
          $$ActivitiesTableAnnotationComposer,
          $$ActivitiesTableCreateCompanionBuilder,
          $$ActivitiesTableUpdateCompanionBuilder,
          (Activity, $$ActivitiesTableReferences),
          Activity,
          PrefetchHooks Function({bool activityLogsRefs})
        > {
  $$ActivitiesTableTableManager(_$AppDatabase db, $ActivitiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActivitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActivitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActivitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<int> difficulty = const Value.absent(),
                Value<int> xpValue = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ActivitiesCompanion(
                id: id,
                name: name,
                description: description,
                icon: icon,
                colorHex: colorHex,
                difficulty: difficulty,
                xpValue: xpValue,
                isDefault: isDefault,
                isActive: isActive,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> description = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<int> difficulty = const Value.absent(),
                Value<int> xpValue = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ActivitiesCompanion.insert(
                id: id,
                name: name,
                description: description,
                icon: icon,
                colorHex: colorHex,
                difficulty: difficulty,
                xpValue: xpValue,
                isDefault: isDefault,
                isActive: isActive,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ActivitiesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({activityLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (activityLogsRefs) db.activityLogs],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (activityLogsRefs)
                    await $_getPrefetchedData<
                      Activity,
                      $ActivitiesTable,
                      ActivityLog
                    >(
                      currentTable: table,
                      referencedTable: $$ActivitiesTableReferences
                          ._activityLogsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ActivitiesTableReferences(
                            db,
                            table,
                            p0,
                          ).activityLogsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.activityId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ActivitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActivitiesTable,
      Activity,
      $$ActivitiesTableFilterComposer,
      $$ActivitiesTableOrderingComposer,
      $$ActivitiesTableAnnotationComposer,
      $$ActivitiesTableCreateCompanionBuilder,
      $$ActivitiesTableUpdateCompanionBuilder,
      (Activity, $$ActivitiesTableReferences),
      Activity,
      PrefetchHooks Function({bool activityLogsRefs})
    >;
typedef $$ActivityLogsTableCreateCompanionBuilder =
    ActivityLogsCompanion Function({
      Value<int> id,
      required int activityId,
      required DateTime loggedAt,
      required int baseXp,
      Value<double> streakMultiplier,
      required int totalXpEarned,
      Value<int> globalStreakAtLog,
      Value<int> activityStreakAtLog,
      Value<String?> notes,
    });
typedef $$ActivityLogsTableUpdateCompanionBuilder =
    ActivityLogsCompanion Function({
      Value<int> id,
      Value<int> activityId,
      Value<DateTime> loggedAt,
      Value<int> baseXp,
      Value<double> streakMultiplier,
      Value<int> totalXpEarned,
      Value<int> globalStreakAtLog,
      Value<int> activityStreakAtLog,
      Value<String?> notes,
    });

final class $$ActivityLogsTableReferences
    extends BaseReferences<_$AppDatabase, $ActivityLogsTable, ActivityLog> {
  $$ActivityLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ActivitiesTable _activityIdTable(_$AppDatabase db) =>
      db.activities.createAlias(
        $_aliasNameGenerator(db.activityLogs.activityId, db.activities.id),
      );

  $$ActivitiesTableProcessedTableManager get activityId {
    final $_column = $_itemColumn<int>('activity_id')!;

    final manager = $$ActivitiesTableTableManager(
      $_db,
      $_db.activities,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_activityIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ActivityLogsTableFilterComposer
    extends Composer<_$AppDatabase, $ActivityLogsTable> {
  $$ActivityLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseXp => $composableBuilder(
    column: $table.baseXp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get streakMultiplier => $composableBuilder(
    column: $table.streakMultiplier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalXpEarned => $composableBuilder(
    column: $table.totalXpEarned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get globalStreakAtLog => $composableBuilder(
    column: $table.globalStreakAtLog,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get activityStreakAtLog => $composableBuilder(
    column: $table.activityStreakAtLog,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$ActivitiesTableFilterComposer get activityId {
    final $$ActivitiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activityId,
      referencedTable: $db.activities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivitiesTableFilterComposer(
            $db: $db,
            $table: $db.activities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ActivityLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $ActivityLogsTable> {
  $$ActivityLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseXp => $composableBuilder(
    column: $table.baseXp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get streakMultiplier => $composableBuilder(
    column: $table.streakMultiplier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalXpEarned => $composableBuilder(
    column: $table.totalXpEarned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get globalStreakAtLog => $composableBuilder(
    column: $table.globalStreakAtLog,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get activityStreakAtLog => $composableBuilder(
    column: $table.activityStreakAtLog,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$ActivitiesTableOrderingComposer get activityId {
    final $$ActivitiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activityId,
      referencedTable: $db.activities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivitiesTableOrderingComposer(
            $db: $db,
            $table: $db.activities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ActivityLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActivityLogsTable> {
  $$ActivityLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<int> get baseXp =>
      $composableBuilder(column: $table.baseXp, builder: (column) => column);

  GeneratedColumn<double> get streakMultiplier => $composableBuilder(
    column: $table.streakMultiplier,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalXpEarned => $composableBuilder(
    column: $table.totalXpEarned,
    builder: (column) => column,
  );

  GeneratedColumn<int> get globalStreakAtLog => $composableBuilder(
    column: $table.globalStreakAtLog,
    builder: (column) => column,
  );

  GeneratedColumn<int> get activityStreakAtLog => $composableBuilder(
    column: $table.activityStreakAtLog,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$ActivitiesTableAnnotationComposer get activityId {
    final $$ActivitiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activityId,
      referencedTable: $db.activities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivitiesTableAnnotationComposer(
            $db: $db,
            $table: $db.activities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ActivityLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActivityLogsTable,
          ActivityLog,
          $$ActivityLogsTableFilterComposer,
          $$ActivityLogsTableOrderingComposer,
          $$ActivityLogsTableAnnotationComposer,
          $$ActivityLogsTableCreateCompanionBuilder,
          $$ActivityLogsTableUpdateCompanionBuilder,
          (ActivityLog, $$ActivityLogsTableReferences),
          ActivityLog,
          PrefetchHooks Function({bool activityId})
        > {
  $$ActivityLogsTableTableManager(_$AppDatabase db, $ActivityLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActivityLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActivityLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActivityLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> activityId = const Value.absent(),
                Value<DateTime> loggedAt = const Value.absent(),
                Value<int> baseXp = const Value.absent(),
                Value<double> streakMultiplier = const Value.absent(),
                Value<int> totalXpEarned = const Value.absent(),
                Value<int> globalStreakAtLog = const Value.absent(),
                Value<int> activityStreakAtLog = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => ActivityLogsCompanion(
                id: id,
                activityId: activityId,
                loggedAt: loggedAt,
                baseXp: baseXp,
                streakMultiplier: streakMultiplier,
                totalXpEarned: totalXpEarned,
                globalStreakAtLog: globalStreakAtLog,
                activityStreakAtLog: activityStreakAtLog,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int activityId,
                required DateTime loggedAt,
                required int baseXp,
                Value<double> streakMultiplier = const Value.absent(),
                required int totalXpEarned,
                Value<int> globalStreakAtLog = const Value.absent(),
                Value<int> activityStreakAtLog = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => ActivityLogsCompanion.insert(
                id: id,
                activityId: activityId,
                loggedAt: loggedAt,
                baseXp: baseXp,
                streakMultiplier: streakMultiplier,
                totalXpEarned: totalXpEarned,
                globalStreakAtLog: globalStreakAtLog,
                activityStreakAtLog: activityStreakAtLog,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ActivityLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({activityId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (activityId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.activityId,
                                referencedTable: $$ActivityLogsTableReferences
                                    ._activityIdTable(db),
                                referencedColumn: $$ActivityLogsTableReferences
                                    ._activityIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ActivityLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActivityLogsTable,
      ActivityLog,
      $$ActivityLogsTableFilterComposer,
      $$ActivityLogsTableOrderingComposer,
      $$ActivityLogsTableAnnotationComposer,
      $$ActivityLogsTableCreateCompanionBuilder,
      $$ActivityLogsTableUpdateCompanionBuilder,
      (ActivityLog, $$ActivityLogsTableReferences),
      ActivityLog,
      PrefetchHooks Function({bool activityId})
    >;
typedef $$ProfileTableCreateCompanionBuilder =
    ProfileCompanion Function({
      Value<int> id,
      required String username,
      Value<String?> displayName,
      Value<String?> avatarUrl,
      required String friendCode,
      Value<int> totalXpLifetime,
      Value<int> monthlyXp,
      required int currentMonthYear,
      Value<int> globalStreak,
      Value<DateTime?> lastActivityDate,
      Value<DateTime> createdAt,
    });
typedef $$ProfileTableUpdateCompanionBuilder =
    ProfileCompanion Function({
      Value<int> id,
      Value<String> username,
      Value<String?> displayName,
      Value<String?> avatarUrl,
      Value<String> friendCode,
      Value<int> totalXpLifetime,
      Value<int> monthlyXp,
      Value<int> currentMonthYear,
      Value<int> globalStreak,
      Value<DateTime?> lastActivityDate,
      Value<DateTime> createdAt,
    });

class $$ProfileTableFilterComposer
    extends Composer<_$AppDatabase, $ProfileTable> {
  $$ProfileTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarUrl => $composableBuilder(
    column: $table.avatarUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get friendCode => $composableBuilder(
    column: $table.friendCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalXpLifetime => $composableBuilder(
    column: $table.totalXpLifetime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monthlyXp => $composableBuilder(
    column: $table.monthlyXp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentMonthYear => $composableBuilder(
    column: $table.currentMonthYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get globalStreak => $composableBuilder(
    column: $table.globalStreak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastActivityDate => $composableBuilder(
    column: $table.lastActivityDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfileTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfileTable> {
  $$ProfileTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarUrl => $composableBuilder(
    column: $table.avatarUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get friendCode => $composableBuilder(
    column: $table.friendCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalXpLifetime => $composableBuilder(
    column: $table.totalXpLifetime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monthlyXp => $composableBuilder(
    column: $table.monthlyXp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentMonthYear => $composableBuilder(
    column: $table.currentMonthYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get globalStreak => $composableBuilder(
    column: $table.globalStreak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastActivityDate => $composableBuilder(
    column: $table.lastActivityDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfileTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfileTable> {
  $$ProfileTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get avatarUrl =>
      $composableBuilder(column: $table.avatarUrl, builder: (column) => column);

  GeneratedColumn<String> get friendCode => $composableBuilder(
    column: $table.friendCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalXpLifetime => $composableBuilder(
    column: $table.totalXpLifetime,
    builder: (column) => column,
  );

  GeneratedColumn<int> get monthlyXp =>
      $composableBuilder(column: $table.monthlyXp, builder: (column) => column);

  GeneratedColumn<int> get currentMonthYear => $composableBuilder(
    column: $table.currentMonthYear,
    builder: (column) => column,
  );

  GeneratedColumn<int> get globalStreak => $composableBuilder(
    column: $table.globalStreak,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastActivityDate => $composableBuilder(
    column: $table.lastActivityDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ProfileTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfileTable,
          ProfileData,
          $$ProfileTableFilterComposer,
          $$ProfileTableOrderingComposer,
          $$ProfileTableAnnotationComposer,
          $$ProfileTableCreateCompanionBuilder,
          $$ProfileTableUpdateCompanionBuilder,
          (
            ProfileData,
            BaseReferences<_$AppDatabase, $ProfileTable, ProfileData>,
          ),
          ProfileData,
          PrefetchHooks Function()
        > {
  $$ProfileTableTableManager(_$AppDatabase db, $ProfileTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfileTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfileTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfileTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<String?> avatarUrl = const Value.absent(),
                Value<String> friendCode = const Value.absent(),
                Value<int> totalXpLifetime = const Value.absent(),
                Value<int> monthlyXp = const Value.absent(),
                Value<int> currentMonthYear = const Value.absent(),
                Value<int> globalStreak = const Value.absent(),
                Value<DateTime?> lastActivityDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ProfileCompanion(
                id: id,
                username: username,
                displayName: displayName,
                avatarUrl: avatarUrl,
                friendCode: friendCode,
                totalXpLifetime: totalXpLifetime,
                monthlyXp: monthlyXp,
                currentMonthYear: currentMonthYear,
                globalStreak: globalStreak,
                lastActivityDate: lastActivityDate,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String username,
                Value<String?> displayName = const Value.absent(),
                Value<String?> avatarUrl = const Value.absent(),
                required String friendCode,
                Value<int> totalXpLifetime = const Value.absent(),
                Value<int> monthlyXp = const Value.absent(),
                required int currentMonthYear,
                Value<int> globalStreak = const Value.absent(),
                Value<DateTime?> lastActivityDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ProfileCompanion.insert(
                id: id,
                username: username,
                displayName: displayName,
                avatarUrl: avatarUrl,
                friendCode: friendCode,
                totalXpLifetime: totalXpLifetime,
                monthlyXp: monthlyXp,
                currentMonthYear: currentMonthYear,
                globalStreak: globalStreak,
                lastActivityDate: lastActivityDate,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfileTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfileTable,
      ProfileData,
      $$ProfileTableFilterComposer,
      $$ProfileTableOrderingComposer,
      $$ProfileTableAnnotationComposer,
      $$ProfileTableCreateCompanionBuilder,
      $$ProfileTableUpdateCompanionBuilder,
      (ProfileData, BaseReferences<_$AppDatabase, $ProfileTable, ProfileData>),
      ProfileData,
      PrefetchHooks Function()
    >;
typedef $$UserAchievementsTableCreateCompanionBuilder =
    UserAchievementsCompanion Function({
      Value<int> id,
      required String achievementId,
      Value<int> currentProgress,
      Value<bool> isUnlocked,
      Value<DateTime?> unlockedAt,
    });
typedef $$UserAchievementsTableUpdateCompanionBuilder =
    UserAchievementsCompanion Function({
      Value<int> id,
      Value<String> achievementId,
      Value<int> currentProgress,
      Value<bool> isUnlocked,
      Value<DateTime?> unlockedAt,
    });

class $$UserAchievementsTableFilterComposer
    extends Composer<_$AppDatabase, $UserAchievementsTable> {
  $$UserAchievementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get achievementId => $composableBuilder(
    column: $table.achievementId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentProgress => $composableBuilder(
    column: $table.currentProgress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUnlocked => $composableBuilder(
    column: $table.isUnlocked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserAchievementsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserAchievementsTable> {
  $$UserAchievementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get achievementId => $composableBuilder(
    column: $table.achievementId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentProgress => $composableBuilder(
    column: $table.currentProgress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUnlocked => $composableBuilder(
    column: $table.isUnlocked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserAchievementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserAchievementsTable> {
  $$UserAchievementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get achievementId => $composableBuilder(
    column: $table.achievementId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentProgress => $composableBuilder(
    column: $table.currentProgress,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isUnlocked => $composableBuilder(
    column: $table.isUnlocked,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => column,
  );
}

class $$UserAchievementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserAchievementsTable,
          UserAchievement,
          $$UserAchievementsTableFilterComposer,
          $$UserAchievementsTableOrderingComposer,
          $$UserAchievementsTableAnnotationComposer,
          $$UserAchievementsTableCreateCompanionBuilder,
          $$UserAchievementsTableUpdateCompanionBuilder,
          (
            UserAchievement,
            BaseReferences<
              _$AppDatabase,
              $UserAchievementsTable,
              UserAchievement
            >,
          ),
          UserAchievement,
          PrefetchHooks Function()
        > {
  $$UserAchievementsTableTableManager(
    _$AppDatabase db,
    $UserAchievementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserAchievementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserAchievementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserAchievementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> achievementId = const Value.absent(),
                Value<int> currentProgress = const Value.absent(),
                Value<bool> isUnlocked = const Value.absent(),
                Value<DateTime?> unlockedAt = const Value.absent(),
              }) => UserAchievementsCompanion(
                id: id,
                achievementId: achievementId,
                currentProgress: currentProgress,
                isUnlocked: isUnlocked,
                unlockedAt: unlockedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String achievementId,
                Value<int> currentProgress = const Value.absent(),
                Value<bool> isUnlocked = const Value.absent(),
                Value<DateTime?> unlockedAt = const Value.absent(),
              }) => UserAchievementsCompanion.insert(
                id: id,
                achievementId: achievementId,
                currentProgress: currentProgress,
                isUnlocked: isUnlocked,
                unlockedAt: unlockedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserAchievementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserAchievementsTable,
      UserAchievement,
      $$UserAchievementsTableFilterComposer,
      $$UserAchievementsTableOrderingComposer,
      $$UserAchievementsTableAnnotationComposer,
      $$UserAchievementsTableCreateCompanionBuilder,
      $$UserAchievementsTableUpdateCompanionBuilder,
      (
        UserAchievement,
        BaseReferences<_$AppDatabase, $UserAchievementsTable, UserAchievement>,
      ),
      UserAchievement,
      PrefetchHooks Function()
    >;
typedef $$MonthlyHistoryTableCreateCompanionBuilder =
    MonthlyHistoryCompanion Function({
      Value<int> id,
      required int monthYear,
      Value<int> totalXp,
      Value<int> activitiesCount,
      Value<int> maxStreak,
      Value<int> distinctActivities,
      Value<int> levelReached,
    });
typedef $$MonthlyHistoryTableUpdateCompanionBuilder =
    MonthlyHistoryCompanion Function({
      Value<int> id,
      Value<int> monthYear,
      Value<int> totalXp,
      Value<int> activitiesCount,
      Value<int> maxStreak,
      Value<int> distinctActivities,
      Value<int> levelReached,
    });

class $$MonthlyHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $MonthlyHistoryTable> {
  $$MonthlyHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monthYear => $composableBuilder(
    column: $table.monthYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalXp => $composableBuilder(
    column: $table.totalXp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get activitiesCount => $composableBuilder(
    column: $table.activitiesCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxStreak => $composableBuilder(
    column: $table.maxStreak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get distinctActivities => $composableBuilder(
    column: $table.distinctActivities,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get levelReached => $composableBuilder(
    column: $table.levelReached,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MonthlyHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $MonthlyHistoryTable> {
  $$MonthlyHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monthYear => $composableBuilder(
    column: $table.monthYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalXp => $composableBuilder(
    column: $table.totalXp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get activitiesCount => $composableBuilder(
    column: $table.activitiesCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxStreak => $composableBuilder(
    column: $table.maxStreak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get distinctActivities => $composableBuilder(
    column: $table.distinctActivities,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get levelReached => $composableBuilder(
    column: $table.levelReached,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MonthlyHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $MonthlyHistoryTable> {
  $$MonthlyHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get monthYear =>
      $composableBuilder(column: $table.monthYear, builder: (column) => column);

  GeneratedColumn<int> get totalXp =>
      $composableBuilder(column: $table.totalXp, builder: (column) => column);

  GeneratedColumn<int> get activitiesCount => $composableBuilder(
    column: $table.activitiesCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxStreak =>
      $composableBuilder(column: $table.maxStreak, builder: (column) => column);

  GeneratedColumn<int> get distinctActivities => $composableBuilder(
    column: $table.distinctActivities,
    builder: (column) => column,
  );

  GeneratedColumn<int> get levelReached => $composableBuilder(
    column: $table.levelReached,
    builder: (column) => column,
  );
}

class $$MonthlyHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MonthlyHistoryTable,
          MonthlyHistoryData,
          $$MonthlyHistoryTableFilterComposer,
          $$MonthlyHistoryTableOrderingComposer,
          $$MonthlyHistoryTableAnnotationComposer,
          $$MonthlyHistoryTableCreateCompanionBuilder,
          $$MonthlyHistoryTableUpdateCompanionBuilder,
          (
            MonthlyHistoryData,
            BaseReferences<
              _$AppDatabase,
              $MonthlyHistoryTable,
              MonthlyHistoryData
            >,
          ),
          MonthlyHistoryData,
          PrefetchHooks Function()
        > {
  $$MonthlyHistoryTableTableManager(
    _$AppDatabase db,
    $MonthlyHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MonthlyHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MonthlyHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MonthlyHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> monthYear = const Value.absent(),
                Value<int> totalXp = const Value.absent(),
                Value<int> activitiesCount = const Value.absent(),
                Value<int> maxStreak = const Value.absent(),
                Value<int> distinctActivities = const Value.absent(),
                Value<int> levelReached = const Value.absent(),
              }) => MonthlyHistoryCompanion(
                id: id,
                monthYear: monthYear,
                totalXp: totalXp,
                activitiesCount: activitiesCount,
                maxStreak: maxStreak,
                distinctActivities: distinctActivities,
                levelReached: levelReached,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int monthYear,
                Value<int> totalXp = const Value.absent(),
                Value<int> activitiesCount = const Value.absent(),
                Value<int> maxStreak = const Value.absent(),
                Value<int> distinctActivities = const Value.absent(),
                Value<int> levelReached = const Value.absent(),
              }) => MonthlyHistoryCompanion.insert(
                id: id,
                monthYear: monthYear,
                totalXp: totalXp,
                activitiesCount: activitiesCount,
                maxStreak: maxStreak,
                distinctActivities: distinctActivities,
                levelReached: levelReached,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MonthlyHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MonthlyHistoryTable,
      MonthlyHistoryData,
      $$MonthlyHistoryTableFilterComposer,
      $$MonthlyHistoryTableOrderingComposer,
      $$MonthlyHistoryTableAnnotationComposer,
      $$MonthlyHistoryTableCreateCompanionBuilder,
      $$MonthlyHistoryTableUpdateCompanionBuilder,
      (
        MonthlyHistoryData,
        BaseReferences<_$AppDatabase, $MonthlyHistoryTable, MonthlyHistoryData>,
      ),
      MonthlyHistoryData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ActivitiesTableTableManager get activities =>
      $$ActivitiesTableTableManager(_db, _db.activities);
  $$ActivityLogsTableTableManager get activityLogs =>
      $$ActivityLogsTableTableManager(_db, _db.activityLogs);
  $$ProfileTableTableManager get profile =>
      $$ProfileTableTableManager(_db, _db.profile);
  $$UserAchievementsTableTableManager get userAchievements =>
      $$UserAchievementsTableTableManager(_db, _db.userAchievements);
  $$MonthlyHistoryTableTableManager get monthlyHistory =>
      $$MonthlyHistoryTableTableManager(_db, _db.monthlyHistory);
}
