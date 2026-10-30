// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CampaignsTable extends Campaigns
    with TableInfo<$CampaignsTable, Campaign> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CampaignsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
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
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, description, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'campaigns';
  @override
  VerificationContext validateIntegrity(
    Insertable<Campaign> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Campaign map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Campaign(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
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
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CampaignsTable createAlias(String alias) {
    return $CampaignsTable(attachedDatabase, alias);
  }
}

class Campaign extends DataClass implements Insertable<Campaign> {
  final String id;
  final String name;
  final String? description;
  final DateTime createdAt;
  const Campaign({
    required this.id,
    required this.name,
    this.description,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CampaignsCompanion toCompanion(bool nullToAbsent) {
    return CampaignsCompanion(
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      createdAt: Value(createdAt),
    );
  }

  factory Campaign.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Campaign(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Campaign copyWith({
    String? id,
    String? name,
    Value<String?> description = const Value.absent(),
    DateTime? createdAt,
  }) => Campaign(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    createdAt: createdAt ?? this.createdAt,
  );
  Campaign copyWithCompanion(CampaignsCompanion data) {
    return Campaign(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Campaign(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, description, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Campaign &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.createdAt == this.createdAt);
}

class CampaignsCompanion extends UpdateCompanion<Campaign> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const CampaignsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CampaignsCompanion.insert({
    required String id,
    required String name,
    this.description = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<Campaign> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CampaignsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? description,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return CampaignsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CampaignsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CharactersTable extends Characters
    with TableInfo<$CharactersTable, Character> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharactersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _campaignIdMeta = const VerificationMeta(
    'campaignId',
  );
  @override
  late final GeneratedColumn<String> campaignId = GeneratedColumn<String>(
    'campaign_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _raceMeta = const VerificationMeta('race');
  @override
  late final GeneratedColumn<String> race = GeneratedColumn<String>(
    'race',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _characterClassMeta = const VerificationMeta(
    'characterClass',
  );
  @override
  late final GeneratedColumn<String> characterClass = GeneratedColumn<String>(
    'character_class',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subclassMeta = const VerificationMeta(
    'subclass',
  );
  @override
  late final GeneratedColumn<String> subclass = GeneratedColumn<String>(
    'subclass',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _backgroundMeta = const VerificationMeta(
    'background',
  );
  @override
  late final GeneratedColumn<String> background = GeneratedColumn<String>(
    'background',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _currentHpMeta = const VerificationMeta(
    'currentHp',
  );
  @override
  late final GeneratedColumn<int> currentHp = GeneratedColumn<int>(
    'current_hp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxHpMeta = const VerificationMeta('maxHp');
  @override
  late final GeneratedColumn<int> maxHp = GeneratedColumn<int>(
    'max_hp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _strengthMeta = const VerificationMeta(
    'strength',
  );
  @override
  late final GeneratedColumn<int> strength = GeneratedColumn<int>(
    'strength',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dexterityMeta = const VerificationMeta(
    'dexterity',
  );
  @override
  late final GeneratedColumn<int> dexterity = GeneratedColumn<int>(
    'dexterity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _constitutionMeta = const VerificationMeta(
    'constitution',
  );
  @override
  late final GeneratedColumn<int> constitution = GeneratedColumn<int>(
    'constitution',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intelligenceMeta = const VerificationMeta(
    'intelligence',
  );
  @override
  late final GeneratedColumn<int> intelligence = GeneratedColumn<int>(
    'intelligence',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wisdomMeta = const VerificationMeta('wisdom');
  @override
  late final GeneratedColumn<int> wisdom = GeneratedColumn<int>(
    'wisdom',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _charismaMeta = const VerificationMeta(
    'charisma',
  );
  @override
  late final GeneratedColumn<int> charisma = GeneratedColumn<int>(
    'charisma',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    campaignId,
    name,
    race,
    characterClass,
    subclass,
    background,
    level,
    currentHp,
    maxHp,
    strength,
    dexterity,
    constitution,
    intelligence,
    wisdom,
    charisma,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'characters';
  @override
  VerificationContext validateIntegrity(
    Insertable<Character> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('campaign_id')) {
      context.handle(
        _campaignIdMeta,
        campaignId.isAcceptableOrUnknown(data['campaign_id']!, _campaignIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('race')) {
      context.handle(
        _raceMeta,
        race.isAcceptableOrUnknown(data['race']!, _raceMeta),
      );
    } else if (isInserting) {
      context.missing(_raceMeta);
    }
    if (data.containsKey('character_class')) {
      context.handle(
        _characterClassMeta,
        characterClass.isAcceptableOrUnknown(
          data['character_class']!,
          _characterClassMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterClassMeta);
    }
    if (data.containsKey('subclass')) {
      context.handle(
        _subclassMeta,
        subclass.isAcceptableOrUnknown(data['subclass']!, _subclassMeta),
      );
    }
    if (data.containsKey('background')) {
      context.handle(
        _backgroundMeta,
        background.isAcceptableOrUnknown(data['background']!, _backgroundMeta),
      );
    } else if (isInserting) {
      context.missing(_backgroundMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    }
    if (data.containsKey('current_hp')) {
      context.handle(
        _currentHpMeta,
        currentHp.isAcceptableOrUnknown(data['current_hp']!, _currentHpMeta),
      );
    } else if (isInserting) {
      context.missing(_currentHpMeta);
    }
    if (data.containsKey('max_hp')) {
      context.handle(
        _maxHpMeta,
        maxHp.isAcceptableOrUnknown(data['max_hp']!, _maxHpMeta),
      );
    } else if (isInserting) {
      context.missing(_maxHpMeta);
    }
    if (data.containsKey('strength')) {
      context.handle(
        _strengthMeta,
        strength.isAcceptableOrUnknown(data['strength']!, _strengthMeta),
      );
    } else if (isInserting) {
      context.missing(_strengthMeta);
    }
    if (data.containsKey('dexterity')) {
      context.handle(
        _dexterityMeta,
        dexterity.isAcceptableOrUnknown(data['dexterity']!, _dexterityMeta),
      );
    } else if (isInserting) {
      context.missing(_dexterityMeta);
    }
    if (data.containsKey('constitution')) {
      context.handle(
        _constitutionMeta,
        constitution.isAcceptableOrUnknown(
          data['constitution']!,
          _constitutionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_constitutionMeta);
    }
    if (data.containsKey('intelligence')) {
      context.handle(
        _intelligenceMeta,
        intelligence.isAcceptableOrUnknown(
          data['intelligence']!,
          _intelligenceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_intelligenceMeta);
    }
    if (data.containsKey('wisdom')) {
      context.handle(
        _wisdomMeta,
        wisdom.isAcceptableOrUnknown(data['wisdom']!, _wisdomMeta),
      );
    } else if (isInserting) {
      context.missing(_wisdomMeta);
    }
    if (data.containsKey('charisma')) {
      context.handle(
        _charismaMeta,
        charisma.isAcceptableOrUnknown(data['charisma']!, _charismaMeta),
      );
    } else if (isInserting) {
      context.missing(_charismaMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Character map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Character(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      campaignId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}campaign_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      race: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}race'],
      )!,
      characterClass: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}character_class'],
      )!,
      subclass: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subclass'],
      ),
      background: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}background'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
      currentHp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_hp'],
      )!,
      maxHp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_hp'],
      )!,
      strength: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}strength'],
      )!,
      dexterity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dexterity'],
      )!,
      constitution: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}constitution'],
      )!,
      intelligence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intelligence'],
      )!,
      wisdom: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wisdom'],
      )!,
      charisma: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}charisma'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CharactersTable createAlias(String alias) {
    return $CharactersTable(attachedDatabase, alias);
  }
}

class Character extends DataClass implements Insertable<Character> {
  final String id;
  final String? campaignId;
  final String name;
  final String race;
  final String characterClass;
  final String? subclass;
  final String background;
  final int level;
  final int currentHp;
  final int maxHp;
  final int strength;
  final int dexterity;
  final int constitution;
  final int intelligence;
  final int wisdom;
  final int charisma;
  final DateTime createdAt;
  const Character({
    required this.id,
    this.campaignId,
    required this.name,
    required this.race,
    required this.characterClass,
    this.subclass,
    required this.background,
    required this.level,
    required this.currentHp,
    required this.maxHp,
    required this.strength,
    required this.dexterity,
    required this.constitution,
    required this.intelligence,
    required this.wisdom,
    required this.charisma,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || campaignId != null) {
      map['campaign_id'] = Variable<String>(campaignId);
    }
    map['name'] = Variable<String>(name);
    map['race'] = Variable<String>(race);
    map['character_class'] = Variable<String>(characterClass);
    if (!nullToAbsent || subclass != null) {
      map['subclass'] = Variable<String>(subclass);
    }
    map['background'] = Variable<String>(background);
    map['level'] = Variable<int>(level);
    map['current_hp'] = Variable<int>(currentHp);
    map['max_hp'] = Variable<int>(maxHp);
    map['strength'] = Variable<int>(strength);
    map['dexterity'] = Variable<int>(dexterity);
    map['constitution'] = Variable<int>(constitution);
    map['intelligence'] = Variable<int>(intelligence);
    map['wisdom'] = Variable<int>(wisdom);
    map['charisma'] = Variable<int>(charisma);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CharactersCompanion toCompanion(bool nullToAbsent) {
    return CharactersCompanion(
      id: Value(id),
      campaignId: campaignId == null && nullToAbsent
          ? const Value.absent()
          : Value(campaignId),
      name: Value(name),
      race: Value(race),
      characterClass: Value(characterClass),
      subclass: subclass == null && nullToAbsent
          ? const Value.absent()
          : Value(subclass),
      background: Value(background),
      level: Value(level),
      currentHp: Value(currentHp),
      maxHp: Value(maxHp),
      strength: Value(strength),
      dexterity: Value(dexterity),
      constitution: Value(constitution),
      intelligence: Value(intelligence),
      wisdom: Value(wisdom),
      charisma: Value(charisma),
      createdAt: Value(createdAt),
    );
  }

  factory Character.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Character(
      id: serializer.fromJson<String>(json['id']),
      campaignId: serializer.fromJson<String?>(json['campaignId']),
      name: serializer.fromJson<String>(json['name']),
      race: serializer.fromJson<String>(json['race']),
      characterClass: serializer.fromJson<String>(json['characterClass']),
      subclass: serializer.fromJson<String?>(json['subclass']),
      background: serializer.fromJson<String>(json['background']),
      level: serializer.fromJson<int>(json['level']),
      currentHp: serializer.fromJson<int>(json['currentHp']),
      maxHp: serializer.fromJson<int>(json['maxHp']),
      strength: serializer.fromJson<int>(json['strength']),
      dexterity: serializer.fromJson<int>(json['dexterity']),
      constitution: serializer.fromJson<int>(json['constitution']),
      intelligence: serializer.fromJson<int>(json['intelligence']),
      wisdom: serializer.fromJson<int>(json['wisdom']),
      charisma: serializer.fromJson<int>(json['charisma']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'campaignId': serializer.toJson<String?>(campaignId),
      'name': serializer.toJson<String>(name),
      'race': serializer.toJson<String>(race),
      'characterClass': serializer.toJson<String>(characterClass),
      'subclass': serializer.toJson<String?>(subclass),
      'background': serializer.toJson<String>(background),
      'level': serializer.toJson<int>(level),
      'currentHp': serializer.toJson<int>(currentHp),
      'maxHp': serializer.toJson<int>(maxHp),
      'strength': serializer.toJson<int>(strength),
      'dexterity': serializer.toJson<int>(dexterity),
      'constitution': serializer.toJson<int>(constitution),
      'intelligence': serializer.toJson<int>(intelligence),
      'wisdom': serializer.toJson<int>(wisdom),
      'charisma': serializer.toJson<int>(charisma),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Character copyWith({
    String? id,
    Value<String?> campaignId = const Value.absent(),
    String? name,
    String? race,
    String? characterClass,
    Value<String?> subclass = const Value.absent(),
    String? background,
    int? level,
    int? currentHp,
    int? maxHp,
    int? strength,
    int? dexterity,
    int? constitution,
    int? intelligence,
    int? wisdom,
    int? charisma,
    DateTime? createdAt,
  }) => Character(
    id: id ?? this.id,
    campaignId: campaignId.present ? campaignId.value : this.campaignId,
    name: name ?? this.name,
    race: race ?? this.race,
    characterClass: characterClass ?? this.characterClass,
    subclass: subclass.present ? subclass.value : this.subclass,
    background: background ?? this.background,
    level: level ?? this.level,
    currentHp: currentHp ?? this.currentHp,
    maxHp: maxHp ?? this.maxHp,
    strength: strength ?? this.strength,
    dexterity: dexterity ?? this.dexterity,
    constitution: constitution ?? this.constitution,
    intelligence: intelligence ?? this.intelligence,
    wisdom: wisdom ?? this.wisdom,
    charisma: charisma ?? this.charisma,
    createdAt: createdAt ?? this.createdAt,
  );
  Character copyWithCompanion(CharactersCompanion data) {
    return Character(
      id: data.id.present ? data.id.value : this.id,
      campaignId: data.campaignId.present
          ? data.campaignId.value
          : this.campaignId,
      name: data.name.present ? data.name.value : this.name,
      race: data.race.present ? data.race.value : this.race,
      characterClass: data.characterClass.present
          ? data.characterClass.value
          : this.characterClass,
      subclass: data.subclass.present ? data.subclass.value : this.subclass,
      background: data.background.present
          ? data.background.value
          : this.background,
      level: data.level.present ? data.level.value : this.level,
      currentHp: data.currentHp.present ? data.currentHp.value : this.currentHp,
      maxHp: data.maxHp.present ? data.maxHp.value : this.maxHp,
      strength: data.strength.present ? data.strength.value : this.strength,
      dexterity: data.dexterity.present ? data.dexterity.value : this.dexterity,
      constitution: data.constitution.present
          ? data.constitution.value
          : this.constitution,
      intelligence: data.intelligence.present
          ? data.intelligence.value
          : this.intelligence,
      wisdom: data.wisdom.present ? data.wisdom.value : this.wisdom,
      charisma: data.charisma.present ? data.charisma.value : this.charisma,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Character(')
          ..write('id: $id, ')
          ..write('campaignId: $campaignId, ')
          ..write('name: $name, ')
          ..write('race: $race, ')
          ..write('characterClass: $characterClass, ')
          ..write('subclass: $subclass, ')
          ..write('background: $background, ')
          ..write('level: $level, ')
          ..write('currentHp: $currentHp, ')
          ..write('maxHp: $maxHp, ')
          ..write('strength: $strength, ')
          ..write('dexterity: $dexterity, ')
          ..write('constitution: $constitution, ')
          ..write('intelligence: $intelligence, ')
          ..write('wisdom: $wisdom, ')
          ..write('charisma: $charisma, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    campaignId,
    name,
    race,
    characterClass,
    subclass,
    background,
    level,
    currentHp,
    maxHp,
    strength,
    dexterity,
    constitution,
    intelligence,
    wisdom,
    charisma,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Character &&
          other.id == this.id &&
          other.campaignId == this.campaignId &&
          other.name == this.name &&
          other.race == this.race &&
          other.characterClass == this.characterClass &&
          other.subclass == this.subclass &&
          other.background == this.background &&
          other.level == this.level &&
          other.currentHp == this.currentHp &&
          other.maxHp == this.maxHp &&
          other.strength == this.strength &&
          other.dexterity == this.dexterity &&
          other.constitution == this.constitution &&
          other.intelligence == this.intelligence &&
          other.wisdom == this.wisdom &&
          other.charisma == this.charisma &&
          other.createdAt == this.createdAt);
}

class CharactersCompanion extends UpdateCompanion<Character> {
  final Value<String> id;
  final Value<String?> campaignId;
  final Value<String> name;
  final Value<String> race;
  final Value<String> characterClass;
  final Value<String?> subclass;
  final Value<String> background;
  final Value<int> level;
  final Value<int> currentHp;
  final Value<int> maxHp;
  final Value<int> strength;
  final Value<int> dexterity;
  final Value<int> constitution;
  final Value<int> intelligence;
  final Value<int> wisdom;
  final Value<int> charisma;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const CharactersCompanion({
    this.id = const Value.absent(),
    this.campaignId = const Value.absent(),
    this.name = const Value.absent(),
    this.race = const Value.absent(),
    this.characterClass = const Value.absent(),
    this.subclass = const Value.absent(),
    this.background = const Value.absent(),
    this.level = const Value.absent(),
    this.currentHp = const Value.absent(),
    this.maxHp = const Value.absent(),
    this.strength = const Value.absent(),
    this.dexterity = const Value.absent(),
    this.constitution = const Value.absent(),
    this.intelligence = const Value.absent(),
    this.wisdom = const Value.absent(),
    this.charisma = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CharactersCompanion.insert({
    required String id,
    this.campaignId = const Value.absent(),
    required String name,
    required String race,
    required String characterClass,
    this.subclass = const Value.absent(),
    required String background,
    this.level = const Value.absent(),
    required int currentHp,
    required int maxHp,
    required int strength,
    required int dexterity,
    required int constitution,
    required int intelligence,
    required int wisdom,
    required int charisma,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       race = Value(race),
       characterClass = Value(characterClass),
       background = Value(background),
       currentHp = Value(currentHp),
       maxHp = Value(maxHp),
       strength = Value(strength),
       dexterity = Value(dexterity),
       constitution = Value(constitution),
       intelligence = Value(intelligence),
       wisdom = Value(wisdom),
       charisma = Value(charisma),
       createdAt = Value(createdAt);
  static Insertable<Character> custom({
    Expression<String>? id,
    Expression<String>? campaignId,
    Expression<String>? name,
    Expression<String>? race,
    Expression<String>? characterClass,
    Expression<String>? subclass,
    Expression<String>? background,
    Expression<int>? level,
    Expression<int>? currentHp,
    Expression<int>? maxHp,
    Expression<int>? strength,
    Expression<int>? dexterity,
    Expression<int>? constitution,
    Expression<int>? intelligence,
    Expression<int>? wisdom,
    Expression<int>? charisma,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (campaignId != null) 'campaign_id': campaignId,
      if (name != null) 'name': name,
      if (race != null) 'race': race,
      if (characterClass != null) 'character_class': characterClass,
      if (subclass != null) 'subclass': subclass,
      if (background != null) 'background': background,
      if (level != null) 'level': level,
      if (currentHp != null) 'current_hp': currentHp,
      if (maxHp != null) 'max_hp': maxHp,
      if (strength != null) 'strength': strength,
      if (dexterity != null) 'dexterity': dexterity,
      if (constitution != null) 'constitution': constitution,
      if (intelligence != null) 'intelligence': intelligence,
      if (wisdom != null) 'wisdom': wisdom,
      if (charisma != null) 'charisma': charisma,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CharactersCompanion copyWith({
    Value<String>? id,
    Value<String?>? campaignId,
    Value<String>? name,
    Value<String>? race,
    Value<String>? characterClass,
    Value<String?>? subclass,
    Value<String>? background,
    Value<int>? level,
    Value<int>? currentHp,
    Value<int>? maxHp,
    Value<int>? strength,
    Value<int>? dexterity,
    Value<int>? constitution,
    Value<int>? intelligence,
    Value<int>? wisdom,
    Value<int>? charisma,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return CharactersCompanion(
      id: id ?? this.id,
      campaignId: campaignId ?? this.campaignId,
      name: name ?? this.name,
      race: race ?? this.race,
      characterClass: characterClass ?? this.characterClass,
      subclass: subclass ?? this.subclass,
      background: background ?? this.background,
      level: level ?? this.level,
      currentHp: currentHp ?? this.currentHp,
      maxHp: maxHp ?? this.maxHp,
      strength: strength ?? this.strength,
      dexterity: dexterity ?? this.dexterity,
      constitution: constitution ?? this.constitution,
      intelligence: intelligence ?? this.intelligence,
      wisdom: wisdom ?? this.wisdom,
      charisma: charisma ?? this.charisma,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (campaignId.present) {
      map['campaign_id'] = Variable<String>(campaignId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (race.present) {
      map['race'] = Variable<String>(race.value);
    }
    if (characterClass.present) {
      map['character_class'] = Variable<String>(characterClass.value);
    }
    if (subclass.present) {
      map['subclass'] = Variable<String>(subclass.value);
    }
    if (background.present) {
      map['background'] = Variable<String>(background.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (currentHp.present) {
      map['current_hp'] = Variable<int>(currentHp.value);
    }
    if (maxHp.present) {
      map['max_hp'] = Variable<int>(maxHp.value);
    }
    if (strength.present) {
      map['strength'] = Variable<int>(strength.value);
    }
    if (dexterity.present) {
      map['dexterity'] = Variable<int>(dexterity.value);
    }
    if (constitution.present) {
      map['constitution'] = Variable<int>(constitution.value);
    }
    if (intelligence.present) {
      map['intelligence'] = Variable<int>(intelligence.value);
    }
    if (wisdom.present) {
      map['wisdom'] = Variable<int>(wisdom.value);
    }
    if (charisma.present) {
      map['charisma'] = Variable<int>(charisma.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharactersCompanion(')
          ..write('id: $id, ')
          ..write('campaignId: $campaignId, ')
          ..write('name: $name, ')
          ..write('race: $race, ')
          ..write('characterClass: $characterClass, ')
          ..write('subclass: $subclass, ')
          ..write('background: $background, ')
          ..write('level: $level, ')
          ..write('currentHp: $currentHp, ')
          ..write('maxHp: $maxHp, ')
          ..write('strength: $strength, ')
          ..write('dexterity: $dexterity, ')
          ..write('constitution: $constitution, ')
          ..write('intelligence: $intelligence, ')
          ..write('wisdom: $wisdom, ')
          ..write('charisma: $charisma, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NotesTable extends Notes with TableInfo<$NotesTable, Note> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<String> characterId = GeneratedColumn<String>(
    'character_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _campaignIdMeta = const VerificationMeta(
    'campaignId',
  );
  @override
  late final GeneratedColumn<String> campaignId = GeneratedColumn<String>(
    'campaign_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    characterId,
    campaignId,
    title,
    content,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Note> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    }
    if (data.containsKey('campaign_id')) {
      context.handle(
        _campaignIdMeta,
        campaignId.isAcceptableOrUnknown(data['campaign_id']!, _campaignIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Note map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Note(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}character_id'],
      ),
      campaignId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}campaign_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $NotesTable createAlias(String alias) {
    return $NotesTable(attachedDatabase, alias);
  }
}

class Note extends DataClass implements Insertable<Note> {
  final String id;
  final String? characterId;
  final String? campaignId;
  final String title;
  final String content;
  final DateTime createdAt;
  const Note({
    required this.id,
    this.characterId,
    this.campaignId,
    required this.title,
    required this.content,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || characterId != null) {
      map['character_id'] = Variable<String>(characterId);
    }
    if (!nullToAbsent || campaignId != null) {
      map['campaign_id'] = Variable<String>(campaignId);
    }
    map['title'] = Variable<String>(title);
    map['content'] = Variable<String>(content);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  NotesCompanion toCompanion(bool nullToAbsent) {
    return NotesCompanion(
      id: Value(id),
      characterId: characterId == null && nullToAbsent
          ? const Value.absent()
          : Value(characterId),
      campaignId: campaignId == null && nullToAbsent
          ? const Value.absent()
          : Value(campaignId),
      title: Value(title),
      content: Value(content),
      createdAt: Value(createdAt),
    );
  }

  factory Note.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Note(
      id: serializer.fromJson<String>(json['id']),
      characterId: serializer.fromJson<String?>(json['characterId']),
      campaignId: serializer.fromJson<String?>(json['campaignId']),
      title: serializer.fromJson<String>(json['title']),
      content: serializer.fromJson<String>(json['content']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'characterId': serializer.toJson<String?>(characterId),
      'campaignId': serializer.toJson<String?>(campaignId),
      'title': serializer.toJson<String>(title),
      'content': serializer.toJson<String>(content),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Note copyWith({
    String? id,
    Value<String?> characterId = const Value.absent(),
    Value<String?> campaignId = const Value.absent(),
    String? title,
    String? content,
    DateTime? createdAt,
  }) => Note(
    id: id ?? this.id,
    characterId: characterId.present ? characterId.value : this.characterId,
    campaignId: campaignId.present ? campaignId.value : this.campaignId,
    title: title ?? this.title,
    content: content ?? this.content,
    createdAt: createdAt ?? this.createdAt,
  );
  Note copyWithCompanion(NotesCompanion data) {
    return Note(
      id: data.id.present ? data.id.value : this.id,
      characterId: data.characterId.present
          ? data.characterId.value
          : this.characterId,
      campaignId: data.campaignId.present
          ? data.campaignId.value
          : this.campaignId,
      title: data.title.present ? data.title.value : this.title,
      content: data.content.present ? data.content.value : this.content,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Note(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('campaignId: $campaignId, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, characterId, campaignId, title, content, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Note &&
          other.id == this.id &&
          other.characterId == this.characterId &&
          other.campaignId == this.campaignId &&
          other.title == this.title &&
          other.content == this.content &&
          other.createdAt == this.createdAt);
}

class NotesCompanion extends UpdateCompanion<Note> {
  final Value<String> id;
  final Value<String?> characterId;
  final Value<String?> campaignId;
  final Value<String> title;
  final Value<String> content;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const NotesCompanion({
    this.id = const Value.absent(),
    this.characterId = const Value.absent(),
    this.campaignId = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NotesCompanion.insert({
    required String id,
    this.characterId = const Value.absent(),
    this.campaignId = const Value.absent(),
    required String title,
    required String content,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       content = Value(content),
       createdAt = Value(createdAt);
  static Insertable<Note> custom({
    Expression<String>? id,
    Expression<String>? characterId,
    Expression<String>? campaignId,
    Expression<String>? title,
    Expression<String>? content,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (characterId != null) 'character_id': characterId,
      if (campaignId != null) 'campaign_id': campaignId,
      if (title != null) 'title': title,
      if (content != null) 'content': content,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NotesCompanion copyWith({
    Value<String>? id,
    Value<String?>? characterId,
    Value<String?>? campaignId,
    Value<String>? title,
    Value<String>? content,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return NotesCompanion(
      id: id ?? this.id,
      characterId: characterId ?? this.characterId,
      campaignId: campaignId ?? this.campaignId,
      title: title ?? this.title,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<String>(characterId.value);
    }
    if (campaignId.present) {
      map['campaign_id'] = Variable<String>(campaignId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotesCompanion(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('campaignId: $campaignId, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InventoryTable extends Inventory
    with TableInfo<$InventoryTable, InventoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<String> characterId = GeneratedColumn<String>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemSlugMeta = const VerificationMeta(
    'itemSlug',
  );
  @override
  late final GeneratedColumn<String> itemSlug = GeneratedColumn<String>(
    'item_slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemTypeMeta = const VerificationMeta(
    'itemType',
  );
  @override
  late final GeneratedColumn<String> itemType = GeneratedColumn<String>(
    'item_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _equippedMeta = const VerificationMeta(
    'equipped',
  );
  @override
  late final GeneratedColumn<bool> equipped = GeneratedColumn<bool>(
    'equipped',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("equipped" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    characterId,
    itemSlug,
    itemName,
    itemType,
    quantity,
    equipped,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory';
  @override
  VerificationContext validateIntegrity(
    Insertable<InventoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterIdMeta);
    }
    if (data.containsKey('item_slug')) {
      context.handle(
        _itemSlugMeta,
        itemSlug.isAcceptableOrUnknown(data['item_slug']!, _itemSlugMeta),
      );
    } else if (isInserting) {
      context.missing(_itemSlugMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('item_type')) {
      context.handle(
        _itemTypeMeta,
        itemType.isAcceptableOrUnknown(data['item_type']!, _itemTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_itemTypeMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    }
    if (data.containsKey('equipped')) {
      context.handle(
        _equippedMeta,
        equipped.isAcceptableOrUnknown(data['equipped']!, _equippedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}character_id'],
      )!,
      itemSlug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_slug'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      itemType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_type'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      equipped: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}equipped'],
      )!,
    );
  }

  @override
  $InventoryTable createAlias(String alias) {
    return $InventoryTable(attachedDatabase, alias);
  }
}

class InventoryData extends DataClass implements Insertable<InventoryData> {
  final String id;
  final String characterId;
  final String itemSlug;
  final String itemName;
  final String itemType;
  final int quantity;
  final bool equipped;
  const InventoryData({
    required this.id,
    required this.characterId,
    required this.itemSlug,
    required this.itemName,
    required this.itemType,
    required this.quantity,
    required this.equipped,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['character_id'] = Variable<String>(characterId);
    map['item_slug'] = Variable<String>(itemSlug);
    map['item_name'] = Variable<String>(itemName);
    map['item_type'] = Variable<String>(itemType);
    map['quantity'] = Variable<int>(quantity);
    map['equipped'] = Variable<bool>(equipped);
    return map;
  }

  InventoryCompanion toCompanion(bool nullToAbsent) {
    return InventoryCompanion(
      id: Value(id),
      characterId: Value(characterId),
      itemSlug: Value(itemSlug),
      itemName: Value(itemName),
      itemType: Value(itemType),
      quantity: Value(quantity),
      equipped: Value(equipped),
    );
  }

  factory InventoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryData(
      id: serializer.fromJson<String>(json['id']),
      characterId: serializer.fromJson<String>(json['characterId']),
      itemSlug: serializer.fromJson<String>(json['itemSlug']),
      itemName: serializer.fromJson<String>(json['itemName']),
      itemType: serializer.fromJson<String>(json['itemType']),
      quantity: serializer.fromJson<int>(json['quantity']),
      equipped: serializer.fromJson<bool>(json['equipped']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'characterId': serializer.toJson<String>(characterId),
      'itemSlug': serializer.toJson<String>(itemSlug),
      'itemName': serializer.toJson<String>(itemName),
      'itemType': serializer.toJson<String>(itemType),
      'quantity': serializer.toJson<int>(quantity),
      'equipped': serializer.toJson<bool>(equipped),
    };
  }

  InventoryData copyWith({
    String? id,
    String? characterId,
    String? itemSlug,
    String? itemName,
    String? itemType,
    int? quantity,
    bool? equipped,
  }) => InventoryData(
    id: id ?? this.id,
    characterId: characterId ?? this.characterId,
    itemSlug: itemSlug ?? this.itemSlug,
    itemName: itemName ?? this.itemName,
    itemType: itemType ?? this.itemType,
    quantity: quantity ?? this.quantity,
    equipped: equipped ?? this.equipped,
  );
  InventoryData copyWithCompanion(InventoryCompanion data) {
    return InventoryData(
      id: data.id.present ? data.id.value : this.id,
      characterId: data.characterId.present
          ? data.characterId.value
          : this.characterId,
      itemSlug: data.itemSlug.present ? data.itemSlug.value : this.itemSlug,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      itemType: data.itemType.present ? data.itemType.value : this.itemType,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      equipped: data.equipped.present ? data.equipped.value : this.equipped,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryData(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('itemSlug: $itemSlug, ')
          ..write('itemName: $itemName, ')
          ..write('itemType: $itemType, ')
          ..write('quantity: $quantity, ')
          ..write('equipped: $equipped')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    characterId,
    itemSlug,
    itemName,
    itemType,
    quantity,
    equipped,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryData &&
          other.id == this.id &&
          other.characterId == this.characterId &&
          other.itemSlug == this.itemSlug &&
          other.itemName == this.itemName &&
          other.itemType == this.itemType &&
          other.quantity == this.quantity &&
          other.equipped == this.equipped);
}

class InventoryCompanion extends UpdateCompanion<InventoryData> {
  final Value<String> id;
  final Value<String> characterId;
  final Value<String> itemSlug;
  final Value<String> itemName;
  final Value<String> itemType;
  final Value<int> quantity;
  final Value<bool> equipped;
  final Value<int> rowid;
  const InventoryCompanion({
    this.id = const Value.absent(),
    this.characterId = const Value.absent(),
    this.itemSlug = const Value.absent(),
    this.itemName = const Value.absent(),
    this.itemType = const Value.absent(),
    this.quantity = const Value.absent(),
    this.equipped = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InventoryCompanion.insert({
    required String id,
    required String characterId,
    required String itemSlug,
    required String itemName,
    required String itemType,
    this.quantity = const Value.absent(),
    this.equipped = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       characterId = Value(characterId),
       itemSlug = Value(itemSlug),
       itemName = Value(itemName),
       itemType = Value(itemType);
  static Insertable<InventoryData> custom({
    Expression<String>? id,
    Expression<String>? characterId,
    Expression<String>? itemSlug,
    Expression<String>? itemName,
    Expression<String>? itemType,
    Expression<int>? quantity,
    Expression<bool>? equipped,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (characterId != null) 'character_id': characterId,
      if (itemSlug != null) 'item_slug': itemSlug,
      if (itemName != null) 'item_name': itemName,
      if (itemType != null) 'item_type': itemType,
      if (quantity != null) 'quantity': quantity,
      if (equipped != null) 'equipped': equipped,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InventoryCompanion copyWith({
    Value<String>? id,
    Value<String>? characterId,
    Value<String>? itemSlug,
    Value<String>? itemName,
    Value<String>? itemType,
    Value<int>? quantity,
    Value<bool>? equipped,
    Value<int>? rowid,
  }) {
    return InventoryCompanion(
      id: id ?? this.id,
      characterId: characterId ?? this.characterId,
      itemSlug: itemSlug ?? this.itemSlug,
      itemName: itemName ?? this.itemName,
      itemType: itemType ?? this.itemType,
      quantity: quantity ?? this.quantity,
      equipped: equipped ?? this.equipped,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<String>(characterId.value);
    }
    if (itemSlug.present) {
      map['item_slug'] = Variable<String>(itemSlug.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (itemType.present) {
      map['item_type'] = Variable<String>(itemType.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (equipped.present) {
      map['equipped'] = Variable<bool>(equipped.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryCompanion(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('itemSlug: $itemSlug, ')
          ..write('itemName: $itemName, ')
          ..write('itemType: $itemType, ')
          ..write('quantity: $quantity, ')
          ..write('equipped: $equipped, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RacesTable extends Races with TableInfo<$RacesTable, Race> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RacesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceSlugMeta = const VerificationMeta(
    'sourceSlug',
  );
  @override
  late final GeneratedColumn<String> sourceSlug = GeneratedColumn<String>(
    'source_slug',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [slug, name, description, sourceSlug];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'races';
  @override
  VerificationContext validateIntegrity(
    Insertable<Race> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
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
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('source_slug')) {
      context.handle(
        _sourceSlugMeta,
        sourceSlug.isAcceptableOrUnknown(data['source_slug']!, _sourceSlugMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {slug};
  @override
  Race map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Race(
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      sourceSlug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_slug'],
      ),
    );
  }

  @override
  $RacesTable createAlias(String alias) {
    return $RacesTable(attachedDatabase, alias);
  }
}

class Race extends DataClass implements Insertable<Race> {
  final String slug;
  final String name;
  final String description;
  final String? sourceSlug;
  const Race({
    required this.slug,
    required this.name,
    required this.description,
    this.sourceSlug,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || sourceSlug != null) {
      map['source_slug'] = Variable<String>(sourceSlug);
    }
    return map;
  }

  RacesCompanion toCompanion(bool nullToAbsent) {
    return RacesCompanion(
      slug: Value(slug),
      name: Value(name),
      description: Value(description),
      sourceSlug: sourceSlug == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceSlug),
    );
  }

  factory Race.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Race(
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      sourceSlug: serializer.fromJson<String?>(json['sourceSlug']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'sourceSlug': serializer.toJson<String?>(sourceSlug),
    };
  }

  Race copyWith({
    String? slug,
    String? name,
    String? description,
    Value<String?> sourceSlug = const Value.absent(),
  }) => Race(
    slug: slug ?? this.slug,
    name: name ?? this.name,
    description: description ?? this.description,
    sourceSlug: sourceSlug.present ? sourceSlug.value : this.sourceSlug,
  );
  Race copyWithCompanion(RacesCompanion data) {
    return Race(
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      sourceSlug: data.sourceSlug.present
          ? data.sourceSlug.value
          : this.sourceSlug,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Race(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('sourceSlug: $sourceSlug')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(slug, name, description, sourceSlug);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Race &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.description == this.description &&
          other.sourceSlug == this.sourceSlug);
}

class RacesCompanion extends UpdateCompanion<Race> {
  final Value<String> slug;
  final Value<String> name;
  final Value<String> description;
  final Value<String?> sourceSlug;
  final Value<int> rowid;
  const RacesCompanion({
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.sourceSlug = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RacesCompanion.insert({
    required String slug,
    required String name,
    required String description,
    this.sourceSlug = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : slug = Value(slug),
       name = Value(name),
       description = Value(description);
  static Insertable<Race> custom({
    Expression<String>? slug,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? sourceSlug,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (sourceSlug != null) 'source_slug': sourceSlug,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RacesCompanion copyWith({
    Value<String>? slug,
    Value<String>? name,
    Value<String>? description,
    Value<String?>? sourceSlug,
    Value<int>? rowid,
  }) {
    return RacesCompanion(
      slug: slug ?? this.slug,
      name: name ?? this.name,
      description: description ?? this.description,
      sourceSlug: sourceSlug ?? this.sourceSlug,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (sourceSlug.present) {
      map['source_slug'] = Variable<String>(sourceSlug.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RacesCompanion(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('sourceSlug: $sourceSlug, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClassesTable extends Classes with TableInfo<$ClassesTable, ClassesData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClassesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hitDiceMeta = const VerificationMeta(
    'hitDice',
  );
  @override
  late final GeneratedColumn<String> hitDice = GeneratedColumn<String>(
    'hit_dice',
    aliasedName,
    false,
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceSlugMeta = const VerificationMeta(
    'sourceSlug',
  );
  @override
  late final GeneratedColumn<String> sourceSlug = GeneratedColumn<String>(
    'source_slug',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    slug,
    name,
    hitDice,
    description,
    sourceSlug,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'classes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClassesData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('hit_dice')) {
      context.handle(
        _hitDiceMeta,
        hitDice.isAcceptableOrUnknown(data['hit_dice']!, _hitDiceMeta),
      );
    } else if (isInserting) {
      context.missing(_hitDiceMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('source_slug')) {
      context.handle(
        _sourceSlugMeta,
        sourceSlug.isAcceptableOrUnknown(data['source_slug']!, _sourceSlugMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {slug};
  @override
  ClassesData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClassesData(
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      hitDice: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hit_dice'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      sourceSlug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_slug'],
      ),
    );
  }

  @override
  $ClassesTable createAlias(String alias) {
    return $ClassesTable(attachedDatabase, alias);
  }
}

class ClassesData extends DataClass implements Insertable<ClassesData> {
  final String slug;
  final String name;
  final String hitDice;
  final String description;
  final String? sourceSlug;
  const ClassesData({
    required this.slug,
    required this.name,
    required this.hitDice,
    required this.description,
    this.sourceSlug,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    map['hit_dice'] = Variable<String>(hitDice);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || sourceSlug != null) {
      map['source_slug'] = Variable<String>(sourceSlug);
    }
    return map;
  }

  ClassesCompanion toCompanion(bool nullToAbsent) {
    return ClassesCompanion(
      slug: Value(slug),
      name: Value(name),
      hitDice: Value(hitDice),
      description: Value(description),
      sourceSlug: sourceSlug == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceSlug),
    );
  }

  factory ClassesData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClassesData(
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      hitDice: serializer.fromJson<String>(json['hitDice']),
      description: serializer.fromJson<String>(json['description']),
      sourceSlug: serializer.fromJson<String?>(json['sourceSlug']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'hitDice': serializer.toJson<String>(hitDice),
      'description': serializer.toJson<String>(description),
      'sourceSlug': serializer.toJson<String?>(sourceSlug),
    };
  }

  ClassesData copyWith({
    String? slug,
    String? name,
    String? hitDice,
    String? description,
    Value<String?> sourceSlug = const Value.absent(),
  }) => ClassesData(
    slug: slug ?? this.slug,
    name: name ?? this.name,
    hitDice: hitDice ?? this.hitDice,
    description: description ?? this.description,
    sourceSlug: sourceSlug.present ? sourceSlug.value : this.sourceSlug,
  );
  ClassesData copyWithCompanion(ClassesCompanion data) {
    return ClassesData(
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      hitDice: data.hitDice.present ? data.hitDice.value : this.hitDice,
      description: data.description.present
          ? data.description.value
          : this.description,
      sourceSlug: data.sourceSlug.present
          ? data.sourceSlug.value
          : this.sourceSlug,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClassesData(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('hitDice: $hitDice, ')
          ..write('description: $description, ')
          ..write('sourceSlug: $sourceSlug')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(slug, name, hitDice, description, sourceSlug);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClassesData &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.hitDice == this.hitDice &&
          other.description == this.description &&
          other.sourceSlug == this.sourceSlug);
}

class ClassesCompanion extends UpdateCompanion<ClassesData> {
  final Value<String> slug;
  final Value<String> name;
  final Value<String> hitDice;
  final Value<String> description;
  final Value<String?> sourceSlug;
  final Value<int> rowid;
  const ClassesCompanion({
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.hitDice = const Value.absent(),
    this.description = const Value.absent(),
    this.sourceSlug = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClassesCompanion.insert({
    required String slug,
    required String name,
    required String hitDice,
    required String description,
    this.sourceSlug = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : slug = Value(slug),
       name = Value(name),
       hitDice = Value(hitDice),
       description = Value(description);
  static Insertable<ClassesData> custom({
    Expression<String>? slug,
    Expression<String>? name,
    Expression<String>? hitDice,
    Expression<String>? description,
    Expression<String>? sourceSlug,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (hitDice != null) 'hit_dice': hitDice,
      if (description != null) 'description': description,
      if (sourceSlug != null) 'source_slug': sourceSlug,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClassesCompanion copyWith({
    Value<String>? slug,
    Value<String>? name,
    Value<String>? hitDice,
    Value<String>? description,
    Value<String?>? sourceSlug,
    Value<int>? rowid,
  }) {
    return ClassesCompanion(
      slug: slug ?? this.slug,
      name: name ?? this.name,
      hitDice: hitDice ?? this.hitDice,
      description: description ?? this.description,
      sourceSlug: sourceSlug ?? this.sourceSlug,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (hitDice.present) {
      map['hit_dice'] = Variable<String>(hitDice.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (sourceSlug.present) {
      map['source_slug'] = Variable<String>(sourceSlug.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClassesCompanion(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('hitDice: $hitDice, ')
          ..write('description: $description, ')
          ..write('sourceSlug: $sourceSlug, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SpellsTable extends Spells with TableInfo<$SpellsTable, Spell> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpellsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _schoolMeta = const VerificationMeta('school');
  @override
  late final GeneratedColumn<String> school = GeneratedColumn<String>(
    'school',
    aliasedName,
    false,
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    slug,
    name,
    level,
    school,
    description,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spells';
  @override
  VerificationContext validateIntegrity(
    Insertable<Spell> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('school')) {
      context.handle(
        _schoolMeta,
        school.isAcceptableOrUnknown(data['school']!, _schoolMeta),
      );
    } else if (isInserting) {
      context.missing(_schoolMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {slug};
  @override
  Spell map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Spell(
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
      school: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}school'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
    );
  }

  @override
  $SpellsTable createAlias(String alias) {
    return $SpellsTable(attachedDatabase, alias);
  }
}

class Spell extends DataClass implements Insertable<Spell> {
  final String slug;
  final String name;
  final int level;
  final String school;
  final String description;
  const Spell({
    required this.slug,
    required this.name,
    required this.level,
    required this.school,
    required this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    map['level'] = Variable<int>(level);
    map['school'] = Variable<String>(school);
    map['description'] = Variable<String>(description);
    return map;
  }

  SpellsCompanion toCompanion(bool nullToAbsent) {
    return SpellsCompanion(
      slug: Value(slug),
      name: Value(name),
      level: Value(level),
      school: Value(school),
      description: Value(description),
    );
  }

  factory Spell.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Spell(
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      level: serializer.fromJson<int>(json['level']),
      school: serializer.fromJson<String>(json['school']),
      description: serializer.fromJson<String>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'level': serializer.toJson<int>(level),
      'school': serializer.toJson<String>(school),
      'description': serializer.toJson<String>(description),
    };
  }

  Spell copyWith({
    String? slug,
    String? name,
    int? level,
    String? school,
    String? description,
  }) => Spell(
    slug: slug ?? this.slug,
    name: name ?? this.name,
    level: level ?? this.level,
    school: school ?? this.school,
    description: description ?? this.description,
  );
  Spell copyWithCompanion(SpellsCompanion data) {
    return Spell(
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      level: data.level.present ? data.level.value : this.level,
      school: data.school.present ? data.school.value : this.school,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Spell(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('level: $level, ')
          ..write('school: $school, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(slug, name, level, school, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Spell &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.level == this.level &&
          other.school == this.school &&
          other.description == this.description);
}

class SpellsCompanion extends UpdateCompanion<Spell> {
  final Value<String> slug;
  final Value<String> name;
  final Value<int> level;
  final Value<String> school;
  final Value<String> description;
  final Value<int> rowid;
  const SpellsCompanion({
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.level = const Value.absent(),
    this.school = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SpellsCompanion.insert({
    required String slug,
    required String name,
    required int level,
    required String school,
    required String description,
    this.rowid = const Value.absent(),
  }) : slug = Value(slug),
       name = Value(name),
       level = Value(level),
       school = Value(school),
       description = Value(description);
  static Insertable<Spell> custom({
    Expression<String>? slug,
    Expression<String>? name,
    Expression<int>? level,
    Expression<String>? school,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (level != null) 'level': level,
      if (school != null) 'school': school,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SpellsCompanion copyWith({
    Value<String>? slug,
    Value<String>? name,
    Value<int>? level,
    Value<String>? school,
    Value<String>? description,
    Value<int>? rowid,
  }) {
    return SpellsCompanion(
      slug: slug ?? this.slug,
      name: name ?? this.name,
      level: level ?? this.level,
      school: school ?? this.school,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (school.present) {
      map['school'] = Variable<String>(school.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpellsCompanion(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('level: $level, ')
          ..write('school: $school, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WeaponsTable extends Weapons with TableInfo<$WeaponsTable, Weapon> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeaponsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _damageDiceMeta = const VerificationMeta(
    'damageDice',
  );
  @override
  late final GeneratedColumn<String> damageDice = GeneratedColumn<String>(
    'damage_dice',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _damageTypeMeta = const VerificationMeta(
    'damageType',
  );
  @override
  late final GeneratedColumn<String> damageType = GeneratedColumn<String>(
    'damage_type',
    aliasedName,
    false,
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    slug,
    name,
    damageDice,
    damageType,
    description,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weapons';
  @override
  VerificationContext validateIntegrity(
    Insertable<Weapon> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('damage_dice')) {
      context.handle(
        _damageDiceMeta,
        damageDice.isAcceptableOrUnknown(data['damage_dice']!, _damageDiceMeta),
      );
    } else if (isInserting) {
      context.missing(_damageDiceMeta);
    }
    if (data.containsKey('damage_type')) {
      context.handle(
        _damageTypeMeta,
        damageType.isAcceptableOrUnknown(data['damage_type']!, _damageTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_damageTypeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {slug};
  @override
  Weapon map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Weapon(
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      damageDice: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}damage_dice'],
      )!,
      damageType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}damage_type'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
    );
  }

  @override
  $WeaponsTable createAlias(String alias) {
    return $WeaponsTable(attachedDatabase, alias);
  }
}

class Weapon extends DataClass implements Insertable<Weapon> {
  final String slug;
  final String name;
  final String damageDice;
  final String damageType;
  final String description;
  const Weapon({
    required this.slug,
    required this.name,
    required this.damageDice,
    required this.damageType,
    required this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    map['damage_dice'] = Variable<String>(damageDice);
    map['damage_type'] = Variable<String>(damageType);
    map['description'] = Variable<String>(description);
    return map;
  }

  WeaponsCompanion toCompanion(bool nullToAbsent) {
    return WeaponsCompanion(
      slug: Value(slug),
      name: Value(name),
      damageDice: Value(damageDice),
      damageType: Value(damageType),
      description: Value(description),
    );
  }

  factory Weapon.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Weapon(
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      damageDice: serializer.fromJson<String>(json['damageDice']),
      damageType: serializer.fromJson<String>(json['damageType']),
      description: serializer.fromJson<String>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'damageDice': serializer.toJson<String>(damageDice),
      'damageType': serializer.toJson<String>(damageType),
      'description': serializer.toJson<String>(description),
    };
  }

  Weapon copyWith({
    String? slug,
    String? name,
    String? damageDice,
    String? damageType,
    String? description,
  }) => Weapon(
    slug: slug ?? this.slug,
    name: name ?? this.name,
    damageDice: damageDice ?? this.damageDice,
    damageType: damageType ?? this.damageType,
    description: description ?? this.description,
  );
  Weapon copyWithCompanion(WeaponsCompanion data) {
    return Weapon(
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      damageDice: data.damageDice.present
          ? data.damageDice.value
          : this.damageDice,
      damageType: data.damageType.present
          ? data.damageType.value
          : this.damageType,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Weapon(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('damageDice: $damageDice, ')
          ..write('damageType: $damageType, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(slug, name, damageDice, damageType, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Weapon &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.damageDice == this.damageDice &&
          other.damageType == this.damageType &&
          other.description == this.description);
}

class WeaponsCompanion extends UpdateCompanion<Weapon> {
  final Value<String> slug;
  final Value<String> name;
  final Value<String> damageDice;
  final Value<String> damageType;
  final Value<String> description;
  final Value<int> rowid;
  const WeaponsCompanion({
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.damageDice = const Value.absent(),
    this.damageType = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WeaponsCompanion.insert({
    required String slug,
    required String name,
    required String damageDice,
    required String damageType,
    required String description,
    this.rowid = const Value.absent(),
  }) : slug = Value(slug),
       name = Value(name),
       damageDice = Value(damageDice),
       damageType = Value(damageType),
       description = Value(description);
  static Insertable<Weapon> custom({
    Expression<String>? slug,
    Expression<String>? name,
    Expression<String>? damageDice,
    Expression<String>? damageType,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (damageDice != null) 'damage_dice': damageDice,
      if (damageType != null) 'damage_type': damageType,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WeaponsCompanion copyWith({
    Value<String>? slug,
    Value<String>? name,
    Value<String>? damageDice,
    Value<String>? damageType,
    Value<String>? description,
    Value<int>? rowid,
  }) {
    return WeaponsCompanion(
      slug: slug ?? this.slug,
      name: name ?? this.name,
      damageDice: damageDice ?? this.damageDice,
      damageType: damageType ?? this.damageType,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (damageDice.present) {
      map['damage_dice'] = Variable<String>(damageDice.value);
    }
    if (damageType.present) {
      map['damage_type'] = Variable<String>(damageType.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeaponsCompanion(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('damageDice: $damageDice, ')
          ..write('damageType: $damageType, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ArmorTable extends Armor with TableInfo<$ArmorTable, ArmorData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ArmorTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _armorClassMeta = const VerificationMeta(
    'armorClass',
  );
  @override
  late final GeneratedColumn<int> armorClass = GeneratedColumn<int>(
    'armor_class',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [slug, name, armorClass, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'armor';
  @override
  VerificationContext validateIntegrity(
    Insertable<ArmorData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('armor_class')) {
      context.handle(
        _armorClassMeta,
        armorClass.isAcceptableOrUnknown(data['armor_class']!, _armorClassMeta),
      );
    } else if (isInserting) {
      context.missing(_armorClassMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {slug};
  @override
  ArmorData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ArmorData(
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      armorClass: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}armor_class'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
    );
  }

  @override
  $ArmorTable createAlias(String alias) {
    return $ArmorTable(attachedDatabase, alias);
  }
}

class ArmorData extends DataClass implements Insertable<ArmorData> {
  final String slug;
  final String name;
  final int armorClass;
  final String description;
  const ArmorData({
    required this.slug,
    required this.name,
    required this.armorClass,
    required this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    map['armor_class'] = Variable<int>(armorClass);
    map['description'] = Variable<String>(description);
    return map;
  }

  ArmorCompanion toCompanion(bool nullToAbsent) {
    return ArmorCompanion(
      slug: Value(slug),
      name: Value(name),
      armorClass: Value(armorClass),
      description: Value(description),
    );
  }

  factory ArmorData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ArmorData(
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      armorClass: serializer.fromJson<int>(json['armorClass']),
      description: serializer.fromJson<String>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'armorClass': serializer.toJson<int>(armorClass),
      'description': serializer.toJson<String>(description),
    };
  }

  ArmorData copyWith({
    String? slug,
    String? name,
    int? armorClass,
    String? description,
  }) => ArmorData(
    slug: slug ?? this.slug,
    name: name ?? this.name,
    armorClass: armorClass ?? this.armorClass,
    description: description ?? this.description,
  );
  ArmorData copyWithCompanion(ArmorCompanion data) {
    return ArmorData(
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      armorClass: data.armorClass.present
          ? data.armorClass.value
          : this.armorClass,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ArmorData(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('armorClass: $armorClass, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(slug, name, armorClass, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ArmorData &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.armorClass == this.armorClass &&
          other.description == this.description);
}

class ArmorCompanion extends UpdateCompanion<ArmorData> {
  final Value<String> slug;
  final Value<String> name;
  final Value<int> armorClass;
  final Value<String> description;
  final Value<int> rowid;
  const ArmorCompanion({
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.armorClass = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ArmorCompanion.insert({
    required String slug,
    required String name,
    required int armorClass,
    required String description,
    this.rowid = const Value.absent(),
  }) : slug = Value(slug),
       name = Value(name),
       armorClass = Value(armorClass),
       description = Value(description);
  static Insertable<ArmorData> custom({
    Expression<String>? slug,
    Expression<String>? name,
    Expression<int>? armorClass,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (armorClass != null) 'armor_class': armorClass,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ArmorCompanion copyWith({
    Value<String>? slug,
    Value<String>? name,
    Value<int>? armorClass,
    Value<String>? description,
    Value<int>? rowid,
  }) {
    return ArmorCompanion(
      slug: slug ?? this.slug,
      name: name ?? this.name,
      armorClass: armorClass ?? this.armorClass,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (armorClass.present) {
      map['armor_class'] = Variable<int>(armorClass.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ArmorCompanion(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('armorClass: $armorClass, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EquipmentTable extends Equipment
    with TableInfo<$EquipmentTable, EquipmentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EquipmentTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [slug, name, category, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'equipment';
  @override
  VerificationContext validateIntegrity(
    Insertable<EquipmentData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {slug};
  @override
  EquipmentData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EquipmentData(
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
    );
  }

  @override
  $EquipmentTable createAlias(String alias) {
    return $EquipmentTable(attachedDatabase, alias);
  }
}

class EquipmentData extends DataClass implements Insertable<EquipmentData> {
  final String slug;
  final String name;
  final String category;
  final String description;
  const EquipmentData({
    required this.slug,
    required this.name,
    required this.category,
    required this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['description'] = Variable<String>(description);
    return map;
  }

  EquipmentCompanion toCompanion(bool nullToAbsent) {
    return EquipmentCompanion(
      slug: Value(slug),
      name: Value(name),
      category: Value(category),
      description: Value(description),
    );
  }

  factory EquipmentData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EquipmentData(
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      description: serializer.fromJson<String>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'description': serializer.toJson<String>(description),
    };
  }

  EquipmentData copyWith({
    String? slug,
    String? name,
    String? category,
    String? description,
  }) => EquipmentData(
    slug: slug ?? this.slug,
    name: name ?? this.name,
    category: category ?? this.category,
    description: description ?? this.description,
  );
  EquipmentData copyWithCompanion(EquipmentCompanion data) {
    return EquipmentData(
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EquipmentData(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(slug, name, category, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EquipmentData &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.category == this.category &&
          other.description == this.description);
}

class EquipmentCompanion extends UpdateCompanion<EquipmentData> {
  final Value<String> slug;
  final Value<String> name;
  final Value<String> category;
  final Value<String> description;
  final Value<int> rowid;
  const EquipmentCompanion({
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EquipmentCompanion.insert({
    required String slug,
    required String name,
    required String category,
    required String description,
    this.rowid = const Value.absent(),
  }) : slug = Value(slug),
       name = Value(name),
       category = Value(category),
       description = Value(description);
  static Insertable<EquipmentData> custom({
    Expression<String>? slug,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EquipmentCompanion copyWith({
    Value<String>? slug,
    Value<String>? name,
    Value<String>? category,
    Value<String>? description,
    Value<int>? rowid,
  }) {
    return EquipmentCompanion(
      slug: slug ?? this.slug,
      name: name ?? this.name,
      category: category ?? this.category,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EquipmentCompanion(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MagicItemsTable extends MagicItems
    with TableInfo<$MagicItemsTable, MagicItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MagicItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rarityMeta = const VerificationMeta('rarity');
  @override
  late final GeneratedColumn<String> rarity = GeneratedColumn<String>(
    'rarity',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [slug, name, rarity, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'magic_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<MagicItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('rarity')) {
      context.handle(
        _rarityMeta,
        rarity.isAcceptableOrUnknown(data['rarity']!, _rarityMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {slug};
  @override
  MagicItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MagicItem(
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      rarity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rarity'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
    );
  }

  @override
  $MagicItemsTable createAlias(String alias) {
    return $MagicItemsTable(attachedDatabase, alias);
  }
}

class MagicItem extends DataClass implements Insertable<MagicItem> {
  final String slug;
  final String name;
  final String? rarity;
  final String description;
  const MagicItem({
    required this.slug,
    required this.name,
    this.rarity,
    required this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || rarity != null) {
      map['rarity'] = Variable<String>(rarity);
    }
    map['description'] = Variable<String>(description);
    return map;
  }

  MagicItemsCompanion toCompanion(bool nullToAbsent) {
    return MagicItemsCompanion(
      slug: Value(slug),
      name: Value(name),
      rarity: rarity == null && nullToAbsent
          ? const Value.absent()
          : Value(rarity),
      description: Value(description),
    );
  }

  factory MagicItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MagicItem(
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      rarity: serializer.fromJson<String?>(json['rarity']),
      description: serializer.fromJson<String>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'rarity': serializer.toJson<String?>(rarity),
      'description': serializer.toJson<String>(description),
    };
  }

  MagicItem copyWith({
    String? slug,
    String? name,
    Value<String?> rarity = const Value.absent(),
    String? description,
  }) => MagicItem(
    slug: slug ?? this.slug,
    name: name ?? this.name,
    rarity: rarity.present ? rarity.value : this.rarity,
    description: description ?? this.description,
  );
  MagicItem copyWithCompanion(MagicItemsCompanion data) {
    return MagicItem(
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      rarity: data.rarity.present ? data.rarity.value : this.rarity,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MagicItem(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('rarity: $rarity, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(slug, name, rarity, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MagicItem &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.rarity == this.rarity &&
          other.description == this.description);
}

class MagicItemsCompanion extends UpdateCompanion<MagicItem> {
  final Value<String> slug;
  final Value<String> name;
  final Value<String?> rarity;
  final Value<String> description;
  final Value<int> rowid;
  const MagicItemsCompanion({
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.rarity = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MagicItemsCompanion.insert({
    required String slug,
    required String name,
    this.rarity = const Value.absent(),
    required String description,
    this.rowid = const Value.absent(),
  }) : slug = Value(slug),
       name = Value(name),
       description = Value(description);
  static Insertable<MagicItem> custom({
    Expression<String>? slug,
    Expression<String>? name,
    Expression<String>? rarity,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (rarity != null) 'rarity': rarity,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MagicItemsCompanion copyWith({
    Value<String>? slug,
    Value<String>? name,
    Value<String?>? rarity,
    Value<String>? description,
    Value<int>? rowid,
  }) {
    return MagicItemsCompanion(
      slug: slug ?? this.slug,
      name: name ?? this.name,
      rarity: rarity ?? this.rarity,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rarity.present) {
      map['rarity'] = Variable<String>(rarity.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MagicItemsCompanion(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('rarity: $rarity, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BackgroundsTable extends Backgrounds
    with TableInfo<$BackgroundsTable, Background> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BackgroundsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [slug, name, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'backgrounds';
  @override
  VerificationContext validateIntegrity(
    Insertable<Background> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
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
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {slug};
  @override
  Background map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Background(
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
    );
  }

  @override
  $BackgroundsTable createAlias(String alias) {
    return $BackgroundsTable(attachedDatabase, alias);
  }
}

class Background extends DataClass implements Insertable<Background> {
  final String slug;
  final String name;
  final String description;
  const Background({
    required this.slug,
    required this.name,
    required this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    return map;
  }

  BackgroundsCompanion toCompanion(bool nullToAbsent) {
    return BackgroundsCompanion(
      slug: Value(slug),
      name: Value(name),
      description: Value(description),
    );
  }

  factory Background.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Background(
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
    };
  }

  Background copyWith({String? slug, String? name, String? description}) =>
      Background(
        slug: slug ?? this.slug,
        name: name ?? this.name,
        description: description ?? this.description,
      );
  Background copyWithCompanion(BackgroundsCompanion data) {
    return Background(
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Background(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(slug, name, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Background &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.description == this.description);
}

class BackgroundsCompanion extends UpdateCompanion<Background> {
  final Value<String> slug;
  final Value<String> name;
  final Value<String> description;
  final Value<int> rowid;
  const BackgroundsCompanion({
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BackgroundsCompanion.insert({
    required String slug,
    required String name,
    required String description,
    this.rowid = const Value.absent(),
  }) : slug = Value(slug),
       name = Value(name),
       description = Value(description);
  static Insertable<Background> custom({
    Expression<String>? slug,
    Expression<String>? name,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BackgroundsCompanion copyWith({
    Value<String>? slug,
    Value<String>? name,
    Value<String>? description,
    Value<int>? rowid,
  }) {
    return BackgroundsCompanion(
      slug: slug ?? this.slug,
      name: name ?? this.name,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BackgroundsCompanion(')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CharacterFeaturesTable extends CharacterFeatures
    with TableInfo<$CharacterFeaturesTable, CharacterFeature> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharacterFeaturesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<String> characterId = GeneratedColumn<String>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _featureNameMeta = const VerificationMeta(
    'featureName',
  );
  @override
  late final GeneratedColumn<String> featureName = GeneratedColumn<String>(
    'feature_name',
    aliasedName,
    false,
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unlockedLevelMeta = const VerificationMeta(
    'unlockedLevel',
  );
  @override
  late final GeneratedColumn<int> unlockedLevel = GeneratedColumn<int>(
    'unlocked_level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    characterId,
    featureName,
    description,
    unlockedLevel,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'character_features';
  @override
  VerificationContext validateIntegrity(
    Insertable<CharacterFeature> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterIdMeta);
    }
    if (data.containsKey('feature_name')) {
      context.handle(
        _featureNameMeta,
        featureName.isAcceptableOrUnknown(
          data['feature_name']!,
          _featureNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_featureNameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('unlocked_level')) {
      context.handle(
        _unlockedLevelMeta,
        unlockedLevel.isAcceptableOrUnknown(
          data['unlocked_level']!,
          _unlockedLevelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unlockedLevelMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CharacterFeature map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CharacterFeature(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}character_id'],
      )!,
      featureName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feature_name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      unlockedLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unlocked_level'],
      )!,
    );
  }

  @override
  $CharacterFeaturesTable createAlias(String alias) {
    return $CharacterFeaturesTable(attachedDatabase, alias);
  }
}

class CharacterFeature extends DataClass
    implements Insertable<CharacterFeature> {
  final String id;
  final String characterId;
  final String featureName;
  final String description;
  final int unlockedLevel;
  const CharacterFeature({
    required this.id,
    required this.characterId,
    required this.featureName,
    required this.description,
    required this.unlockedLevel,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['character_id'] = Variable<String>(characterId);
    map['feature_name'] = Variable<String>(featureName);
    map['description'] = Variable<String>(description);
    map['unlocked_level'] = Variable<int>(unlockedLevel);
    return map;
  }

  CharacterFeaturesCompanion toCompanion(bool nullToAbsent) {
    return CharacterFeaturesCompanion(
      id: Value(id),
      characterId: Value(characterId),
      featureName: Value(featureName),
      description: Value(description),
      unlockedLevel: Value(unlockedLevel),
    );
  }

  factory CharacterFeature.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CharacterFeature(
      id: serializer.fromJson<String>(json['id']),
      characterId: serializer.fromJson<String>(json['characterId']),
      featureName: serializer.fromJson<String>(json['featureName']),
      description: serializer.fromJson<String>(json['description']),
      unlockedLevel: serializer.fromJson<int>(json['unlockedLevel']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'characterId': serializer.toJson<String>(characterId),
      'featureName': serializer.toJson<String>(featureName),
      'description': serializer.toJson<String>(description),
      'unlockedLevel': serializer.toJson<int>(unlockedLevel),
    };
  }

  CharacterFeature copyWith({
    String? id,
    String? characterId,
    String? featureName,
    String? description,
    int? unlockedLevel,
  }) => CharacterFeature(
    id: id ?? this.id,
    characterId: characterId ?? this.characterId,
    featureName: featureName ?? this.featureName,
    description: description ?? this.description,
    unlockedLevel: unlockedLevel ?? this.unlockedLevel,
  );
  CharacterFeature copyWithCompanion(CharacterFeaturesCompanion data) {
    return CharacterFeature(
      id: data.id.present ? data.id.value : this.id,
      characterId: data.characterId.present
          ? data.characterId.value
          : this.characterId,
      featureName: data.featureName.present
          ? data.featureName.value
          : this.featureName,
      description: data.description.present
          ? data.description.value
          : this.description,
      unlockedLevel: data.unlockedLevel.present
          ? data.unlockedLevel.value
          : this.unlockedLevel,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CharacterFeature(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('featureName: $featureName, ')
          ..write('description: $description, ')
          ..write('unlockedLevel: $unlockedLevel')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, characterId, featureName, description, unlockedLevel);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CharacterFeature &&
          other.id == this.id &&
          other.characterId == this.characterId &&
          other.featureName == this.featureName &&
          other.description == this.description &&
          other.unlockedLevel == this.unlockedLevel);
}

class CharacterFeaturesCompanion extends UpdateCompanion<CharacterFeature> {
  final Value<String> id;
  final Value<String> characterId;
  final Value<String> featureName;
  final Value<String> description;
  final Value<int> unlockedLevel;
  final Value<int> rowid;
  const CharacterFeaturesCompanion({
    this.id = const Value.absent(),
    this.characterId = const Value.absent(),
    this.featureName = const Value.absent(),
    this.description = const Value.absent(),
    this.unlockedLevel = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CharacterFeaturesCompanion.insert({
    required String id,
    required String characterId,
    required String featureName,
    required String description,
    required int unlockedLevel,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       characterId = Value(characterId),
       featureName = Value(featureName),
       description = Value(description),
       unlockedLevel = Value(unlockedLevel);
  static Insertable<CharacterFeature> custom({
    Expression<String>? id,
    Expression<String>? characterId,
    Expression<String>? featureName,
    Expression<String>? description,
    Expression<int>? unlockedLevel,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (characterId != null) 'character_id': characterId,
      if (featureName != null) 'feature_name': featureName,
      if (description != null) 'description': description,
      if (unlockedLevel != null) 'unlocked_level': unlockedLevel,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CharacterFeaturesCompanion copyWith({
    Value<String>? id,
    Value<String>? characterId,
    Value<String>? featureName,
    Value<String>? description,
    Value<int>? unlockedLevel,
    Value<int>? rowid,
  }) {
    return CharacterFeaturesCompanion(
      id: id ?? this.id,
      characterId: characterId ?? this.characterId,
      featureName: featureName ?? this.featureName,
      description: description ?? this.description,
      unlockedLevel: unlockedLevel ?? this.unlockedLevel,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<String>(characterId.value);
    }
    if (featureName.present) {
      map['feature_name'] = Variable<String>(featureName.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (unlockedLevel.present) {
      map['unlocked_level'] = Variable<int>(unlockedLevel.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharacterFeaturesCompanion(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('featureName: $featureName, ')
          ..write('description: $description, ')
          ..write('unlockedLevel: $unlockedLevel, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CharacterSpellsTable extends CharacterSpells
    with TableInfo<$CharacterSpellsTable, CharacterSpell> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharacterSpellsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<String> characterId = GeneratedColumn<String>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _spellSlugMeta = const VerificationMeta(
    'spellSlug',
  );
  @override
  late final GeneratedColumn<String> spellSlug = GeneratedColumn<String>(
    'spell_slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _spellNameMeta = const VerificationMeta(
    'spellName',
  );
  @override
  late final GeneratedColumn<String> spellName = GeneratedColumn<String>(
    'spell_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _spellLevelMeta = const VerificationMeta(
    'spellLevel',
  );
  @override
  late final GeneratedColumn<int> spellLevel = GeneratedColumn<int>(
    'spell_level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _preparedMeta = const VerificationMeta(
    'prepared',
  );
  @override
  late final GeneratedColumn<bool> prepared = GeneratedColumn<bool>(
    'prepared',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("prepared" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    characterId,
    spellSlug,
    spellName,
    spellLevel,
    prepared,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'character_spells';
  @override
  VerificationContext validateIntegrity(
    Insertable<CharacterSpell> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterIdMeta);
    }
    if (data.containsKey('spell_slug')) {
      context.handle(
        _spellSlugMeta,
        spellSlug.isAcceptableOrUnknown(data['spell_slug']!, _spellSlugMeta),
      );
    } else if (isInserting) {
      context.missing(_spellSlugMeta);
    }
    if (data.containsKey('spell_name')) {
      context.handle(
        _spellNameMeta,
        spellName.isAcceptableOrUnknown(data['spell_name']!, _spellNameMeta),
      );
    } else if (isInserting) {
      context.missing(_spellNameMeta);
    }
    if (data.containsKey('spell_level')) {
      context.handle(
        _spellLevelMeta,
        spellLevel.isAcceptableOrUnknown(data['spell_level']!, _spellLevelMeta),
      );
    } else if (isInserting) {
      context.missing(_spellLevelMeta);
    }
    if (data.containsKey('prepared')) {
      context.handle(
        _preparedMeta,
        prepared.isAcceptableOrUnknown(data['prepared']!, _preparedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CharacterSpell map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CharacterSpell(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}character_id'],
      )!,
      spellSlug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}spell_slug'],
      )!,
      spellName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}spell_name'],
      )!,
      spellLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}spell_level'],
      )!,
      prepared: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}prepared'],
      )!,
    );
  }

  @override
  $CharacterSpellsTable createAlias(String alias) {
    return $CharacterSpellsTable(attachedDatabase, alias);
  }
}

class CharacterSpell extends DataClass implements Insertable<CharacterSpell> {
  final String id;
  final String characterId;
  final String spellSlug;
  final String spellName;
  final int spellLevel;
  final bool prepared;
  const CharacterSpell({
    required this.id,
    required this.characterId,
    required this.spellSlug,
    required this.spellName,
    required this.spellLevel,
    required this.prepared,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['character_id'] = Variable<String>(characterId);
    map['spell_slug'] = Variable<String>(spellSlug);
    map['spell_name'] = Variable<String>(spellName);
    map['spell_level'] = Variable<int>(spellLevel);
    map['prepared'] = Variable<bool>(prepared);
    return map;
  }

  CharacterSpellsCompanion toCompanion(bool nullToAbsent) {
    return CharacterSpellsCompanion(
      id: Value(id),
      characterId: Value(characterId),
      spellSlug: Value(spellSlug),
      spellName: Value(spellName),
      spellLevel: Value(spellLevel),
      prepared: Value(prepared),
    );
  }

  factory CharacterSpell.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CharacterSpell(
      id: serializer.fromJson<String>(json['id']),
      characterId: serializer.fromJson<String>(json['characterId']),
      spellSlug: serializer.fromJson<String>(json['spellSlug']),
      spellName: serializer.fromJson<String>(json['spellName']),
      spellLevel: serializer.fromJson<int>(json['spellLevel']),
      prepared: serializer.fromJson<bool>(json['prepared']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'characterId': serializer.toJson<String>(characterId),
      'spellSlug': serializer.toJson<String>(spellSlug),
      'spellName': serializer.toJson<String>(spellName),
      'spellLevel': serializer.toJson<int>(spellLevel),
      'prepared': serializer.toJson<bool>(prepared),
    };
  }

  CharacterSpell copyWith({
    String? id,
    String? characterId,
    String? spellSlug,
    String? spellName,
    int? spellLevel,
    bool? prepared,
  }) => CharacterSpell(
    id: id ?? this.id,
    characterId: characterId ?? this.characterId,
    spellSlug: spellSlug ?? this.spellSlug,
    spellName: spellName ?? this.spellName,
    spellLevel: spellLevel ?? this.spellLevel,
    prepared: prepared ?? this.prepared,
  );
  CharacterSpell copyWithCompanion(CharacterSpellsCompanion data) {
    return CharacterSpell(
      id: data.id.present ? data.id.value : this.id,
      characterId: data.characterId.present
          ? data.characterId.value
          : this.characterId,
      spellSlug: data.spellSlug.present ? data.spellSlug.value : this.spellSlug,
      spellName: data.spellName.present ? data.spellName.value : this.spellName,
      spellLevel: data.spellLevel.present
          ? data.spellLevel.value
          : this.spellLevel,
      prepared: data.prepared.present ? data.prepared.value : this.prepared,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CharacterSpell(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('spellSlug: $spellSlug, ')
          ..write('spellName: $spellName, ')
          ..write('spellLevel: $spellLevel, ')
          ..write('prepared: $prepared')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, characterId, spellSlug, spellName, spellLevel, prepared);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CharacterSpell &&
          other.id == this.id &&
          other.characterId == this.characterId &&
          other.spellSlug == this.spellSlug &&
          other.spellName == this.spellName &&
          other.spellLevel == this.spellLevel &&
          other.prepared == this.prepared);
}

class CharacterSpellsCompanion extends UpdateCompanion<CharacterSpell> {
  final Value<String> id;
  final Value<String> characterId;
  final Value<String> spellSlug;
  final Value<String> spellName;
  final Value<int> spellLevel;
  final Value<bool> prepared;
  final Value<int> rowid;
  const CharacterSpellsCompanion({
    this.id = const Value.absent(),
    this.characterId = const Value.absent(),
    this.spellSlug = const Value.absent(),
    this.spellName = const Value.absent(),
    this.spellLevel = const Value.absent(),
    this.prepared = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CharacterSpellsCompanion.insert({
    required String id,
    required String characterId,
    required String spellSlug,
    required String spellName,
    required int spellLevel,
    this.prepared = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       characterId = Value(characterId),
       spellSlug = Value(spellSlug),
       spellName = Value(spellName),
       spellLevel = Value(spellLevel);
  static Insertable<CharacterSpell> custom({
    Expression<String>? id,
    Expression<String>? characterId,
    Expression<String>? spellSlug,
    Expression<String>? spellName,
    Expression<int>? spellLevel,
    Expression<bool>? prepared,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (characterId != null) 'character_id': characterId,
      if (spellSlug != null) 'spell_slug': spellSlug,
      if (spellName != null) 'spell_name': spellName,
      if (spellLevel != null) 'spell_level': spellLevel,
      if (prepared != null) 'prepared': prepared,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CharacterSpellsCompanion copyWith({
    Value<String>? id,
    Value<String>? characterId,
    Value<String>? spellSlug,
    Value<String>? spellName,
    Value<int>? spellLevel,
    Value<bool>? prepared,
    Value<int>? rowid,
  }) {
    return CharacterSpellsCompanion(
      id: id ?? this.id,
      characterId: characterId ?? this.characterId,
      spellSlug: spellSlug ?? this.spellSlug,
      spellName: spellName ?? this.spellName,
      spellLevel: spellLevel ?? this.spellLevel,
      prepared: prepared ?? this.prepared,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<String>(characterId.value);
    }
    if (spellSlug.present) {
      map['spell_slug'] = Variable<String>(spellSlug.value);
    }
    if (spellName.present) {
      map['spell_name'] = Variable<String>(spellName.value);
    }
    if (spellLevel.present) {
      map['spell_level'] = Variable<int>(spellLevel.value);
    }
    if (prepared.present) {
      map['prepared'] = Variable<bool>(prepared.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharacterSpellsCompanion(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('spellSlug: $spellSlug, ')
          ..write('spellName: $spellName, ')
          ..write('spellLevel: $spellLevel, ')
          ..write('prepared: $prepared, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CharacterFeatsTable extends CharacterFeats
    with TableInfo<$CharacterFeatsTable, CharacterFeat> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharacterFeatsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<String> characterId = GeneratedColumn<String>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _featSlugMeta = const VerificationMeta(
    'featSlug',
  );
  @override
  late final GeneratedColumn<String> featSlug = GeneratedColumn<String>(
    'feat_slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _featNameMeta = const VerificationMeta(
    'featName',
  );
  @override
  late final GeneratedColumn<String> featName = GeneratedColumn<String>(
    'feat_name',
    aliasedName,
    false,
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    characterId,
    featSlug,
    featName,
    description,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'character_feats';
  @override
  VerificationContext validateIntegrity(
    Insertable<CharacterFeat> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterIdMeta);
    }
    if (data.containsKey('feat_slug')) {
      context.handle(
        _featSlugMeta,
        featSlug.isAcceptableOrUnknown(data['feat_slug']!, _featSlugMeta),
      );
    } else if (isInserting) {
      context.missing(_featSlugMeta);
    }
    if (data.containsKey('feat_name')) {
      context.handle(
        _featNameMeta,
        featName.isAcceptableOrUnknown(data['feat_name']!, _featNameMeta),
      );
    } else if (isInserting) {
      context.missing(_featNameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CharacterFeat map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CharacterFeat(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}character_id'],
      )!,
      featSlug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feat_slug'],
      )!,
      featName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feat_name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
    );
  }

  @override
  $CharacterFeatsTable createAlias(String alias) {
    return $CharacterFeatsTable(attachedDatabase, alias);
  }
}

class CharacterFeat extends DataClass implements Insertable<CharacterFeat> {
  final String id;
  final String characterId;
  final String featSlug;
  final String featName;
  final String description;
  const CharacterFeat({
    required this.id,
    required this.characterId,
    required this.featSlug,
    required this.featName,
    required this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['character_id'] = Variable<String>(characterId);
    map['feat_slug'] = Variable<String>(featSlug);
    map['feat_name'] = Variable<String>(featName);
    map['description'] = Variable<String>(description);
    return map;
  }

  CharacterFeatsCompanion toCompanion(bool nullToAbsent) {
    return CharacterFeatsCompanion(
      id: Value(id),
      characterId: Value(characterId),
      featSlug: Value(featSlug),
      featName: Value(featName),
      description: Value(description),
    );
  }

  factory CharacterFeat.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CharacterFeat(
      id: serializer.fromJson<String>(json['id']),
      characterId: serializer.fromJson<String>(json['characterId']),
      featSlug: serializer.fromJson<String>(json['featSlug']),
      featName: serializer.fromJson<String>(json['featName']),
      description: serializer.fromJson<String>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'characterId': serializer.toJson<String>(characterId),
      'featSlug': serializer.toJson<String>(featSlug),
      'featName': serializer.toJson<String>(featName),
      'description': serializer.toJson<String>(description),
    };
  }

  CharacterFeat copyWith({
    String? id,
    String? characterId,
    String? featSlug,
    String? featName,
    String? description,
  }) => CharacterFeat(
    id: id ?? this.id,
    characterId: characterId ?? this.characterId,
    featSlug: featSlug ?? this.featSlug,
    featName: featName ?? this.featName,
    description: description ?? this.description,
  );
  CharacterFeat copyWithCompanion(CharacterFeatsCompanion data) {
    return CharacterFeat(
      id: data.id.present ? data.id.value : this.id,
      characterId: data.characterId.present
          ? data.characterId.value
          : this.characterId,
      featSlug: data.featSlug.present ? data.featSlug.value : this.featSlug,
      featName: data.featName.present ? data.featName.value : this.featName,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CharacterFeat(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('featSlug: $featSlug, ')
          ..write('featName: $featName, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, characterId, featSlug, featName, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CharacterFeat &&
          other.id == this.id &&
          other.characterId == this.characterId &&
          other.featSlug == this.featSlug &&
          other.featName == this.featName &&
          other.description == this.description);
}

class CharacterFeatsCompanion extends UpdateCompanion<CharacterFeat> {
  final Value<String> id;
  final Value<String> characterId;
  final Value<String> featSlug;
  final Value<String> featName;
  final Value<String> description;
  final Value<int> rowid;
  const CharacterFeatsCompanion({
    this.id = const Value.absent(),
    this.characterId = const Value.absent(),
    this.featSlug = const Value.absent(),
    this.featName = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CharacterFeatsCompanion.insert({
    required String id,
    required String characterId,
    required String featSlug,
    required String featName,
    required String description,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       characterId = Value(characterId),
       featSlug = Value(featSlug),
       featName = Value(featName),
       description = Value(description);
  static Insertable<CharacterFeat> custom({
    Expression<String>? id,
    Expression<String>? characterId,
    Expression<String>? featSlug,
    Expression<String>? featName,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (characterId != null) 'character_id': characterId,
      if (featSlug != null) 'feat_slug': featSlug,
      if (featName != null) 'feat_name': featName,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CharacterFeatsCompanion copyWith({
    Value<String>? id,
    Value<String>? characterId,
    Value<String>? featSlug,
    Value<String>? featName,
    Value<String>? description,
    Value<int>? rowid,
  }) {
    return CharacterFeatsCompanion(
      id: id ?? this.id,
      characterId: characterId ?? this.characterId,
      featSlug: featSlug ?? this.featSlug,
      featName: featName ?? this.featName,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<String>(characterId.value);
    }
    if (featSlug.present) {
      map['feat_slug'] = Variable<String>(featSlug.value);
    }
    if (featName.present) {
      map['feat_name'] = Variable<String>(featName.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharacterFeatsCompanion(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('featSlug: $featSlug, ')
          ..write('featName: $featName, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CampaignsTable campaigns = $CampaignsTable(this);
  late final $CharactersTable characters = $CharactersTable(this);
  late final $NotesTable notes = $NotesTable(this);
  late final $InventoryTable inventory = $InventoryTable(this);
  late final $RacesTable races = $RacesTable(this);
  late final $ClassesTable classes = $ClassesTable(this);
  late final $SpellsTable spells = $SpellsTable(this);
  late final $WeaponsTable weapons = $WeaponsTable(this);
  late final $ArmorTable armor = $ArmorTable(this);
  late final $EquipmentTable equipment = $EquipmentTable(this);
  late final $MagicItemsTable magicItems = $MagicItemsTable(this);
  late final $BackgroundsTable backgrounds = $BackgroundsTable(this);
  late final $CharacterFeaturesTable characterFeatures =
      $CharacterFeaturesTable(this);
  late final $CharacterSpellsTable characterSpells = $CharacterSpellsTable(
    this,
  );
  late final $CharacterFeatsTable characterFeats = $CharacterFeatsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    campaigns,
    characters,
    notes,
    inventory,
    races,
    classes,
    spells,
    weapons,
    armor,
    equipment,
    magicItems,
    backgrounds,
    characterFeatures,
    characterSpells,
    characterFeats,
  ];
}

typedef $$CampaignsTableCreateCompanionBuilder = CampaignsCompanion Function({
  required String id,
  required String name,
  Value<String?> description,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$CampaignsTableUpdateCompanionBuilder = CampaignsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String?> description,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$CampaignsTableFilterComposer
    extends Composer<_$AppDatabase, $CampaignsTable> {
  $$CampaignsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CampaignsTableOrderingComposer
    extends Composer<_$AppDatabase, $CampaignsTable> {
  $$CampaignsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CampaignsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CampaignsTable> {
  $$CampaignsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CampaignsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CampaignsTable,
          Campaign,
          $$CampaignsTableFilterComposer,
          $$CampaignsTableOrderingComposer,
          $$CampaignsTableAnnotationComposer,
          $$CampaignsTableCreateCompanionBuilder,
          $$CampaignsTableUpdateCompanionBuilder,
          (Campaign, BaseReferences<_$AppDatabase, $CampaignsTable, Campaign>),
          Campaign,
          PrefetchHooks Function()
        > {
  $$CampaignsTableTableManager(_$AppDatabase db, $CampaignsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CampaignsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CampaignsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CampaignsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CampaignsCompanion(
                id: id,
                name: name,
                description: description,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> description = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => CampaignsCompanion.insert(
                id: id,
                name: name,
                description: description,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CampaignsTable, Campaign>(table),
                  BaseReferences<_$AppDatabase, $CampaignsTable, Campaign>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CampaignsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CampaignsTable,
      Campaign,
      $$CampaignsTableFilterComposer,
      $$CampaignsTableOrderingComposer,
      $$CampaignsTableAnnotationComposer,
      $$CampaignsTableCreateCompanionBuilder,
      $$CampaignsTableUpdateCompanionBuilder,
      (Campaign, BaseReferences<_$AppDatabase, $CampaignsTable, Campaign>),
      Campaign,
      PrefetchHooks Function()
    >;
typedef $$CharactersTableCreateCompanionBuilder = CharactersCompanion Function({
  required String id,
  Value<String?> campaignId,
  required String name,
  required String race,
  required String characterClass,
  Value<String?> subclass,
  required String background,
  Value<int> level,
  required int currentHp,
  required int maxHp,
  required int strength,
  required int dexterity,
  required int constitution,
  required int intelligence,
  required int wisdom,
  required int charisma,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$CharactersTableUpdateCompanionBuilder = CharactersCompanion Function({
  Value<String> id,
  Value<String?> campaignId,
  Value<String> name,
  Value<String> race,
  Value<String> characterClass,
  Value<String?> subclass,
  Value<String> background,
  Value<int> level,
  Value<int> currentHp,
  Value<int> maxHp,
  Value<int> strength,
  Value<int> dexterity,
  Value<int> constitution,
  Value<int> intelligence,
  Value<int> wisdom,
  Value<int> charisma,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$CharactersTableFilterComposer
    extends Composer<_$AppDatabase, $CharactersTable> {
  $$CharactersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get campaignId => $composableBuilder(
    column: $table.campaignId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get race => $composableBuilder(
    column: $table.race,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get characterClass => $composableBuilder(
    column: $table.characterClass,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subclass => $composableBuilder(
    column: $table.subclass,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentHp => $composableBuilder(
    column: $table.currentHp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxHp => $composableBuilder(
    column: $table.maxHp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get strength => $composableBuilder(
    column: $table.strength,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dexterity => $composableBuilder(
    column: $table.dexterity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get constitution => $composableBuilder(
    column: $table.constitution,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intelligence => $composableBuilder(
    column: $table.intelligence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wisdom => $composableBuilder(
    column: $table.wisdom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get charisma => $composableBuilder(
    column: $table.charisma,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CharactersTableOrderingComposer
    extends Composer<_$AppDatabase, $CharactersTable> {
  $$CharactersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get campaignId => $composableBuilder(
    column: $table.campaignId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get race => $composableBuilder(
    column: $table.race,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get characterClass => $composableBuilder(
    column: $table.characterClass,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subclass => $composableBuilder(
    column: $table.subclass,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentHp => $composableBuilder(
    column: $table.currentHp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxHp => $composableBuilder(
    column: $table.maxHp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get strength => $composableBuilder(
    column: $table.strength,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dexterity => $composableBuilder(
    column: $table.dexterity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get constitution => $composableBuilder(
    column: $table.constitution,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intelligence => $composableBuilder(
    column: $table.intelligence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wisdom => $composableBuilder(
    column: $table.wisdom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get charisma => $composableBuilder(
    column: $table.charisma,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CharactersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CharactersTable> {
  $$CharactersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get campaignId => $composableBuilder(
    column: $table.campaignId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get race =>
      $composableBuilder(column: $table.race, builder: (column) => column);

  GeneratedColumn<String> get characterClass => $composableBuilder(
    column: $table.characterClass,
    builder: (column) => column,
  );

  GeneratedColumn<String> get subclass =>
      $composableBuilder(column: $table.subclass, builder: (column) => column);

  GeneratedColumn<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => column,
  );

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<int> get currentHp =>
      $composableBuilder(column: $table.currentHp, builder: (column) => column);

  GeneratedColumn<int> get maxHp =>
      $composableBuilder(column: $table.maxHp, builder: (column) => column);

  GeneratedColumn<int> get strength =>
      $composableBuilder(column: $table.strength, builder: (column) => column);

  GeneratedColumn<int> get dexterity =>
      $composableBuilder(column: $table.dexterity, builder: (column) => column);

  GeneratedColumn<int> get constitution => $composableBuilder(
    column: $table.constitution,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intelligence => $composableBuilder(
    column: $table.intelligence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get wisdom =>
      $composableBuilder(column: $table.wisdom, builder: (column) => column);

  GeneratedColumn<int> get charisma =>
      $composableBuilder(column: $table.charisma, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CharactersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CharactersTable,
          Character,
          $$CharactersTableFilterComposer,
          $$CharactersTableOrderingComposer,
          $$CharactersTableAnnotationComposer,
          $$CharactersTableCreateCompanionBuilder,
          $$CharactersTableUpdateCompanionBuilder,
          (
            Character,
            BaseReferences<_$AppDatabase, $CharactersTable, Character>,
          ),
          Character,
          PrefetchHooks Function()
        > {
  $$CharactersTableTableManager(_$AppDatabase db, $CharactersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharactersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharactersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CharactersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> campaignId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> race = const Value.absent(),
                Value<String> characterClass = const Value.absent(),
                Value<String?> subclass = const Value.absent(),
                Value<String> background = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<int> currentHp = const Value.absent(),
                Value<int> maxHp = const Value.absent(),
                Value<int> strength = const Value.absent(),
                Value<int> dexterity = const Value.absent(),
                Value<int> constitution = const Value.absent(),
                Value<int> intelligence = const Value.absent(),
                Value<int> wisdom = const Value.absent(),
                Value<int> charisma = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CharactersCompanion(
                id: id,
                campaignId: campaignId,
                name: name,
                race: race,
                characterClass: characterClass,
                subclass: subclass,
                background: background,
                level: level,
                currentHp: currentHp,
                maxHp: maxHp,
                strength: strength,
                dexterity: dexterity,
                constitution: constitution,
                intelligence: intelligence,
                wisdom: wisdom,
                charisma: charisma,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> campaignId = const Value.absent(),
                required String name,
                required String race,
                required String characterClass,
                Value<String?> subclass = const Value.absent(),
                required String background,
                Value<int> level = const Value.absent(),
                required int currentHp,
                required int maxHp,
                required int strength,
                required int dexterity,
                required int constitution,
                required int intelligence,
                required int wisdom,
                required int charisma,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => CharactersCompanion.insert(
                id: id,
                campaignId: campaignId,
                name: name,
                race: race,
                characterClass: characterClass,
                subclass: subclass,
                background: background,
                level: level,
                currentHp: currentHp,
                maxHp: maxHp,
                strength: strength,
                dexterity: dexterity,
                constitution: constitution,
                intelligence: intelligence,
                wisdom: wisdom,
                charisma: charisma,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CharactersTable, Character>(table),
                  BaseReferences<_$AppDatabase, $CharactersTable, Character>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CharactersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CharactersTable,
      Character,
      $$CharactersTableFilterComposer,
      $$CharactersTableOrderingComposer,
      $$CharactersTableAnnotationComposer,
      $$CharactersTableCreateCompanionBuilder,
      $$CharactersTableUpdateCompanionBuilder,
      (Character, BaseReferences<_$AppDatabase, $CharactersTable, Character>),
      Character,
      PrefetchHooks Function()
    >;
typedef $$NotesTableCreateCompanionBuilder = NotesCompanion Function({
  required String id,
  Value<String?> characterId,
  Value<String?> campaignId,
  required String title,
  required String content,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$NotesTableUpdateCompanionBuilder = NotesCompanion Function({
  Value<String> id,
  Value<String?> characterId,
  Value<String?> campaignId,
  Value<String> title,
  Value<String> content,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$NotesTableFilterComposer extends Composer<_$AppDatabase, $NotesTable> {
  $$NotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get campaignId => $composableBuilder(
    column: $table.campaignId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NotesTableOrderingComposer
    extends Composer<_$AppDatabase, $NotesTable> {
  $$NotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get campaignId => $composableBuilder(
    column: $table.campaignId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotesTable> {
  $$NotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get campaignId => $composableBuilder(
    column: $table.campaignId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$NotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NotesTable,
          Note,
          $$NotesTableFilterComposer,
          $$NotesTableOrderingComposer,
          $$NotesTableAnnotationComposer,
          $$NotesTableCreateCompanionBuilder,
          $$NotesTableUpdateCompanionBuilder,
          (Note, BaseReferences<_$AppDatabase, $NotesTable, Note>),
          Note,
          PrefetchHooks Function()
        > {
  $$NotesTableTableManager(_$AppDatabase db, $NotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> characterId = const Value.absent(),
                Value<String?> campaignId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotesCompanion(
                id: id,
                characterId: characterId,
                campaignId: campaignId,
                title: title,
                content: content,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> characterId = const Value.absent(),
                Value<String?> campaignId = const Value.absent(),
                required String title,
                required String content,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => NotesCompanion.insert(
                id: id,
                characterId: characterId,
                campaignId: campaignId,
                title: title,
                content: content,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NotesTable, Note>(table),
                  BaseReferences<_$AppDatabase, $NotesTable, Note>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NotesTable,
      Note,
      $$NotesTableFilterComposer,
      $$NotesTableOrderingComposer,
      $$NotesTableAnnotationComposer,
      $$NotesTableCreateCompanionBuilder,
      $$NotesTableUpdateCompanionBuilder,
      (Note, BaseReferences<_$AppDatabase, $NotesTable, Note>),
      Note,
      PrefetchHooks Function()
    >;
typedef $$InventoryTableCreateCompanionBuilder = InventoryCompanion Function({
  required String id,
  required String characterId,
  required String itemSlug,
  required String itemName,
  required String itemType,
  Value<int> quantity,
  Value<bool> equipped,
  Value<int> rowid,
});
typedef $$InventoryTableUpdateCompanionBuilder = InventoryCompanion Function({
  Value<String> id,
  Value<String> characterId,
  Value<String> itemSlug,
  Value<String> itemName,
  Value<String> itemType,
  Value<int> quantity,
  Value<bool> equipped,
  Value<int> rowid,
});

class $$InventoryTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryTable> {
  $$InventoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemSlug => $composableBuilder(
    column: $table.itemSlug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemType => $composableBuilder(
    column: $table.itemType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get equipped => $composableBuilder(
    column: $table.equipped,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InventoryTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryTable> {
  $$InventoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemSlug => $composableBuilder(
    column: $table.itemSlug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemType => $composableBuilder(
    column: $table.itemType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get equipped => $composableBuilder(
    column: $table.equipped,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InventoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryTable> {
  $$InventoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemSlug =>
      $composableBuilder(column: $table.itemSlug, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<String> get itemType =>
      $composableBuilder(column: $table.itemType, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<bool> get equipped =>
      $composableBuilder(column: $table.equipped, builder: (column) => column);
}

class $$InventoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InventoryTable,
          InventoryData,
          $$InventoryTableFilterComposer,
          $$InventoryTableOrderingComposer,
          $$InventoryTableAnnotationComposer,
          $$InventoryTableCreateCompanionBuilder,
          $$InventoryTableUpdateCompanionBuilder,
          (
            InventoryData,
            BaseReferences<_$AppDatabase, $InventoryTable, InventoryData>,
          ),
          InventoryData,
          PrefetchHooks Function()
        > {
  $$InventoryTableTableManager(_$AppDatabase db, $InventoryTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InventoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> characterId = const Value.absent(),
                Value<String> itemSlug = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<String> itemType = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<bool> equipped = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InventoryCompanion(
                id: id,
                characterId: characterId,
                itemSlug: itemSlug,
                itemName: itemName,
                itemType: itemType,
                quantity: quantity,
                equipped: equipped,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String characterId,
                required String itemSlug,
                required String itemName,
                required String itemType,
                Value<int> quantity = const Value.absent(),
                Value<bool> equipped = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InventoryCompanion.insert(
                id: id,
                characterId: characterId,
                itemSlug: itemSlug,
                itemName: itemName,
                itemType: itemType,
                quantity: quantity,
                equipped: equipped,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InventoryTable, InventoryData>(table),
                  BaseReferences<_$AppDatabase, $InventoryTable, InventoryData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InventoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InventoryTable,
      InventoryData,
      $$InventoryTableFilterComposer,
      $$InventoryTableOrderingComposer,
      $$InventoryTableAnnotationComposer,
      $$InventoryTableCreateCompanionBuilder,
      $$InventoryTableUpdateCompanionBuilder,
      (
        InventoryData,
        BaseReferences<_$AppDatabase, $InventoryTable, InventoryData>,
      ),
      InventoryData,
      PrefetchHooks Function()
    >;
typedef $$RacesTableCreateCompanionBuilder = RacesCompanion Function({
  required String slug,
  required String name,
  required String description,
  Value<String?> sourceSlug,
  Value<int> rowid,
});
typedef $$RacesTableUpdateCompanionBuilder = RacesCompanion Function({
  Value<String> slug,
  Value<String> name,
  Value<String> description,
  Value<String?> sourceSlug,
  Value<int> rowid,
});

class $$RacesTableFilterComposer extends Composer<_$AppDatabase, $RacesTable> {
  $$RacesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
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

  ColumnFilters<String> get sourceSlug => $composableBuilder(
    column: $table.sourceSlug,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RacesTableOrderingComposer
    extends Composer<_$AppDatabase, $RacesTable> {
  $$RacesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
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

  ColumnOrderings<String> get sourceSlug => $composableBuilder(
    column: $table.sourceSlug,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RacesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RacesTable> {
  $$RacesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceSlug => $composableBuilder(
    column: $table.sourceSlug,
    builder: (column) => column,
  );
}

class $$RacesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RacesTable,
          Race,
          $$RacesTableFilterComposer,
          $$RacesTableOrderingComposer,
          $$RacesTableAnnotationComposer,
          $$RacesTableCreateCompanionBuilder,
          $$RacesTableUpdateCompanionBuilder,
          (Race, BaseReferences<_$AppDatabase, $RacesTable, Race>),
          Race,
          PrefetchHooks Function()
        > {
  $$RacesTableTableManager(_$AppDatabase db, $RacesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RacesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RacesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RacesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> slug = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> sourceSlug = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RacesCompanion(
                slug: slug,
                name: name,
                description: description,
                sourceSlug: sourceSlug,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String slug,
                required String name,
                required String description,
                Value<String?> sourceSlug = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RacesCompanion.insert(
                slug: slug,
                name: name,
                description: description,
                sourceSlug: sourceSlug,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RacesTable, Race>(table),
                  BaseReferences<_$AppDatabase, $RacesTable, Race>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RacesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RacesTable,
      Race,
      $$RacesTableFilterComposer,
      $$RacesTableOrderingComposer,
      $$RacesTableAnnotationComposer,
      $$RacesTableCreateCompanionBuilder,
      $$RacesTableUpdateCompanionBuilder,
      (Race, BaseReferences<_$AppDatabase, $RacesTable, Race>),
      Race,
      PrefetchHooks Function()
    >;
typedef $$ClassesTableCreateCompanionBuilder = ClassesCompanion Function({
  required String slug,
  required String name,
  required String hitDice,
  required String description,
  Value<String?> sourceSlug,
  Value<int> rowid,
});
typedef $$ClassesTableUpdateCompanionBuilder = ClassesCompanion Function({
  Value<String> slug,
  Value<String> name,
  Value<String> hitDice,
  Value<String> description,
  Value<String?> sourceSlug,
  Value<int> rowid,
});

class $$ClassesTableFilterComposer
    extends Composer<_$AppDatabase, $ClassesTable> {
  $$ClassesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hitDice => $composableBuilder(
    column: $table.hitDice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceSlug => $composableBuilder(
    column: $table.sourceSlug,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ClassesTableOrderingComposer
    extends Composer<_$AppDatabase, $ClassesTable> {
  $$ClassesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hitDice => $composableBuilder(
    column: $table.hitDice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceSlug => $composableBuilder(
    column: $table.sourceSlug,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClassesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClassesTable> {
  $$ClassesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get hitDice =>
      $composableBuilder(column: $table.hitDice, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceSlug => $composableBuilder(
    column: $table.sourceSlug,
    builder: (column) => column,
  );
}

class $$ClassesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClassesTable,
          ClassesData,
          $$ClassesTableFilterComposer,
          $$ClassesTableOrderingComposer,
          $$ClassesTableAnnotationComposer,
          $$ClassesTableCreateCompanionBuilder,
          $$ClassesTableUpdateCompanionBuilder,
          (
            ClassesData,
            BaseReferences<_$AppDatabase, $ClassesTable, ClassesData>,
          ),
          ClassesData,
          PrefetchHooks Function()
        > {
  $$ClassesTableTableManager(_$AppDatabase db, $ClassesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClassesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClassesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClassesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> slug = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> hitDice = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> sourceSlug = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClassesCompanion(
                slug: slug,
                name: name,
                hitDice: hitDice,
                description: description,
                sourceSlug: sourceSlug,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String slug,
                required String name,
                required String hitDice,
                required String description,
                Value<String?> sourceSlug = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClassesCompanion.insert(
                slug: slug,
                name: name,
                hitDice: hitDice,
                description: description,
                sourceSlug: sourceSlug,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ClassesTable, ClassesData>(table),
                  BaseReferences<_$AppDatabase, $ClassesTable, ClassesData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ClassesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClassesTable,
      ClassesData,
      $$ClassesTableFilterComposer,
      $$ClassesTableOrderingComposer,
      $$ClassesTableAnnotationComposer,
      $$ClassesTableCreateCompanionBuilder,
      $$ClassesTableUpdateCompanionBuilder,
      (ClassesData, BaseReferences<_$AppDatabase, $ClassesTable, ClassesData>),
      ClassesData,
      PrefetchHooks Function()
    >;
typedef $$SpellsTableCreateCompanionBuilder = SpellsCompanion Function({
  required String slug,
  required String name,
  required int level,
  required String school,
  required String description,
  Value<int> rowid,
});
typedef $$SpellsTableUpdateCompanionBuilder = SpellsCompanion Function({
  Value<String> slug,
  Value<String> name,
  Value<int> level,
  Value<String> school,
  Value<String> description,
  Value<int> rowid,
});

class $$SpellsTableFilterComposer
    extends Composer<_$AppDatabase, $SpellsTable> {
  $$SpellsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get school => $composableBuilder(
    column: $table.school,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SpellsTableOrderingComposer
    extends Composer<_$AppDatabase, $SpellsTable> {
  $$SpellsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get school => $composableBuilder(
    column: $table.school,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SpellsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpellsTable> {
  $$SpellsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get school =>
      $composableBuilder(column: $table.school, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$SpellsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SpellsTable,
          Spell,
          $$SpellsTableFilterComposer,
          $$SpellsTableOrderingComposer,
          $$SpellsTableAnnotationComposer,
          $$SpellsTableCreateCompanionBuilder,
          $$SpellsTableUpdateCompanionBuilder,
          (Spell, BaseReferences<_$AppDatabase, $SpellsTable, Spell>),
          Spell,
          PrefetchHooks Function()
        > {
  $$SpellsTableTableManager(_$AppDatabase db, $SpellsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpellsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SpellsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SpellsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> slug = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<String> school = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SpellsCompanion(
                slug: slug,
                name: name,
                level: level,
                school: school,
                description: description,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String slug,
                required String name,
                required int level,
                required String school,
                required String description,
                Value<int> rowid = const Value.absent(),
              }) => SpellsCompanion.insert(
                slug: slug,
                name: name,
                level: level,
                school: school,
                description: description,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SpellsTable, Spell>(table),
                  BaseReferences<_$AppDatabase, $SpellsTable, Spell>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SpellsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SpellsTable,
      Spell,
      $$SpellsTableFilterComposer,
      $$SpellsTableOrderingComposer,
      $$SpellsTableAnnotationComposer,
      $$SpellsTableCreateCompanionBuilder,
      $$SpellsTableUpdateCompanionBuilder,
      (Spell, BaseReferences<_$AppDatabase, $SpellsTable, Spell>),
      Spell,
      PrefetchHooks Function()
    >;
typedef $$WeaponsTableCreateCompanionBuilder = WeaponsCompanion Function({
  required String slug,
  required String name,
  required String damageDice,
  required String damageType,
  required String description,
  Value<int> rowid,
});
typedef $$WeaponsTableUpdateCompanionBuilder = WeaponsCompanion Function({
  Value<String> slug,
  Value<String> name,
  Value<String> damageDice,
  Value<String> damageType,
  Value<String> description,
  Value<int> rowid,
});

class $$WeaponsTableFilterComposer
    extends Composer<_$AppDatabase, $WeaponsTable> {
  $$WeaponsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get damageDice => $composableBuilder(
    column: $table.damageDice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get damageType => $composableBuilder(
    column: $table.damageType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WeaponsTableOrderingComposer
    extends Composer<_$AppDatabase, $WeaponsTable> {
  $$WeaponsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get damageDice => $composableBuilder(
    column: $table.damageDice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get damageType => $composableBuilder(
    column: $table.damageType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WeaponsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeaponsTable> {
  $$WeaponsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get damageDice => $composableBuilder(
    column: $table.damageDice,
    builder: (column) => column,
  );

  GeneratedColumn<String> get damageType => $composableBuilder(
    column: $table.damageType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$WeaponsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WeaponsTable,
          Weapon,
          $$WeaponsTableFilterComposer,
          $$WeaponsTableOrderingComposer,
          $$WeaponsTableAnnotationComposer,
          $$WeaponsTableCreateCompanionBuilder,
          $$WeaponsTableUpdateCompanionBuilder,
          (Weapon, BaseReferences<_$AppDatabase, $WeaponsTable, Weapon>),
          Weapon,
          PrefetchHooks Function()
        > {
  $$WeaponsTableTableManager(_$AppDatabase db, $WeaponsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeaponsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeaponsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeaponsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> slug = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> damageDice = const Value.absent(),
                Value<String> damageType = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WeaponsCompanion(
                slug: slug,
                name: name,
                damageDice: damageDice,
                damageType: damageType,
                description: description,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String slug,
                required String name,
                required String damageDice,
                required String damageType,
                required String description,
                Value<int> rowid = const Value.absent(),
              }) => WeaponsCompanion.insert(
                slug: slug,
                name: name,
                damageDice: damageDice,
                damageType: damageType,
                description: description,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WeaponsTable, Weapon>(table),
                  BaseReferences<_$AppDatabase, $WeaponsTable, Weapon>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WeaponsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WeaponsTable,
      Weapon,
      $$WeaponsTableFilterComposer,
      $$WeaponsTableOrderingComposer,
      $$WeaponsTableAnnotationComposer,
      $$WeaponsTableCreateCompanionBuilder,
      $$WeaponsTableUpdateCompanionBuilder,
      (Weapon, BaseReferences<_$AppDatabase, $WeaponsTable, Weapon>),
      Weapon,
      PrefetchHooks Function()
    >;
typedef $$ArmorTableCreateCompanionBuilder = ArmorCompanion Function({
  required String slug,
  required String name,
  required int armorClass,
  required String description,
  Value<int> rowid,
});
typedef $$ArmorTableUpdateCompanionBuilder = ArmorCompanion Function({
  Value<String> slug,
  Value<String> name,
  Value<int> armorClass,
  Value<String> description,
  Value<int> rowid,
});

class $$ArmorTableFilterComposer extends Composer<_$AppDatabase, $ArmorTable> {
  $$ArmorTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get armorClass => $composableBuilder(
    column: $table.armorClass,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ArmorTableOrderingComposer
    extends Composer<_$AppDatabase, $ArmorTable> {
  $$ArmorTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get armorClass => $composableBuilder(
    column: $table.armorClass,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ArmorTableAnnotationComposer
    extends Composer<_$AppDatabase, $ArmorTable> {
  $$ArmorTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get armorClass => $composableBuilder(
    column: $table.armorClass,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$ArmorTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ArmorTable,
          ArmorData,
          $$ArmorTableFilterComposer,
          $$ArmorTableOrderingComposer,
          $$ArmorTableAnnotationComposer,
          $$ArmorTableCreateCompanionBuilder,
          $$ArmorTableUpdateCompanionBuilder,
          (ArmorData, BaseReferences<_$AppDatabase, $ArmorTable, ArmorData>),
          ArmorData,
          PrefetchHooks Function()
        > {
  $$ArmorTableTableManager(_$AppDatabase db, $ArmorTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ArmorTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ArmorTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ArmorTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> slug = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> armorClass = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ArmorCompanion(
                slug: slug,
                name: name,
                armorClass: armorClass,
                description: description,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String slug,
                required String name,
                required int armorClass,
                required String description,
                Value<int> rowid = const Value.absent(),
              }) => ArmorCompanion.insert(
                slug: slug,
                name: name,
                armorClass: armorClass,
                description: description,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ArmorTable, ArmorData>(table),
                  BaseReferences<_$AppDatabase, $ArmorTable, ArmorData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ArmorTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ArmorTable,
      ArmorData,
      $$ArmorTableFilterComposer,
      $$ArmorTableOrderingComposer,
      $$ArmorTableAnnotationComposer,
      $$ArmorTableCreateCompanionBuilder,
      $$ArmorTableUpdateCompanionBuilder,
      (ArmorData, BaseReferences<_$AppDatabase, $ArmorTable, ArmorData>),
      ArmorData,
      PrefetchHooks Function()
    >;
typedef $$EquipmentTableCreateCompanionBuilder = EquipmentCompanion Function({
  required String slug,
  required String name,
  required String category,
  required String description,
  Value<int> rowid,
});
typedef $$EquipmentTableUpdateCompanionBuilder = EquipmentCompanion Function({
  Value<String> slug,
  Value<String> name,
  Value<String> category,
  Value<String> description,
  Value<int> rowid,
});

class $$EquipmentTableFilterComposer
    extends Composer<_$AppDatabase, $EquipmentTable> {
  $$EquipmentTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EquipmentTableOrderingComposer
    extends Composer<_$AppDatabase, $EquipmentTable> {
  $$EquipmentTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EquipmentTableAnnotationComposer
    extends Composer<_$AppDatabase, $EquipmentTable> {
  $$EquipmentTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$EquipmentTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EquipmentTable,
          EquipmentData,
          $$EquipmentTableFilterComposer,
          $$EquipmentTableOrderingComposer,
          $$EquipmentTableAnnotationComposer,
          $$EquipmentTableCreateCompanionBuilder,
          $$EquipmentTableUpdateCompanionBuilder,
          (
            EquipmentData,
            BaseReferences<_$AppDatabase, $EquipmentTable, EquipmentData>,
          ),
          EquipmentData,
          PrefetchHooks Function()
        > {
  $$EquipmentTableTableManager(_$AppDatabase db, $EquipmentTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EquipmentTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EquipmentTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EquipmentTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> slug = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EquipmentCompanion(
                slug: slug,
                name: name,
                category: category,
                description: description,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String slug,
                required String name,
                required String category,
                required String description,
                Value<int> rowid = const Value.absent(),
              }) => EquipmentCompanion.insert(
                slug: slug,
                name: name,
                category: category,
                description: description,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EquipmentTable, EquipmentData>(table),
                  BaseReferences<_$AppDatabase, $EquipmentTable, EquipmentData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EquipmentTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EquipmentTable,
      EquipmentData,
      $$EquipmentTableFilterComposer,
      $$EquipmentTableOrderingComposer,
      $$EquipmentTableAnnotationComposer,
      $$EquipmentTableCreateCompanionBuilder,
      $$EquipmentTableUpdateCompanionBuilder,
      (
        EquipmentData,
        BaseReferences<_$AppDatabase, $EquipmentTable, EquipmentData>,
      ),
      EquipmentData,
      PrefetchHooks Function()
    >;
typedef $$MagicItemsTableCreateCompanionBuilder = MagicItemsCompanion Function({
  required String slug,
  required String name,
  Value<String?> rarity,
  required String description,
  Value<int> rowid,
});
typedef $$MagicItemsTableUpdateCompanionBuilder = MagicItemsCompanion Function({
  Value<String> slug,
  Value<String> name,
  Value<String?> rarity,
  Value<String> description,
  Value<int> rowid,
});

class $$MagicItemsTableFilterComposer
    extends Composer<_$AppDatabase, $MagicItemsTable> {
  $$MagicItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rarity => $composableBuilder(
    column: $table.rarity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MagicItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $MagicItemsTable> {
  $$MagicItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rarity => $composableBuilder(
    column: $table.rarity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MagicItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MagicItemsTable> {
  $$MagicItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get rarity =>
      $composableBuilder(column: $table.rarity, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$MagicItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MagicItemsTable,
          MagicItem,
          $$MagicItemsTableFilterComposer,
          $$MagicItemsTableOrderingComposer,
          $$MagicItemsTableAnnotationComposer,
          $$MagicItemsTableCreateCompanionBuilder,
          $$MagicItemsTableUpdateCompanionBuilder,
          (
            MagicItem,
            BaseReferences<_$AppDatabase, $MagicItemsTable, MagicItem>,
          ),
          MagicItem,
          PrefetchHooks Function()
        > {
  $$MagicItemsTableTableManager(_$AppDatabase db, $MagicItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MagicItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MagicItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MagicItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> slug = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> rarity = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MagicItemsCompanion(
                slug: slug,
                name: name,
                rarity: rarity,
                description: description,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String slug,
                required String name,
                Value<String?> rarity = const Value.absent(),
                required String description,
                Value<int> rowid = const Value.absent(),
              }) => MagicItemsCompanion.insert(
                slug: slug,
                name: name,
                rarity: rarity,
                description: description,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MagicItemsTable, MagicItem>(table),
                  BaseReferences<_$AppDatabase, $MagicItemsTable, MagicItem>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MagicItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MagicItemsTable,
      MagicItem,
      $$MagicItemsTableFilterComposer,
      $$MagicItemsTableOrderingComposer,
      $$MagicItemsTableAnnotationComposer,
      $$MagicItemsTableCreateCompanionBuilder,
      $$MagicItemsTableUpdateCompanionBuilder,
      (MagicItem, BaseReferences<_$AppDatabase, $MagicItemsTable, MagicItem>),
      MagicItem,
      PrefetchHooks Function()
    >;
typedef $$BackgroundsTableCreateCompanionBuilder =
    BackgroundsCompanion Function({
      required String slug,
      required String name,
      required String description,
      Value<int> rowid,
    });
typedef $$BackgroundsTableUpdateCompanionBuilder =
    BackgroundsCompanion Function({
      Value<String> slug,
      Value<String> name,
      Value<String> description,
      Value<int> rowid,
    });

class $$BackgroundsTableFilterComposer
    extends Composer<_$AppDatabase, $BackgroundsTable> {
  $$BackgroundsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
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
}

class $$BackgroundsTableOrderingComposer
    extends Composer<_$AppDatabase, $BackgroundsTable> {
  $$BackgroundsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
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
}

class $$BackgroundsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BackgroundsTable> {
  $$BackgroundsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$BackgroundsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BackgroundsTable,
          Background,
          $$BackgroundsTableFilterComposer,
          $$BackgroundsTableOrderingComposer,
          $$BackgroundsTableAnnotationComposer,
          $$BackgroundsTableCreateCompanionBuilder,
          $$BackgroundsTableUpdateCompanionBuilder,
          (
            Background,
            BaseReferences<_$AppDatabase, $BackgroundsTable, Background>,
          ),
          Background,
          PrefetchHooks Function()
        > {
  $$BackgroundsTableTableManager(_$AppDatabase db, $BackgroundsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BackgroundsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BackgroundsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BackgroundsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> slug = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BackgroundsCompanion(
                slug: slug,
                name: name,
                description: description,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String slug,
                required String name,
                required String description,
                Value<int> rowid = const Value.absent(),
              }) => BackgroundsCompanion.insert(
                slug: slug,
                name: name,
                description: description,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BackgroundsTable, Background>(table),
                  BaseReferences<_$AppDatabase, $BackgroundsTable, Background>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BackgroundsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BackgroundsTable,
      Background,
      $$BackgroundsTableFilterComposer,
      $$BackgroundsTableOrderingComposer,
      $$BackgroundsTableAnnotationComposer,
      $$BackgroundsTableCreateCompanionBuilder,
      $$BackgroundsTableUpdateCompanionBuilder,
      (
        Background,
        BaseReferences<_$AppDatabase, $BackgroundsTable, Background>,
      ),
      Background,
      PrefetchHooks Function()
    >;
typedef $$CharacterFeaturesTableCreateCompanionBuilder =
    CharacterFeaturesCompanion Function({
      required String id,
      required String characterId,
      required String featureName,
      required String description,
      required int unlockedLevel,
      Value<int> rowid,
    });
typedef $$CharacterFeaturesTableUpdateCompanionBuilder =
    CharacterFeaturesCompanion Function({
      Value<String> id,
      Value<String> characterId,
      Value<String> featureName,
      Value<String> description,
      Value<int> unlockedLevel,
      Value<int> rowid,
    });

class $$CharacterFeaturesTableFilterComposer
    extends Composer<_$AppDatabase, $CharacterFeaturesTable> {
  $$CharacterFeaturesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get featureName => $composableBuilder(
    column: $table.featureName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unlockedLevel => $composableBuilder(
    column: $table.unlockedLevel,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CharacterFeaturesTableOrderingComposer
    extends Composer<_$AppDatabase, $CharacterFeaturesTable> {
  $$CharacterFeaturesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get featureName => $composableBuilder(
    column: $table.featureName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unlockedLevel => $composableBuilder(
    column: $table.unlockedLevel,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CharacterFeaturesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CharacterFeaturesTable> {
  $$CharacterFeaturesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get featureName => $composableBuilder(
    column: $table.featureName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unlockedLevel => $composableBuilder(
    column: $table.unlockedLevel,
    builder: (column) => column,
  );
}

class $$CharacterFeaturesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CharacterFeaturesTable,
          CharacterFeature,
          $$CharacterFeaturesTableFilterComposer,
          $$CharacterFeaturesTableOrderingComposer,
          $$CharacterFeaturesTableAnnotationComposer,
          $$CharacterFeaturesTableCreateCompanionBuilder,
          $$CharacterFeaturesTableUpdateCompanionBuilder,
          (
            CharacterFeature,
            BaseReferences<
              _$AppDatabase,
              $CharacterFeaturesTable,
              CharacterFeature
            >,
          ),
          CharacterFeature,
          PrefetchHooks Function()
        > {
  $$CharacterFeaturesTableTableManager(
    _$AppDatabase db,
    $CharacterFeaturesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharacterFeaturesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharacterFeaturesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CharacterFeaturesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> characterId = const Value.absent(),
                Value<String> featureName = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> unlockedLevel = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CharacterFeaturesCompanion(
                id: id,
                characterId: characterId,
                featureName: featureName,
                description: description,
                unlockedLevel: unlockedLevel,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String characterId,
                required String featureName,
                required String description,
                required int unlockedLevel,
                Value<int> rowid = const Value.absent(),
              }) => CharacterFeaturesCompanion.insert(
                id: id,
                characterId: characterId,
                featureName: featureName,
                description: description,
                unlockedLevel: unlockedLevel,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CharacterFeaturesTable, CharacterFeature>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CharacterFeaturesTable,
                    CharacterFeature
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CharacterFeaturesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CharacterFeaturesTable,
      CharacterFeature,
      $$CharacterFeaturesTableFilterComposer,
      $$CharacterFeaturesTableOrderingComposer,
      $$CharacterFeaturesTableAnnotationComposer,
      $$CharacterFeaturesTableCreateCompanionBuilder,
      $$CharacterFeaturesTableUpdateCompanionBuilder,
      (
        CharacterFeature,
        BaseReferences<
          _$AppDatabase,
          $CharacterFeaturesTable,
          CharacterFeature
        >,
      ),
      CharacterFeature,
      PrefetchHooks Function()
    >;
typedef $$CharacterSpellsTableCreateCompanionBuilder =
    CharacterSpellsCompanion Function({
      required String id,
      required String characterId,
      required String spellSlug,
      required String spellName,
      required int spellLevel,
      Value<bool> prepared,
      Value<int> rowid,
    });
typedef $$CharacterSpellsTableUpdateCompanionBuilder =
    CharacterSpellsCompanion Function({
      Value<String> id,
      Value<String> characterId,
      Value<String> spellSlug,
      Value<String> spellName,
      Value<int> spellLevel,
      Value<bool> prepared,
      Value<int> rowid,
    });

class $$CharacterSpellsTableFilterComposer
    extends Composer<_$AppDatabase, $CharacterSpellsTable> {
  $$CharacterSpellsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get spellSlug => $composableBuilder(
    column: $table.spellSlug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get spellName => $composableBuilder(
    column: $table.spellName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get spellLevel => $composableBuilder(
    column: $table.spellLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get prepared => $composableBuilder(
    column: $table.prepared,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CharacterSpellsTableOrderingComposer
    extends Composer<_$AppDatabase, $CharacterSpellsTable> {
  $$CharacterSpellsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spellSlug => $composableBuilder(
    column: $table.spellSlug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spellName => $composableBuilder(
    column: $table.spellName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get spellLevel => $composableBuilder(
    column: $table.spellLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get prepared => $composableBuilder(
    column: $table.prepared,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CharacterSpellsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CharacterSpellsTable> {
  $$CharacterSpellsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get spellSlug =>
      $composableBuilder(column: $table.spellSlug, builder: (column) => column);

  GeneratedColumn<String> get spellName =>
      $composableBuilder(column: $table.spellName, builder: (column) => column);

  GeneratedColumn<int> get spellLevel => $composableBuilder(
    column: $table.spellLevel,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get prepared =>
      $composableBuilder(column: $table.prepared, builder: (column) => column);
}

class $$CharacterSpellsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CharacterSpellsTable,
          CharacterSpell,
          $$CharacterSpellsTableFilterComposer,
          $$CharacterSpellsTableOrderingComposer,
          $$CharacterSpellsTableAnnotationComposer,
          $$CharacterSpellsTableCreateCompanionBuilder,
          $$CharacterSpellsTableUpdateCompanionBuilder,
          (
            CharacterSpell,
            BaseReferences<
              _$AppDatabase,
              $CharacterSpellsTable,
              CharacterSpell
            >,
          ),
          CharacterSpell,
          PrefetchHooks Function()
        > {
  $$CharacterSpellsTableTableManager(
    _$AppDatabase db,
    $CharacterSpellsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharacterSpellsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharacterSpellsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CharacterSpellsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> characterId = const Value.absent(),
                Value<String> spellSlug = const Value.absent(),
                Value<String> spellName = const Value.absent(),
                Value<int> spellLevel = const Value.absent(),
                Value<bool> prepared = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CharacterSpellsCompanion(
                id: id,
                characterId: characterId,
                spellSlug: spellSlug,
                spellName: spellName,
                spellLevel: spellLevel,
                prepared: prepared,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String characterId,
                required String spellSlug,
                required String spellName,
                required int spellLevel,
                Value<bool> prepared = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CharacterSpellsCompanion.insert(
                id: id,
                characterId: characterId,
                spellSlug: spellSlug,
                spellName: spellName,
                spellLevel: spellLevel,
                prepared: prepared,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CharacterSpellsTable, CharacterSpell>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CharacterSpellsTable,
                    CharacterSpell
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CharacterSpellsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CharacterSpellsTable,
      CharacterSpell,
      $$CharacterSpellsTableFilterComposer,
      $$CharacterSpellsTableOrderingComposer,
      $$CharacterSpellsTableAnnotationComposer,
      $$CharacterSpellsTableCreateCompanionBuilder,
      $$CharacterSpellsTableUpdateCompanionBuilder,
      (
        CharacterSpell,
        BaseReferences<_$AppDatabase, $CharacterSpellsTable, CharacterSpell>,
      ),
      CharacterSpell,
      PrefetchHooks Function()
    >;
typedef $$CharacterFeatsTableCreateCompanionBuilder =
    CharacterFeatsCompanion Function({
      required String id,
      required String characterId,
      required String featSlug,
      required String featName,
      required String description,
      Value<int> rowid,
    });
typedef $$CharacterFeatsTableUpdateCompanionBuilder =
    CharacterFeatsCompanion Function({
      Value<String> id,
      Value<String> characterId,
      Value<String> featSlug,
      Value<String> featName,
      Value<String> description,
      Value<int> rowid,
    });

class $$CharacterFeatsTableFilterComposer
    extends Composer<_$AppDatabase, $CharacterFeatsTable> {
  $$CharacterFeatsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get featSlug => $composableBuilder(
    column: $table.featSlug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get featName => $composableBuilder(
    column: $table.featName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CharacterFeatsTableOrderingComposer
    extends Composer<_$AppDatabase, $CharacterFeatsTable> {
  $$CharacterFeatsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get featSlug => $composableBuilder(
    column: $table.featSlug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get featName => $composableBuilder(
    column: $table.featName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CharacterFeatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CharacterFeatsTable> {
  $$CharacterFeatsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get featSlug =>
      $composableBuilder(column: $table.featSlug, builder: (column) => column);

  GeneratedColumn<String> get featName =>
      $composableBuilder(column: $table.featName, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$CharacterFeatsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CharacterFeatsTable,
          CharacterFeat,
          $$CharacterFeatsTableFilterComposer,
          $$CharacterFeatsTableOrderingComposer,
          $$CharacterFeatsTableAnnotationComposer,
          $$CharacterFeatsTableCreateCompanionBuilder,
          $$CharacterFeatsTableUpdateCompanionBuilder,
          (
            CharacterFeat,
            BaseReferences<_$AppDatabase, $CharacterFeatsTable, CharacterFeat>,
          ),
          CharacterFeat,
          PrefetchHooks Function()
        > {
  $$CharacterFeatsTableTableManager(
    _$AppDatabase db,
    $CharacterFeatsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharacterFeatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharacterFeatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CharacterFeatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> characterId = const Value.absent(),
                Value<String> featSlug = const Value.absent(),
                Value<String> featName = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CharacterFeatsCompanion(
                id: id,
                characterId: characterId,
                featSlug: featSlug,
                featName: featName,
                description: description,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String characterId,
                required String featSlug,
                required String featName,
                required String description,
                Value<int> rowid = const Value.absent(),
              }) => CharacterFeatsCompanion.insert(
                id: id,
                characterId: characterId,
                featSlug: featSlug,
                featName: featName,
                description: description,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CharacterFeatsTable, CharacterFeat>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CharacterFeatsTable,
                    CharacterFeat
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CharacterFeatsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CharacterFeatsTable,
      CharacterFeat,
      $$CharacterFeatsTableFilterComposer,
      $$CharacterFeatsTableOrderingComposer,
      $$CharacterFeatsTableAnnotationComposer,
      $$CharacterFeatsTableCreateCompanionBuilder,
      $$CharacterFeatsTableUpdateCompanionBuilder,
      (
        CharacterFeat,
        BaseReferences<_$AppDatabase, $CharacterFeatsTable, CharacterFeat>,
      ),
      CharacterFeat,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CampaignsTableTableManager get campaigns =>
      $$CampaignsTableTableManager(_db, _db.campaigns);
  $$CharactersTableTableManager get characters =>
      $$CharactersTableTableManager(_db, _db.characters);
  $$NotesTableTableManager get notes =>
      $$NotesTableTableManager(_db, _db.notes);
  $$InventoryTableTableManager get inventory =>
      $$InventoryTableTableManager(_db, _db.inventory);
  $$RacesTableTableManager get races =>
      $$RacesTableTableManager(_db, _db.races);
  $$ClassesTableTableManager get classes =>
      $$ClassesTableTableManager(_db, _db.classes);
  $$SpellsTableTableManager get spells =>
      $$SpellsTableTableManager(_db, _db.spells);
  $$WeaponsTableTableManager get weapons =>
      $$WeaponsTableTableManager(_db, _db.weapons);
  $$ArmorTableTableManager get armor =>
      $$ArmorTableTableManager(_db, _db.armor);
  $$EquipmentTableTableManager get equipment =>
      $$EquipmentTableTableManager(_db, _db.equipment);
  $$MagicItemsTableTableManager get magicItems =>
      $$MagicItemsTableTableManager(_db, _db.magicItems);
  $$BackgroundsTableTableManager get backgrounds =>
      $$BackgroundsTableTableManager(_db, _db.backgrounds);
  $$CharacterFeaturesTableTableManager get characterFeatures =>
      $$CharacterFeaturesTableTableManager(_db, _db.characterFeatures);
  $$CharacterSpellsTableTableManager get characterSpells =>
      $$CharacterSpellsTableTableManager(_db, _db.characterSpells);
  $$CharacterFeatsTableTableManager get characterFeats =>
      $$CharacterFeatsTableTableManager(_db, _db.characterFeats);
}
