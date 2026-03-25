// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $JournalBooksTable extends JournalBooks
    with TableInfo<$JournalBooksTable, JournalBookRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalBooksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorArgbMeta = const VerificationMeta(
    'colorArgb',
  );
  @override
  late final GeneratedColumn<int> colorArgb = GeneratedColumn<int>(
    'color_argb',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isVisibleMeta = const VerificationMeta(
    'isVisible',
  );
  @override
  late final GeneratedColumn<bool> isVisible = GeneratedColumn<bool>(
    'is_visible',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_visible" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    colorArgb,
    isVisible,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_books';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalBookRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('color_argb')) {
      context.handle(
        _colorArgbMeta,
        colorArgb.isAcceptableOrUnknown(data['color_argb']!, _colorArgbMeta),
      );
    } else if (isInserting) {
      context.missing(_colorArgbMeta);
    }
    if (data.containsKey('is_visible')) {
      context.handle(
        _isVisibleMeta,
        isVisible.isAcceptableOrUnknown(data['is_visible']!, _isVisibleMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JournalBookRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalBookRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      colorArgb: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_argb'],
      )!,
      isVisible: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_visible'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $JournalBooksTable createAlias(String alias) {
    return $JournalBooksTable(attachedDatabase, alias);
  }
}

class JournalBookRow extends DataClass implements Insertable<JournalBookRow> {
  final String id;
  final String title;
  final int colorArgb;
  final bool isVisible;
  final DateTime createdAt;
  final DateTime updatedAt;
  const JournalBookRow({
    required this.id,
    required this.title,
    required this.colorArgb,
    required this.isVisible,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['color_argb'] = Variable<int>(colorArgb);
    map['is_visible'] = Variable<bool>(isVisible);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  JournalBooksCompanion toCompanion(bool nullToAbsent) {
    return JournalBooksCompanion(
      id: Value(id),
      title: Value(title),
      colorArgb: Value(colorArgb),
      isVisible: Value(isVisible),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory JournalBookRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalBookRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      colorArgb: serializer.fromJson<int>(json['colorArgb']),
      isVisible: serializer.fromJson<bool>(json['isVisible']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'colorArgb': serializer.toJson<int>(colorArgb),
      'isVisible': serializer.toJson<bool>(isVisible),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  JournalBookRow copyWith({
    String? id,
    String? title,
    int? colorArgb,
    bool? isVisible,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => JournalBookRow(
    id: id ?? this.id,
    title: title ?? this.title,
    colorArgb: colorArgb ?? this.colorArgb,
    isVisible: isVisible ?? this.isVisible,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  JournalBookRow copyWithCompanion(JournalBooksCompanion data) {
    return JournalBookRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      colorArgb: data.colorArgb.present ? data.colorArgb.value : this.colorArgb,
      isVisible: data.isVisible.present ? data.isVisible.value : this.isVisible,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalBookRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('colorArgb: $colorArgb, ')
          ..write('isVisible: $isVisible, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, colorArgb, isVisible, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalBookRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.colorArgb == this.colorArgb &&
          other.isVisible == this.isVisible &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class JournalBooksCompanion extends UpdateCompanion<JournalBookRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<int> colorArgb;
  final Value<bool> isVisible;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const JournalBooksCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.colorArgb = const Value.absent(),
    this.isVisible = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  JournalBooksCompanion.insert({
    required String id,
    required String title,
    required int colorArgb,
    this.isVisible = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       colorArgb = Value(colorArgb),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<JournalBookRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<int>? colorArgb,
    Expression<bool>? isVisible,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (colorArgb != null) 'color_argb': colorArgb,
      if (isVisible != null) 'is_visible': isVisible,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  JournalBooksCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<int>? colorArgb,
    Value<bool>? isVisible,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return JournalBooksCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      colorArgb: colorArgb ?? this.colorArgb,
      isVisible: isVisible ?? this.isVisible,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (colorArgb.present) {
      map['color_argb'] = Variable<int>(colorArgb.value);
    }
    if (isVisible.present) {
      map['is_visible'] = Variable<bool>(isVisible.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalBooksCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('colorArgb: $colorArgb, ')
          ..write('isVisible: $isVisible, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $JournalEntriesTable extends JournalEntries
    with TableInfo<$JournalEntriesTable, JournalEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bookIdMeta = const VerificationMeta('bookId');
  @override
  late final GeneratedColumn<String> bookId = GeneratedColumn<String>(
    'book_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES journal_books (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dayKeyMeta = const VerificationMeta('dayKey');
  @override
  late final GeneratedColumn<String> dayKey = GeneratedColumn<String>(
    'day_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 2000,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _manualPositionMeta = const VerificationMeta(
    'manualPosition',
  );
  @override
  late final GeneratedColumn<int> manualPosition = GeneratedColumn<int>(
    'manual_position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _timeOfDayMinutesMeta = const VerificationMeta(
    'timeOfDayMinutes',
  );
  @override
  late final GeneratedColumn<int> timeOfDayMinutes = GeneratedColumn<int>(
    'time_of_day_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _visualStatusMeta = const VerificationMeta(
    'visualStatus',
  );
  @override
  late final GeneratedColumn<int> visualStatus = GeneratedColumn<int>(
    'visual_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _colorOverrideMeta = const VerificationMeta(
    'colorOverride',
  );
  @override
  late final GeneratedColumn<int> colorOverride = GeneratedColumn<int>(
    'color_override',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<int> sourceType = GeneratedColumn<int>(
    'source_type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _originEntryIdMeta = const VerificationMeta(
    'originEntryId',
  );
  @override
  late final GeneratedColumn<String> originEntryId = GeneratedColumn<String>(
    'origin_entry_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _parentRecurringIdMeta = const VerificationMeta(
    'parentRecurringId',
  );
  @override
  late final GeneratedColumn<String> parentRecurringId =
      GeneratedColumn<String>(
        'parent_recurring_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _carryFromDayKeyMeta = const VerificationMeta(
    'carryFromDayKey',
  );
  @override
  late final GeneratedColumn<String> carryFromDayKey = GeneratedColumn<String>(
    'carry_from_day_key',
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    bookId,
    dayKey,
    title,
    notes,
    manualPosition,
    timeOfDayMinutes,
    isCompleted,
    completedAt,
    visualStatus,
    colorOverride,
    sourceType,
    originEntryId,
    parentRecurringId,
    carryFromDayKey,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('book_id')) {
      context.handle(
        _bookIdMeta,
        bookId.isAcceptableOrUnknown(data['book_id']!, _bookIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bookIdMeta);
    }
    if (data.containsKey('day_key')) {
      context.handle(
        _dayKeyMeta,
        dayKey.isAcceptableOrUnknown(data['day_key']!, _dayKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dayKeyMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('manual_position')) {
      context.handle(
        _manualPositionMeta,
        manualPosition.isAcceptableOrUnknown(
          data['manual_position']!,
          _manualPositionMeta,
        ),
      );
    }
    if (data.containsKey('time_of_day_minutes')) {
      context.handle(
        _timeOfDayMinutesMeta,
        timeOfDayMinutes.isAcceptableOrUnknown(
          data['time_of_day_minutes']!,
          _timeOfDayMinutesMeta,
        ),
      );
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('visual_status')) {
      context.handle(
        _visualStatusMeta,
        visualStatus.isAcceptableOrUnknown(
          data['visual_status']!,
          _visualStatusMeta,
        ),
      );
    }
    if (data.containsKey('color_override')) {
      context.handle(
        _colorOverrideMeta,
        colorOverride.isAcceptableOrUnknown(
          data['color_override']!,
          _colorOverrideMeta,
        ),
      );
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    }
    if (data.containsKey('origin_entry_id')) {
      context.handle(
        _originEntryIdMeta,
        originEntryId.isAcceptableOrUnknown(
          data['origin_entry_id']!,
          _originEntryIdMeta,
        ),
      );
    }
    if (data.containsKey('parent_recurring_id')) {
      context.handle(
        _parentRecurringIdMeta,
        parentRecurringId.isAcceptableOrUnknown(
          data['parent_recurring_id']!,
          _parentRecurringIdMeta,
        ),
      );
    }
    if (data.containsKey('carry_from_day_key')) {
      context.handle(
        _carryFromDayKeyMeta,
        carryFromDayKey.isAcceptableOrUnknown(
          data['carry_from_day_key']!,
          _carryFromDayKeyMeta,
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JournalEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      bookId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_id'],
      )!,
      dayKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day_key'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      manualPosition: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}manual_position'],
      )!,
      timeOfDayMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}time_of_day_minutes'],
      ),
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      visualStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}visual_status'],
      )!,
      colorOverride: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_override'],
      ),
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_type'],
      )!,
      originEntryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin_entry_id'],
      ),
      parentRecurringId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_recurring_id'],
      ),
      carryFromDayKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}carry_from_day_key'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $JournalEntriesTable createAlias(String alias) {
    return $JournalEntriesTable(attachedDatabase, alias);
  }
}

class JournalEntryRow extends DataClass implements Insertable<JournalEntryRow> {
  final String id;
  final String bookId;
  final String dayKey;
  final String title;
  final String? notes;
  final int manualPosition;
  final int? timeOfDayMinutes;
  final bool isCompleted;
  final DateTime? completedAt;
  final int visualStatus;
  final int? colorOverride;
  final int sourceType;
  final String? originEntryId;
  final String? parentRecurringId;
  final String? carryFromDayKey;
  final DateTime createdAt;
  final DateTime updatedAt;
  const JournalEntryRow({
    required this.id,
    required this.bookId,
    required this.dayKey,
    required this.title,
    this.notes,
    required this.manualPosition,
    this.timeOfDayMinutes,
    required this.isCompleted,
    this.completedAt,
    required this.visualStatus,
    this.colorOverride,
    required this.sourceType,
    this.originEntryId,
    this.parentRecurringId,
    this.carryFromDayKey,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['book_id'] = Variable<String>(bookId);
    map['day_key'] = Variable<String>(dayKey);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['manual_position'] = Variable<int>(manualPosition);
    if (!nullToAbsent || timeOfDayMinutes != null) {
      map['time_of_day_minutes'] = Variable<int>(timeOfDayMinutes);
    }
    map['is_completed'] = Variable<bool>(isCompleted);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['visual_status'] = Variable<int>(visualStatus);
    if (!nullToAbsent || colorOverride != null) {
      map['color_override'] = Variable<int>(colorOverride);
    }
    map['source_type'] = Variable<int>(sourceType);
    if (!nullToAbsent || originEntryId != null) {
      map['origin_entry_id'] = Variable<String>(originEntryId);
    }
    if (!nullToAbsent || parentRecurringId != null) {
      map['parent_recurring_id'] = Variable<String>(parentRecurringId);
    }
    if (!nullToAbsent || carryFromDayKey != null) {
      map['carry_from_day_key'] = Variable<String>(carryFromDayKey);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  JournalEntriesCompanion toCompanion(bool nullToAbsent) {
    return JournalEntriesCompanion(
      id: Value(id),
      bookId: Value(bookId),
      dayKey: Value(dayKey),
      title: Value(title),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      manualPosition: Value(manualPosition),
      timeOfDayMinutes: timeOfDayMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(timeOfDayMinutes),
      isCompleted: Value(isCompleted),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      visualStatus: Value(visualStatus),
      colorOverride: colorOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(colorOverride),
      sourceType: Value(sourceType),
      originEntryId: originEntryId == null && nullToAbsent
          ? const Value.absent()
          : Value(originEntryId),
      parentRecurringId: parentRecurringId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentRecurringId),
      carryFromDayKey: carryFromDayKey == null && nullToAbsent
          ? const Value.absent()
          : Value(carryFromDayKey),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory JournalEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalEntryRow(
      id: serializer.fromJson<String>(json['id']),
      bookId: serializer.fromJson<String>(json['bookId']),
      dayKey: serializer.fromJson<String>(json['dayKey']),
      title: serializer.fromJson<String>(json['title']),
      notes: serializer.fromJson<String?>(json['notes']),
      manualPosition: serializer.fromJson<int>(json['manualPosition']),
      timeOfDayMinutes: serializer.fromJson<int?>(json['timeOfDayMinutes']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      visualStatus: serializer.fromJson<int>(json['visualStatus']),
      colorOverride: serializer.fromJson<int?>(json['colorOverride']),
      sourceType: serializer.fromJson<int>(json['sourceType']),
      originEntryId: serializer.fromJson<String?>(json['originEntryId']),
      parentRecurringId: serializer.fromJson<String?>(
        json['parentRecurringId'],
      ),
      carryFromDayKey: serializer.fromJson<String?>(json['carryFromDayKey']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'bookId': serializer.toJson<String>(bookId),
      'dayKey': serializer.toJson<String>(dayKey),
      'title': serializer.toJson<String>(title),
      'notes': serializer.toJson<String?>(notes),
      'manualPosition': serializer.toJson<int>(manualPosition),
      'timeOfDayMinutes': serializer.toJson<int?>(timeOfDayMinutes),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'visualStatus': serializer.toJson<int>(visualStatus),
      'colorOverride': serializer.toJson<int?>(colorOverride),
      'sourceType': serializer.toJson<int>(sourceType),
      'originEntryId': serializer.toJson<String?>(originEntryId),
      'parentRecurringId': serializer.toJson<String?>(parentRecurringId),
      'carryFromDayKey': serializer.toJson<String?>(carryFromDayKey),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  JournalEntryRow copyWith({
    String? id,
    String? bookId,
    String? dayKey,
    String? title,
    Value<String?> notes = const Value.absent(),
    int? manualPosition,
    Value<int?> timeOfDayMinutes = const Value.absent(),
    bool? isCompleted,
    Value<DateTime?> completedAt = const Value.absent(),
    int? visualStatus,
    Value<int?> colorOverride = const Value.absent(),
    int? sourceType,
    Value<String?> originEntryId = const Value.absent(),
    Value<String?> parentRecurringId = const Value.absent(),
    Value<String?> carryFromDayKey = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => JournalEntryRow(
    id: id ?? this.id,
    bookId: bookId ?? this.bookId,
    dayKey: dayKey ?? this.dayKey,
    title: title ?? this.title,
    notes: notes.present ? notes.value : this.notes,
    manualPosition: manualPosition ?? this.manualPosition,
    timeOfDayMinutes: timeOfDayMinutes.present
        ? timeOfDayMinutes.value
        : this.timeOfDayMinutes,
    isCompleted: isCompleted ?? this.isCompleted,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    visualStatus: visualStatus ?? this.visualStatus,
    colorOverride: colorOverride.present
        ? colorOverride.value
        : this.colorOverride,
    sourceType: sourceType ?? this.sourceType,
    originEntryId: originEntryId.present
        ? originEntryId.value
        : this.originEntryId,
    parentRecurringId: parentRecurringId.present
        ? parentRecurringId.value
        : this.parentRecurringId,
    carryFromDayKey: carryFromDayKey.present
        ? carryFromDayKey.value
        : this.carryFromDayKey,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  JournalEntryRow copyWithCompanion(JournalEntriesCompanion data) {
    return JournalEntryRow(
      id: data.id.present ? data.id.value : this.id,
      bookId: data.bookId.present ? data.bookId.value : this.bookId,
      dayKey: data.dayKey.present ? data.dayKey.value : this.dayKey,
      title: data.title.present ? data.title.value : this.title,
      notes: data.notes.present ? data.notes.value : this.notes,
      manualPosition: data.manualPosition.present
          ? data.manualPosition.value
          : this.manualPosition,
      timeOfDayMinutes: data.timeOfDayMinutes.present
          ? data.timeOfDayMinutes.value
          : this.timeOfDayMinutes,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      visualStatus: data.visualStatus.present
          ? data.visualStatus.value
          : this.visualStatus,
      colorOverride: data.colorOverride.present
          ? data.colorOverride.value
          : this.colorOverride,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      originEntryId: data.originEntryId.present
          ? data.originEntryId.value
          : this.originEntryId,
      parentRecurringId: data.parentRecurringId.present
          ? data.parentRecurringId.value
          : this.parentRecurringId,
      carryFromDayKey: data.carryFromDayKey.present
          ? data.carryFromDayKey.value
          : this.carryFromDayKey,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntryRow(')
          ..write('id: $id, ')
          ..write('bookId: $bookId, ')
          ..write('dayKey: $dayKey, ')
          ..write('title: $title, ')
          ..write('notes: $notes, ')
          ..write('manualPosition: $manualPosition, ')
          ..write('timeOfDayMinutes: $timeOfDayMinutes, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('completedAt: $completedAt, ')
          ..write('visualStatus: $visualStatus, ')
          ..write('colorOverride: $colorOverride, ')
          ..write('sourceType: $sourceType, ')
          ..write('originEntryId: $originEntryId, ')
          ..write('parentRecurringId: $parentRecurringId, ')
          ..write('carryFromDayKey: $carryFromDayKey, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    bookId,
    dayKey,
    title,
    notes,
    manualPosition,
    timeOfDayMinutes,
    isCompleted,
    completedAt,
    visualStatus,
    colorOverride,
    sourceType,
    originEntryId,
    parentRecurringId,
    carryFromDayKey,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalEntryRow &&
          other.id == this.id &&
          other.bookId == this.bookId &&
          other.dayKey == this.dayKey &&
          other.title == this.title &&
          other.notes == this.notes &&
          other.manualPosition == this.manualPosition &&
          other.timeOfDayMinutes == this.timeOfDayMinutes &&
          other.isCompleted == this.isCompleted &&
          other.completedAt == this.completedAt &&
          other.visualStatus == this.visualStatus &&
          other.colorOverride == this.colorOverride &&
          other.sourceType == this.sourceType &&
          other.originEntryId == this.originEntryId &&
          other.parentRecurringId == this.parentRecurringId &&
          other.carryFromDayKey == this.carryFromDayKey &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class JournalEntriesCompanion extends UpdateCompanion<JournalEntryRow> {
  final Value<String> id;
  final Value<String> bookId;
  final Value<String> dayKey;
  final Value<String> title;
  final Value<String?> notes;
  final Value<int> manualPosition;
  final Value<int?> timeOfDayMinutes;
  final Value<bool> isCompleted;
  final Value<DateTime?> completedAt;
  final Value<int> visualStatus;
  final Value<int?> colorOverride;
  final Value<int> sourceType;
  final Value<String?> originEntryId;
  final Value<String?> parentRecurringId;
  final Value<String?> carryFromDayKey;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const JournalEntriesCompanion({
    this.id = const Value.absent(),
    this.bookId = const Value.absent(),
    this.dayKey = const Value.absent(),
    this.title = const Value.absent(),
    this.notes = const Value.absent(),
    this.manualPosition = const Value.absent(),
    this.timeOfDayMinutes = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.visualStatus = const Value.absent(),
    this.colorOverride = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.originEntryId = const Value.absent(),
    this.parentRecurringId = const Value.absent(),
    this.carryFromDayKey = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  JournalEntriesCompanion.insert({
    required String id,
    required String bookId,
    required String dayKey,
    required String title,
    this.notes = const Value.absent(),
    this.manualPosition = const Value.absent(),
    this.timeOfDayMinutes = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.visualStatus = const Value.absent(),
    this.colorOverride = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.originEntryId = const Value.absent(),
    this.parentRecurringId = const Value.absent(),
    this.carryFromDayKey = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       bookId = Value(bookId),
       dayKey = Value(dayKey),
       title = Value(title),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<JournalEntryRow> custom({
    Expression<String>? id,
    Expression<String>? bookId,
    Expression<String>? dayKey,
    Expression<String>? title,
    Expression<String>? notes,
    Expression<int>? manualPosition,
    Expression<int>? timeOfDayMinutes,
    Expression<bool>? isCompleted,
    Expression<DateTime>? completedAt,
    Expression<int>? visualStatus,
    Expression<int>? colorOverride,
    Expression<int>? sourceType,
    Expression<String>? originEntryId,
    Expression<String>? parentRecurringId,
    Expression<String>? carryFromDayKey,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bookId != null) 'book_id': bookId,
      if (dayKey != null) 'day_key': dayKey,
      if (title != null) 'title': title,
      if (notes != null) 'notes': notes,
      if (manualPosition != null) 'manual_position': manualPosition,
      if (timeOfDayMinutes != null) 'time_of_day_minutes': timeOfDayMinutes,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (completedAt != null) 'completed_at': completedAt,
      if (visualStatus != null) 'visual_status': visualStatus,
      if (colorOverride != null) 'color_override': colorOverride,
      if (sourceType != null) 'source_type': sourceType,
      if (originEntryId != null) 'origin_entry_id': originEntryId,
      if (parentRecurringId != null) 'parent_recurring_id': parentRecurringId,
      if (carryFromDayKey != null) 'carry_from_day_key': carryFromDayKey,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  JournalEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? bookId,
    Value<String>? dayKey,
    Value<String>? title,
    Value<String?>? notes,
    Value<int>? manualPosition,
    Value<int?>? timeOfDayMinutes,
    Value<bool>? isCompleted,
    Value<DateTime?>? completedAt,
    Value<int>? visualStatus,
    Value<int?>? colorOverride,
    Value<int>? sourceType,
    Value<String?>? originEntryId,
    Value<String?>? parentRecurringId,
    Value<String?>? carryFromDayKey,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return JournalEntriesCompanion(
      id: id ?? this.id,
      bookId: bookId ?? this.bookId,
      dayKey: dayKey ?? this.dayKey,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      manualPosition: manualPosition ?? this.manualPosition,
      timeOfDayMinutes: timeOfDayMinutes ?? this.timeOfDayMinutes,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
      visualStatus: visualStatus ?? this.visualStatus,
      colorOverride: colorOverride ?? this.colorOverride,
      sourceType: sourceType ?? this.sourceType,
      originEntryId: originEntryId ?? this.originEntryId,
      parentRecurringId: parentRecurringId ?? this.parentRecurringId,
      carryFromDayKey: carryFromDayKey ?? this.carryFromDayKey,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (bookId.present) {
      map['book_id'] = Variable<String>(bookId.value);
    }
    if (dayKey.present) {
      map['day_key'] = Variable<String>(dayKey.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (manualPosition.present) {
      map['manual_position'] = Variable<int>(manualPosition.value);
    }
    if (timeOfDayMinutes.present) {
      map['time_of_day_minutes'] = Variable<int>(timeOfDayMinutes.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (visualStatus.present) {
      map['visual_status'] = Variable<int>(visualStatus.value);
    }
    if (colorOverride.present) {
      map['color_override'] = Variable<int>(colorOverride.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<int>(sourceType.value);
    }
    if (originEntryId.present) {
      map['origin_entry_id'] = Variable<String>(originEntryId.value);
    }
    if (parentRecurringId.present) {
      map['parent_recurring_id'] = Variable<String>(parentRecurringId.value);
    }
    if (carryFromDayKey.present) {
      map['carry_from_day_key'] = Variable<String>(carryFromDayKey.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntriesCompanion(')
          ..write('id: $id, ')
          ..write('bookId: $bookId, ')
          ..write('dayKey: $dayKey, ')
          ..write('title: $title, ')
          ..write('notes: $notes, ')
          ..write('manualPosition: $manualPosition, ')
          ..write('timeOfDayMinutes: $timeOfDayMinutes, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('completedAt: $completedAt, ')
          ..write('visualStatus: $visualStatus, ')
          ..write('colorOverride: $colorOverride, ')
          ..write('sourceType: $sourceType, ')
          ..write('originEntryId: $originEntryId, ')
          ..write('parentRecurringId: $parentRecurringId, ')
          ..write('carryFromDayKey: $carryFromDayKey, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReminderRulesTable extends ReminderRules
    with TableInfo<$ReminderRulesTable, ReminderRuleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderRulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  @override
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES journal_entries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<int> kind = GeneratedColumn<int>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entryId,
    kind,
    payloadJson,
    isEnabled,
    sortOrder,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderRuleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReminderRuleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderRuleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kind'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ReminderRulesTable createAlias(String alias) {
    return $ReminderRulesTable(attachedDatabase, alias);
  }
}

class ReminderRuleRow extends DataClass implements Insertable<ReminderRuleRow> {
  final String id;
  final String entryId;
  final int kind;
  final String payloadJson;
  final bool isEnabled;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ReminderRuleRow({
    required this.id,
    required this.entryId,
    required this.kind,
    required this.payloadJson,
    required this.isEnabled,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['entry_id'] = Variable<String>(entryId);
    map['kind'] = Variable<int>(kind);
    map['payload_json'] = Variable<String>(payloadJson);
    map['is_enabled'] = Variable<bool>(isEnabled);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ReminderRulesCompanion toCompanion(bool nullToAbsent) {
    return ReminderRulesCompanion(
      id: Value(id),
      entryId: Value(entryId),
      kind: Value(kind),
      payloadJson: Value(payloadJson),
      isEnabled: Value(isEnabled),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ReminderRuleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderRuleRow(
      id: serializer.fromJson<String>(json['id']),
      entryId: serializer.fromJson<String>(json['entryId']),
      kind: serializer.fromJson<int>(json['kind']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'entryId': serializer.toJson<String>(entryId),
      'kind': serializer.toJson<int>(kind),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ReminderRuleRow copyWith({
    String? id,
    String? entryId,
    int? kind,
    String? payloadJson,
    bool? isEnabled,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ReminderRuleRow(
    id: id ?? this.id,
    entryId: entryId ?? this.entryId,
    kind: kind ?? this.kind,
    payloadJson: payloadJson ?? this.payloadJson,
    isEnabled: isEnabled ?? this.isEnabled,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ReminderRuleRow copyWithCompanion(ReminderRulesCompanion data) {
    return ReminderRuleRow(
      id: data.id.present ? data.id.value : this.id,
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      kind: data.kind.present ? data.kind.value : this.kind,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderRuleRow(')
          ..write('id: $id, ')
          ..write('entryId: $entryId, ')
          ..write('kind: $kind, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entryId,
    kind,
    payloadJson,
    isEnabled,
    sortOrder,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderRuleRow &&
          other.id == this.id &&
          other.entryId == this.entryId &&
          other.kind == this.kind &&
          other.payloadJson == this.payloadJson &&
          other.isEnabled == this.isEnabled &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ReminderRulesCompanion extends UpdateCompanion<ReminderRuleRow> {
  final Value<String> id;
  final Value<String> entryId;
  final Value<int> kind;
  final Value<String> payloadJson;
  final Value<bool> isEnabled;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ReminderRulesCompanion({
    this.id = const Value.absent(),
    this.entryId = const Value.absent(),
    this.kind = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReminderRulesCompanion.insert({
    required String id,
    required String entryId,
    required int kind,
    required String payloadJson,
    this.isEnabled = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       entryId = Value(entryId),
       kind = Value(kind),
       payloadJson = Value(payloadJson),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ReminderRuleRow> custom({
    Expression<String>? id,
    Expression<String>? entryId,
    Expression<int>? kind,
    Expression<String>? payloadJson,
    Expression<bool>? isEnabled,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entryId != null) 'entry_id': entryId,
      if (kind != null) 'kind': kind,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReminderRulesCompanion copyWith({
    Value<String>? id,
    Value<String>? entryId,
    Value<int>? kind,
    Value<String>? payloadJson,
    Value<bool>? isEnabled,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ReminderRulesCompanion(
      id: id ?? this.id,
      entryId: entryId ?? this.entryId,
      kind: kind ?? this.kind,
      payloadJson: payloadJson ?? this.payloadJson,
      isEnabled: isEnabled ?? this.isEnabled,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<int>(kind.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderRulesCompanion(')
          ..write('id: $id, ')
          ..write('entryId: $entryId, ')
          ..write('kind: $kind, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReminderSnoozesTable extends ReminderSnoozes
    with TableInfo<$ReminderSnoozesTable, ReminderSnoozeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderSnoozesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  @override
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES journal_entries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _untilUtcMeta = const VerificationMeta(
    'untilUtc',
  );
  @override
  late final GeneratedColumn<DateTime> untilUtc = GeneratedColumn<DateTime>(
    'until_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _presetKindMeta = const VerificationMeta(
    'presetKind',
  );
  @override
  late final GeneratedColumn<int> presetKind = GeneratedColumn<int>(
    'preset_kind',
    aliasedName,
    true,
    type: DriftSqlType.int,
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
  List<GeneratedColumn> get $columns => [
    entryId,
    untilUtc,
    presetKind,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_snoozes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderSnoozeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('until_utc')) {
      context.handle(
        _untilUtcMeta,
        untilUtc.isAcceptableOrUnknown(data['until_utc']!, _untilUtcMeta),
      );
    } else if (isInserting) {
      context.missing(_untilUtcMeta);
    }
    if (data.containsKey('preset_kind')) {
      context.handle(
        _presetKindMeta,
        presetKind.isAcceptableOrUnknown(data['preset_kind']!, _presetKindMeta),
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
  Set<GeneratedColumn> get $primaryKey => {entryId};
  @override
  ReminderSnoozeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderSnoozeRow(
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      untilUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}until_utc'],
      )!,
      presetKind: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}preset_kind'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ReminderSnoozesTable createAlias(String alias) {
    return $ReminderSnoozesTable(attachedDatabase, alias);
  }
}

class ReminderSnoozeRow extends DataClass
    implements Insertable<ReminderSnoozeRow> {
  final String entryId;

  /// Wall-clock instant when the snoozed notification should fire (stored UTC).
  final DateTime untilUtc;

  /// Optional analytics / UI: which preset created this row.
  final int? presetKind;
  final DateTime createdAt;
  const ReminderSnoozeRow({
    required this.entryId,
    required this.untilUtc,
    this.presetKind,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entry_id'] = Variable<String>(entryId);
    map['until_utc'] = Variable<DateTime>(untilUtc);
    if (!nullToAbsent || presetKind != null) {
      map['preset_kind'] = Variable<int>(presetKind);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ReminderSnoozesCompanion toCompanion(bool nullToAbsent) {
    return ReminderSnoozesCompanion(
      entryId: Value(entryId),
      untilUtc: Value(untilUtc),
      presetKind: presetKind == null && nullToAbsent
          ? const Value.absent()
          : Value(presetKind),
      createdAt: Value(createdAt),
    );
  }

  factory ReminderSnoozeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderSnoozeRow(
      entryId: serializer.fromJson<String>(json['entryId']),
      untilUtc: serializer.fromJson<DateTime>(json['untilUtc']),
      presetKind: serializer.fromJson<int?>(json['presetKind']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entryId': serializer.toJson<String>(entryId),
      'untilUtc': serializer.toJson<DateTime>(untilUtc),
      'presetKind': serializer.toJson<int?>(presetKind),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ReminderSnoozeRow copyWith({
    String? entryId,
    DateTime? untilUtc,
    Value<int?> presetKind = const Value.absent(),
    DateTime? createdAt,
  }) => ReminderSnoozeRow(
    entryId: entryId ?? this.entryId,
    untilUtc: untilUtc ?? this.untilUtc,
    presetKind: presetKind.present ? presetKind.value : this.presetKind,
    createdAt: createdAt ?? this.createdAt,
  );
  ReminderSnoozeRow copyWithCompanion(ReminderSnoozesCompanion data) {
    return ReminderSnoozeRow(
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      untilUtc: data.untilUtc.present ? data.untilUtc.value : this.untilUtc,
      presetKind: data.presetKind.present
          ? data.presetKind.value
          : this.presetKind,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderSnoozeRow(')
          ..write('entryId: $entryId, ')
          ..write('untilUtc: $untilUtc, ')
          ..write('presetKind: $presetKind, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(entryId, untilUtc, presetKind, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderSnoozeRow &&
          other.entryId == this.entryId &&
          other.untilUtc == this.untilUtc &&
          other.presetKind == this.presetKind &&
          other.createdAt == this.createdAt);
}

class ReminderSnoozesCompanion extends UpdateCompanion<ReminderSnoozeRow> {
  final Value<String> entryId;
  final Value<DateTime> untilUtc;
  final Value<int?> presetKind;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ReminderSnoozesCompanion({
    this.entryId = const Value.absent(),
    this.untilUtc = const Value.absent(),
    this.presetKind = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReminderSnoozesCompanion.insert({
    required String entryId,
    required DateTime untilUtc,
    this.presetKind = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : entryId = Value(entryId),
       untilUtc = Value(untilUtc),
       createdAt = Value(createdAt);
  static Insertable<ReminderSnoozeRow> custom({
    Expression<String>? entryId,
    Expression<DateTime>? untilUtc,
    Expression<int>? presetKind,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entryId != null) 'entry_id': entryId,
      if (untilUtc != null) 'until_utc': untilUtc,
      if (presetKind != null) 'preset_kind': presetKind,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReminderSnoozesCompanion copyWith({
    Value<String>? entryId,
    Value<DateTime>? untilUtc,
    Value<int?>? presetKind,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ReminderSnoozesCompanion(
      entryId: entryId ?? this.entryId,
      untilUtc: untilUtc ?? this.untilUtc,
      presetKind: presetKind ?? this.presetKind,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (untilUtc.present) {
      map['until_utc'] = Variable<DateTime>(untilUtc.value);
    }
    if (presetKind.present) {
      map['preset_kind'] = Variable<int>(presetKind.value);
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
    return (StringBuffer('ReminderSnoozesCompanion(')
          ..write('entryId: $entryId, ')
          ..write('untilUtc: $untilUtc, ')
          ..write('presetKind: $presetKind, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReminderEventRuntimeStatesTable extends ReminderEventRuntimeStates
    with
        TableInfo<
          $ReminderEventRuntimeStatesTable,
          ReminderEventRuntimeStateRow
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderEventRuntimeStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  @override
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES journal_entries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _wifiOnTargetMeta = const VerificationMeta(
    'wifiOnTarget',
  );
  @override
  late final GeneratedColumn<bool> wifiOnTarget = GeneratedColumn<bool>(
    'wifi_on_target',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("wifi_on_target" IN (0, 1))',
    ),
  );
  static const VerificationMeta _wifiPendingKindMeta = const VerificationMeta(
    'wifiPendingKind',
  );
  @override
  late final GeneratedColumn<String> wifiPendingKind = GeneratedColumn<String>(
    'wifi_pending_kind',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wifiPendingDeadlineUtcMeta =
      const VerificationMeta('wifiPendingDeadlineUtc');
  @override
  late final GeneratedColumn<DateTime> wifiPendingDeadlineUtc =
      GeneratedColumn<DateTime>(
        'wifi_pending_deadline_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _wifiLastFiredAtUtcMeta =
      const VerificationMeta('wifiLastFiredAtUtc');
  @override
  late final GeneratedColumn<DateTime> wifiLastFiredAtUtc =
      GeneratedColumn<DateTime>(
        'wifi_last_fired_at_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _geoInsideMeta = const VerificationMeta(
    'geoInside',
  );
  @override
  late final GeneratedColumn<bool> geoInside = GeneratedColumn<bool>(
    'geo_inside',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("geo_inside" IN (0, 1))',
    ),
  );
  static const VerificationMeta _geoPendingKindMeta = const VerificationMeta(
    'geoPendingKind',
  );
  @override
  late final GeneratedColumn<String> geoPendingKind = GeneratedColumn<String>(
    'geo_pending_kind',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _geoPendingDeadlineUtcMeta =
      const VerificationMeta('geoPendingDeadlineUtc');
  @override
  late final GeneratedColumn<DateTime> geoPendingDeadlineUtc =
      GeneratedColumn<DateTime>(
        'geo_pending_deadline_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _geoLastFiredAtUtcMeta = const VerificationMeta(
    'geoLastFiredAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> geoLastFiredAtUtc =
      GeneratedColumn<DateTime>(
        'geo_last_fired_at_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAtUtc = GeneratedColumn<DateTime>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    entryId,
    wifiOnTarget,
    wifiPendingKind,
    wifiPendingDeadlineUtc,
    wifiLastFiredAtUtc,
    geoInside,
    geoPendingKind,
    geoPendingDeadlineUtc,
    geoLastFiredAtUtc,
    updatedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_event_runtime_states';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderEventRuntimeStateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('wifi_on_target')) {
      context.handle(
        _wifiOnTargetMeta,
        wifiOnTarget.isAcceptableOrUnknown(
          data['wifi_on_target']!,
          _wifiOnTargetMeta,
        ),
      );
    }
    if (data.containsKey('wifi_pending_kind')) {
      context.handle(
        _wifiPendingKindMeta,
        wifiPendingKind.isAcceptableOrUnknown(
          data['wifi_pending_kind']!,
          _wifiPendingKindMeta,
        ),
      );
    }
    if (data.containsKey('wifi_pending_deadline_utc')) {
      context.handle(
        _wifiPendingDeadlineUtcMeta,
        wifiPendingDeadlineUtc.isAcceptableOrUnknown(
          data['wifi_pending_deadline_utc']!,
          _wifiPendingDeadlineUtcMeta,
        ),
      );
    }
    if (data.containsKey('wifi_last_fired_at_utc')) {
      context.handle(
        _wifiLastFiredAtUtcMeta,
        wifiLastFiredAtUtc.isAcceptableOrUnknown(
          data['wifi_last_fired_at_utc']!,
          _wifiLastFiredAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('geo_inside')) {
      context.handle(
        _geoInsideMeta,
        geoInside.isAcceptableOrUnknown(data['geo_inside']!, _geoInsideMeta),
      );
    }
    if (data.containsKey('geo_pending_kind')) {
      context.handle(
        _geoPendingKindMeta,
        geoPendingKind.isAcceptableOrUnknown(
          data['geo_pending_kind']!,
          _geoPendingKindMeta,
        ),
      );
    }
    if (data.containsKey('geo_pending_deadline_utc')) {
      context.handle(
        _geoPendingDeadlineUtcMeta,
        geoPendingDeadlineUtc.isAcceptableOrUnknown(
          data['geo_pending_deadline_utc']!,
          _geoPendingDeadlineUtcMeta,
        ),
      );
    }
    if (data.containsKey('geo_last_fired_at_utc')) {
      context.handle(
        _geoLastFiredAtUtcMeta,
        geoLastFiredAtUtc.isAcceptableOrUnknown(
          data['geo_last_fired_at_utc']!,
          _geoLastFiredAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entryId};
  @override
  ReminderEventRuntimeStateRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderEventRuntimeStateRow(
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      wifiOnTarget: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}wifi_on_target'],
      ),
      wifiPendingKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}wifi_pending_kind'],
      ),
      wifiPendingDeadlineUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}wifi_pending_deadline_utc'],
      ),
      wifiLastFiredAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}wifi_last_fired_at_utc'],
      ),
      geoInside: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}geo_inside'],
      ),
      geoPendingKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}geo_pending_kind'],
      ),
      geoPendingDeadlineUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}geo_pending_deadline_utc'],
      ),
      geoLastFiredAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}geo_last_fired_at_utc'],
      ),
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at_utc'],
      )!,
    );
  }

  @override
  $ReminderEventRuntimeStatesTable createAlias(String alias) {
    return $ReminderEventRuntimeStatesTable(attachedDatabase, alias);
  }
}

class ReminderEventRuntimeStateRow extends DataClass
    implements Insertable<ReminderEventRuntimeStateRow> {
  /// Material journal entry owning the reminder rule.
  final String entryId;

  /// Last known: device is on target SSID (matches reminder).
  final bool? wifiOnTarget;

  /// `connect` | `disconnect` while grace window is open.
  final String? wifiPendingKind;
  final DateTime? wifiPendingDeadlineUtc;
  final DateTime? wifiLastFiredAtUtc;

  /// Last known: inside geofence circle.
  final bool? geoInside;

  /// `enter` | `exit` while debounce window is open.
  final String? geoPendingKind;
  final DateTime? geoPendingDeadlineUtc;
  final DateTime? geoLastFiredAtUtc;
  final DateTime updatedAtUtc;
  const ReminderEventRuntimeStateRow({
    required this.entryId,
    this.wifiOnTarget,
    this.wifiPendingKind,
    this.wifiPendingDeadlineUtc,
    this.wifiLastFiredAtUtc,
    this.geoInside,
    this.geoPendingKind,
    this.geoPendingDeadlineUtc,
    this.geoLastFiredAtUtc,
    required this.updatedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entry_id'] = Variable<String>(entryId);
    if (!nullToAbsent || wifiOnTarget != null) {
      map['wifi_on_target'] = Variable<bool>(wifiOnTarget);
    }
    if (!nullToAbsent || wifiPendingKind != null) {
      map['wifi_pending_kind'] = Variable<String>(wifiPendingKind);
    }
    if (!nullToAbsent || wifiPendingDeadlineUtc != null) {
      map['wifi_pending_deadline_utc'] = Variable<DateTime>(
        wifiPendingDeadlineUtc,
      );
    }
    if (!nullToAbsent || wifiLastFiredAtUtc != null) {
      map['wifi_last_fired_at_utc'] = Variable<DateTime>(wifiLastFiredAtUtc);
    }
    if (!nullToAbsent || geoInside != null) {
      map['geo_inside'] = Variable<bool>(geoInside);
    }
    if (!nullToAbsent || geoPendingKind != null) {
      map['geo_pending_kind'] = Variable<String>(geoPendingKind);
    }
    if (!nullToAbsent || geoPendingDeadlineUtc != null) {
      map['geo_pending_deadline_utc'] = Variable<DateTime>(
        geoPendingDeadlineUtc,
      );
    }
    if (!nullToAbsent || geoLastFiredAtUtc != null) {
      map['geo_last_fired_at_utc'] = Variable<DateTime>(geoLastFiredAtUtc);
    }
    map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc);
    return map;
  }

  ReminderEventRuntimeStatesCompanion toCompanion(bool nullToAbsent) {
    return ReminderEventRuntimeStatesCompanion(
      entryId: Value(entryId),
      wifiOnTarget: wifiOnTarget == null && nullToAbsent
          ? const Value.absent()
          : Value(wifiOnTarget),
      wifiPendingKind: wifiPendingKind == null && nullToAbsent
          ? const Value.absent()
          : Value(wifiPendingKind),
      wifiPendingDeadlineUtc: wifiPendingDeadlineUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(wifiPendingDeadlineUtc),
      wifiLastFiredAtUtc: wifiLastFiredAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(wifiLastFiredAtUtc),
      geoInside: geoInside == null && nullToAbsent
          ? const Value.absent()
          : Value(geoInside),
      geoPendingKind: geoPendingKind == null && nullToAbsent
          ? const Value.absent()
          : Value(geoPendingKind),
      geoPendingDeadlineUtc: geoPendingDeadlineUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(geoPendingDeadlineUtc),
      geoLastFiredAtUtc: geoLastFiredAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(geoLastFiredAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
    );
  }

  factory ReminderEventRuntimeStateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderEventRuntimeStateRow(
      entryId: serializer.fromJson<String>(json['entryId']),
      wifiOnTarget: serializer.fromJson<bool?>(json['wifiOnTarget']),
      wifiPendingKind: serializer.fromJson<String?>(json['wifiPendingKind']),
      wifiPendingDeadlineUtc: serializer.fromJson<DateTime?>(
        json['wifiPendingDeadlineUtc'],
      ),
      wifiLastFiredAtUtc: serializer.fromJson<DateTime?>(
        json['wifiLastFiredAtUtc'],
      ),
      geoInside: serializer.fromJson<bool?>(json['geoInside']),
      geoPendingKind: serializer.fromJson<String?>(json['geoPendingKind']),
      geoPendingDeadlineUtc: serializer.fromJson<DateTime?>(
        json['geoPendingDeadlineUtc'],
      ),
      geoLastFiredAtUtc: serializer.fromJson<DateTime?>(
        json['geoLastFiredAtUtc'],
      ),
      updatedAtUtc: serializer.fromJson<DateTime>(json['updatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entryId': serializer.toJson<String>(entryId),
      'wifiOnTarget': serializer.toJson<bool?>(wifiOnTarget),
      'wifiPendingKind': serializer.toJson<String?>(wifiPendingKind),
      'wifiPendingDeadlineUtc': serializer.toJson<DateTime?>(
        wifiPendingDeadlineUtc,
      ),
      'wifiLastFiredAtUtc': serializer.toJson<DateTime?>(wifiLastFiredAtUtc),
      'geoInside': serializer.toJson<bool?>(geoInside),
      'geoPendingKind': serializer.toJson<String?>(geoPendingKind),
      'geoPendingDeadlineUtc': serializer.toJson<DateTime?>(
        geoPendingDeadlineUtc,
      ),
      'geoLastFiredAtUtc': serializer.toJson<DateTime?>(geoLastFiredAtUtc),
      'updatedAtUtc': serializer.toJson<DateTime>(updatedAtUtc),
    };
  }

  ReminderEventRuntimeStateRow copyWith({
    String? entryId,
    Value<bool?> wifiOnTarget = const Value.absent(),
    Value<String?> wifiPendingKind = const Value.absent(),
    Value<DateTime?> wifiPendingDeadlineUtc = const Value.absent(),
    Value<DateTime?> wifiLastFiredAtUtc = const Value.absent(),
    Value<bool?> geoInside = const Value.absent(),
    Value<String?> geoPendingKind = const Value.absent(),
    Value<DateTime?> geoPendingDeadlineUtc = const Value.absent(),
    Value<DateTime?> geoLastFiredAtUtc = const Value.absent(),
    DateTime? updatedAtUtc,
  }) => ReminderEventRuntimeStateRow(
    entryId: entryId ?? this.entryId,
    wifiOnTarget: wifiOnTarget.present ? wifiOnTarget.value : this.wifiOnTarget,
    wifiPendingKind: wifiPendingKind.present
        ? wifiPendingKind.value
        : this.wifiPendingKind,
    wifiPendingDeadlineUtc: wifiPendingDeadlineUtc.present
        ? wifiPendingDeadlineUtc.value
        : this.wifiPendingDeadlineUtc,
    wifiLastFiredAtUtc: wifiLastFiredAtUtc.present
        ? wifiLastFiredAtUtc.value
        : this.wifiLastFiredAtUtc,
    geoInside: geoInside.present ? geoInside.value : this.geoInside,
    geoPendingKind: geoPendingKind.present
        ? geoPendingKind.value
        : this.geoPendingKind,
    geoPendingDeadlineUtc: geoPendingDeadlineUtc.present
        ? geoPendingDeadlineUtc.value
        : this.geoPendingDeadlineUtc,
    geoLastFiredAtUtc: geoLastFiredAtUtc.present
        ? geoLastFiredAtUtc.value
        : this.geoLastFiredAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
  );
  ReminderEventRuntimeStateRow copyWithCompanion(
    ReminderEventRuntimeStatesCompanion data,
  ) {
    return ReminderEventRuntimeStateRow(
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      wifiOnTarget: data.wifiOnTarget.present
          ? data.wifiOnTarget.value
          : this.wifiOnTarget,
      wifiPendingKind: data.wifiPendingKind.present
          ? data.wifiPendingKind.value
          : this.wifiPendingKind,
      wifiPendingDeadlineUtc: data.wifiPendingDeadlineUtc.present
          ? data.wifiPendingDeadlineUtc.value
          : this.wifiPendingDeadlineUtc,
      wifiLastFiredAtUtc: data.wifiLastFiredAtUtc.present
          ? data.wifiLastFiredAtUtc.value
          : this.wifiLastFiredAtUtc,
      geoInside: data.geoInside.present ? data.geoInside.value : this.geoInside,
      geoPendingKind: data.geoPendingKind.present
          ? data.geoPendingKind.value
          : this.geoPendingKind,
      geoPendingDeadlineUtc: data.geoPendingDeadlineUtc.present
          ? data.geoPendingDeadlineUtc.value
          : this.geoPendingDeadlineUtc,
      geoLastFiredAtUtc: data.geoLastFiredAtUtc.present
          ? data.geoLastFiredAtUtc.value
          : this.geoLastFiredAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderEventRuntimeStateRow(')
          ..write('entryId: $entryId, ')
          ..write('wifiOnTarget: $wifiOnTarget, ')
          ..write('wifiPendingKind: $wifiPendingKind, ')
          ..write('wifiPendingDeadlineUtc: $wifiPendingDeadlineUtc, ')
          ..write('wifiLastFiredAtUtc: $wifiLastFiredAtUtc, ')
          ..write('geoInside: $geoInside, ')
          ..write('geoPendingKind: $geoPendingKind, ')
          ..write('geoPendingDeadlineUtc: $geoPendingDeadlineUtc, ')
          ..write('geoLastFiredAtUtc: $geoLastFiredAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    entryId,
    wifiOnTarget,
    wifiPendingKind,
    wifiPendingDeadlineUtc,
    wifiLastFiredAtUtc,
    geoInside,
    geoPendingKind,
    geoPendingDeadlineUtc,
    geoLastFiredAtUtc,
    updatedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderEventRuntimeStateRow &&
          other.entryId == this.entryId &&
          other.wifiOnTarget == this.wifiOnTarget &&
          other.wifiPendingKind == this.wifiPendingKind &&
          other.wifiPendingDeadlineUtc == this.wifiPendingDeadlineUtc &&
          other.wifiLastFiredAtUtc == this.wifiLastFiredAtUtc &&
          other.geoInside == this.geoInside &&
          other.geoPendingKind == this.geoPendingKind &&
          other.geoPendingDeadlineUtc == this.geoPendingDeadlineUtc &&
          other.geoLastFiredAtUtc == this.geoLastFiredAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc);
}

class ReminderEventRuntimeStatesCompanion
    extends UpdateCompanion<ReminderEventRuntimeStateRow> {
  final Value<String> entryId;
  final Value<bool?> wifiOnTarget;
  final Value<String?> wifiPendingKind;
  final Value<DateTime?> wifiPendingDeadlineUtc;
  final Value<DateTime?> wifiLastFiredAtUtc;
  final Value<bool?> geoInside;
  final Value<String?> geoPendingKind;
  final Value<DateTime?> geoPendingDeadlineUtc;
  final Value<DateTime?> geoLastFiredAtUtc;
  final Value<DateTime> updatedAtUtc;
  final Value<int> rowid;
  const ReminderEventRuntimeStatesCompanion({
    this.entryId = const Value.absent(),
    this.wifiOnTarget = const Value.absent(),
    this.wifiPendingKind = const Value.absent(),
    this.wifiPendingDeadlineUtc = const Value.absent(),
    this.wifiLastFiredAtUtc = const Value.absent(),
    this.geoInside = const Value.absent(),
    this.geoPendingKind = const Value.absent(),
    this.geoPendingDeadlineUtc = const Value.absent(),
    this.geoLastFiredAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReminderEventRuntimeStatesCompanion.insert({
    required String entryId,
    this.wifiOnTarget = const Value.absent(),
    this.wifiPendingKind = const Value.absent(),
    this.wifiPendingDeadlineUtc = const Value.absent(),
    this.wifiLastFiredAtUtc = const Value.absent(),
    this.geoInside = const Value.absent(),
    this.geoPendingKind = const Value.absent(),
    this.geoPendingDeadlineUtc = const Value.absent(),
    this.geoLastFiredAtUtc = const Value.absent(),
    required DateTime updatedAtUtc,
    this.rowid = const Value.absent(),
  }) : entryId = Value(entryId),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<ReminderEventRuntimeStateRow> custom({
    Expression<String>? entryId,
    Expression<bool>? wifiOnTarget,
    Expression<String>? wifiPendingKind,
    Expression<DateTime>? wifiPendingDeadlineUtc,
    Expression<DateTime>? wifiLastFiredAtUtc,
    Expression<bool>? geoInside,
    Expression<String>? geoPendingKind,
    Expression<DateTime>? geoPendingDeadlineUtc,
    Expression<DateTime>? geoLastFiredAtUtc,
    Expression<DateTime>? updatedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entryId != null) 'entry_id': entryId,
      if (wifiOnTarget != null) 'wifi_on_target': wifiOnTarget,
      if (wifiPendingKind != null) 'wifi_pending_kind': wifiPendingKind,
      if (wifiPendingDeadlineUtc != null)
        'wifi_pending_deadline_utc': wifiPendingDeadlineUtc,
      if (wifiLastFiredAtUtc != null)
        'wifi_last_fired_at_utc': wifiLastFiredAtUtc,
      if (geoInside != null) 'geo_inside': geoInside,
      if (geoPendingKind != null) 'geo_pending_kind': geoPendingKind,
      if (geoPendingDeadlineUtc != null)
        'geo_pending_deadline_utc': geoPendingDeadlineUtc,
      if (geoLastFiredAtUtc != null) 'geo_last_fired_at_utc': geoLastFiredAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReminderEventRuntimeStatesCompanion copyWith({
    Value<String>? entryId,
    Value<bool?>? wifiOnTarget,
    Value<String?>? wifiPendingKind,
    Value<DateTime?>? wifiPendingDeadlineUtc,
    Value<DateTime?>? wifiLastFiredAtUtc,
    Value<bool?>? geoInside,
    Value<String?>? geoPendingKind,
    Value<DateTime?>? geoPendingDeadlineUtc,
    Value<DateTime?>? geoLastFiredAtUtc,
    Value<DateTime>? updatedAtUtc,
    Value<int>? rowid,
  }) {
    return ReminderEventRuntimeStatesCompanion(
      entryId: entryId ?? this.entryId,
      wifiOnTarget: wifiOnTarget ?? this.wifiOnTarget,
      wifiPendingKind: wifiPendingKind ?? this.wifiPendingKind,
      wifiPendingDeadlineUtc:
          wifiPendingDeadlineUtc ?? this.wifiPendingDeadlineUtc,
      wifiLastFiredAtUtc: wifiLastFiredAtUtc ?? this.wifiLastFiredAtUtc,
      geoInside: geoInside ?? this.geoInside,
      geoPendingKind: geoPendingKind ?? this.geoPendingKind,
      geoPendingDeadlineUtc:
          geoPendingDeadlineUtc ?? this.geoPendingDeadlineUtc,
      geoLastFiredAtUtc: geoLastFiredAtUtc ?? this.geoLastFiredAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (wifiOnTarget.present) {
      map['wifi_on_target'] = Variable<bool>(wifiOnTarget.value);
    }
    if (wifiPendingKind.present) {
      map['wifi_pending_kind'] = Variable<String>(wifiPendingKind.value);
    }
    if (wifiPendingDeadlineUtc.present) {
      map['wifi_pending_deadline_utc'] = Variable<DateTime>(
        wifiPendingDeadlineUtc.value,
      );
    }
    if (wifiLastFiredAtUtc.present) {
      map['wifi_last_fired_at_utc'] = Variable<DateTime>(
        wifiLastFiredAtUtc.value,
      );
    }
    if (geoInside.present) {
      map['geo_inside'] = Variable<bool>(geoInside.value);
    }
    if (geoPendingKind.present) {
      map['geo_pending_kind'] = Variable<String>(geoPendingKind.value);
    }
    if (geoPendingDeadlineUtc.present) {
      map['geo_pending_deadline_utc'] = Variable<DateTime>(
        geoPendingDeadlineUtc.value,
      );
    }
    if (geoLastFiredAtUtc.present) {
      map['geo_last_fired_at_utc'] = Variable<DateTime>(
        geoLastFiredAtUtc.value,
      );
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderEventRuntimeStatesCompanion(')
          ..write('entryId: $entryId, ')
          ..write('wifiOnTarget: $wifiOnTarget, ')
          ..write('wifiPendingKind: $wifiPendingKind, ')
          ..write('wifiPendingDeadlineUtc: $wifiPendingDeadlineUtc, ')
          ..write('wifiLastFiredAtUtc: $wifiLastFiredAtUtc, ')
          ..write('geoInside: $geoInside, ')
          ..write('geoPendingKind: $geoPendingKind, ')
          ..write('geoPendingDeadlineUtc: $geoPendingDeadlineUtc, ')
          ..write('geoLastFiredAtUtc: $geoLastFiredAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReminderEngineMetadataTableTable extends ReminderEngineMetadataTable
    with
        TableInfo<
          $ReminderEngineMetadataTableTable,
          ReminderEngineMetadataRow
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderEngineMetadataTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastAndroidBootRescheduleUtcMeta =
      const VerificationMeta('lastAndroidBootRescheduleUtc');
  @override
  late final GeneratedColumn<DateTime> lastAndroidBootRescheduleUtc =
      GeneratedColumn<DateTime>(
        'last_android_boot_reschedule_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lastForegroundRecoveryUtcMeta =
      const VerificationMeta('lastForegroundRecoveryUtc');
  @override
  late final GeneratedColumn<DateTime> lastForegroundRecoveryUtc =
      GeneratedColumn<DateTime>(
        'last_foreground_recovery_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _monitoringGapDetectedMeta =
      const VerificationMeta('monitoringGapDetected');
  @override
  late final GeneratedColumn<bool> monitoringGapDetected =
      GeneratedColumn<bool>(
        'monitoring_gap_detected',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("monitoring_gap_detected" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _monitoringGapNoteRuMeta =
      const VerificationMeta('monitoringGapNoteRu');
  @override
  late final GeneratedColumn<String> monitoringGapNoteRu =
      GeneratedColumn<String>(
        'monitoring_gap_note_ru',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _nativeGeofenceSlotsRegisteredMeta =
      const VerificationMeta('nativeGeofenceSlotsRegistered');
  @override
  late final GeneratedColumn<int> nativeGeofenceSlotsRegistered =
      GeneratedColumn<int>(
        'native_geofence_slots_registered',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _lastLifecycleRecoveryReasonMeta =
      const VerificationMeta('lastLifecycleRecoveryReason');
  @override
  late final GeneratedColumn<String> lastLifecycleRecoveryReason =
      GeneratedColumn<String>(
        'last_lifecycle_recovery_reason',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    lastAndroidBootRescheduleUtc,
    lastForegroundRecoveryUtc,
    monitoringGapDetected,
    monitoringGapNoteRu,
    nativeGeofenceSlotsRegistered,
    lastLifecycleRecoveryReason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_engine_metadata_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderEngineMetadataRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('last_android_boot_reschedule_utc')) {
      context.handle(
        _lastAndroidBootRescheduleUtcMeta,
        lastAndroidBootRescheduleUtc.isAcceptableOrUnknown(
          data['last_android_boot_reschedule_utc']!,
          _lastAndroidBootRescheduleUtcMeta,
        ),
      );
    }
    if (data.containsKey('last_foreground_recovery_utc')) {
      context.handle(
        _lastForegroundRecoveryUtcMeta,
        lastForegroundRecoveryUtc.isAcceptableOrUnknown(
          data['last_foreground_recovery_utc']!,
          _lastForegroundRecoveryUtcMeta,
        ),
      );
    }
    if (data.containsKey('monitoring_gap_detected')) {
      context.handle(
        _monitoringGapDetectedMeta,
        monitoringGapDetected.isAcceptableOrUnknown(
          data['monitoring_gap_detected']!,
          _monitoringGapDetectedMeta,
        ),
      );
    }
    if (data.containsKey('monitoring_gap_note_ru')) {
      context.handle(
        _monitoringGapNoteRuMeta,
        monitoringGapNoteRu.isAcceptableOrUnknown(
          data['monitoring_gap_note_ru']!,
          _monitoringGapNoteRuMeta,
        ),
      );
    }
    if (data.containsKey('native_geofence_slots_registered')) {
      context.handle(
        _nativeGeofenceSlotsRegisteredMeta,
        nativeGeofenceSlotsRegistered.isAcceptableOrUnknown(
          data['native_geofence_slots_registered']!,
          _nativeGeofenceSlotsRegisteredMeta,
        ),
      );
    }
    if (data.containsKey('last_lifecycle_recovery_reason')) {
      context.handle(
        _lastLifecycleRecoveryReasonMeta,
        lastLifecycleRecoveryReason.isAcceptableOrUnknown(
          data['last_lifecycle_recovery_reason']!,
          _lastLifecycleRecoveryReasonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReminderEngineMetadataRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderEngineMetadataRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      lastAndroidBootRescheduleUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_android_boot_reschedule_utc'],
      ),
      lastForegroundRecoveryUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_foreground_recovery_utc'],
      ),
      monitoringGapDetected: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}monitoring_gap_detected'],
      )!,
      monitoringGapNoteRu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}monitoring_gap_note_ru'],
      ),
      nativeGeofenceSlotsRegistered: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}native_geofence_slots_registered'],
      )!,
      lastLifecycleRecoveryReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_lifecycle_recovery_reason'],
      ),
    );
  }

  @override
  $ReminderEngineMetadataTableTable createAlias(String alias) {
    return $ReminderEngineMetadataTableTable(attachedDatabase, alias);
  }
}

class ReminderEngineMetadataRow extends DataClass
    implements Insertable<ReminderEngineMetadataRow> {
  final String id;
  final DateTime? lastAndroidBootRescheduleUtc;
  final DateTime? lastForegroundRecoveryUtc;
  final bool monitoringGapDetected;
  final String? monitoringGapNoteRu;
  final int nativeGeofenceSlotsRegistered;
  final String? lastLifecycleRecoveryReason;
  const ReminderEngineMetadataRow({
    required this.id,
    this.lastAndroidBootRescheduleUtc,
    this.lastForegroundRecoveryUtc,
    required this.monitoringGapDetected,
    this.monitoringGapNoteRu,
    required this.nativeGeofenceSlotsRegistered,
    this.lastLifecycleRecoveryReason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || lastAndroidBootRescheduleUtc != null) {
      map['last_android_boot_reschedule_utc'] = Variable<DateTime>(
        lastAndroidBootRescheduleUtc,
      );
    }
    if (!nullToAbsent || lastForegroundRecoveryUtc != null) {
      map['last_foreground_recovery_utc'] = Variable<DateTime>(
        lastForegroundRecoveryUtc,
      );
    }
    map['monitoring_gap_detected'] = Variable<bool>(monitoringGapDetected);
    if (!nullToAbsent || monitoringGapNoteRu != null) {
      map['monitoring_gap_note_ru'] = Variable<String>(monitoringGapNoteRu);
    }
    map['native_geofence_slots_registered'] = Variable<int>(
      nativeGeofenceSlotsRegistered,
    );
    if (!nullToAbsent || lastLifecycleRecoveryReason != null) {
      map['last_lifecycle_recovery_reason'] = Variable<String>(
        lastLifecycleRecoveryReason,
      );
    }
    return map;
  }

  ReminderEngineMetadataTableCompanion toCompanion(bool nullToAbsent) {
    return ReminderEngineMetadataTableCompanion(
      id: Value(id),
      lastAndroidBootRescheduleUtc:
          lastAndroidBootRescheduleUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(lastAndroidBootRescheduleUtc),
      lastForegroundRecoveryUtc:
          lastForegroundRecoveryUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(lastForegroundRecoveryUtc),
      monitoringGapDetected: Value(monitoringGapDetected),
      monitoringGapNoteRu: monitoringGapNoteRu == null && nullToAbsent
          ? const Value.absent()
          : Value(monitoringGapNoteRu),
      nativeGeofenceSlotsRegistered: Value(nativeGeofenceSlotsRegistered),
      lastLifecycleRecoveryReason:
          lastLifecycleRecoveryReason == null && nullToAbsent
          ? const Value.absent()
          : Value(lastLifecycleRecoveryReason),
    );
  }

  factory ReminderEngineMetadataRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderEngineMetadataRow(
      id: serializer.fromJson<String>(json['id']),
      lastAndroidBootRescheduleUtc: serializer.fromJson<DateTime?>(
        json['lastAndroidBootRescheduleUtc'],
      ),
      lastForegroundRecoveryUtc: serializer.fromJson<DateTime?>(
        json['lastForegroundRecoveryUtc'],
      ),
      monitoringGapDetected: serializer.fromJson<bool>(
        json['monitoringGapDetected'],
      ),
      monitoringGapNoteRu: serializer.fromJson<String?>(
        json['monitoringGapNoteRu'],
      ),
      nativeGeofenceSlotsRegistered: serializer.fromJson<int>(
        json['nativeGeofenceSlotsRegistered'],
      ),
      lastLifecycleRecoveryReason: serializer.fromJson<String?>(
        json['lastLifecycleRecoveryReason'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'lastAndroidBootRescheduleUtc': serializer.toJson<DateTime?>(
        lastAndroidBootRescheduleUtc,
      ),
      'lastForegroundRecoveryUtc': serializer.toJson<DateTime?>(
        lastForegroundRecoveryUtc,
      ),
      'monitoringGapDetected': serializer.toJson<bool>(monitoringGapDetected),
      'monitoringGapNoteRu': serializer.toJson<String?>(monitoringGapNoteRu),
      'nativeGeofenceSlotsRegistered': serializer.toJson<int>(
        nativeGeofenceSlotsRegistered,
      ),
      'lastLifecycleRecoveryReason': serializer.toJson<String?>(
        lastLifecycleRecoveryReason,
      ),
    };
  }

  ReminderEngineMetadataRow copyWith({
    String? id,
    Value<DateTime?> lastAndroidBootRescheduleUtc = const Value.absent(),
    Value<DateTime?> lastForegroundRecoveryUtc = const Value.absent(),
    bool? monitoringGapDetected,
    Value<String?> monitoringGapNoteRu = const Value.absent(),
    int? nativeGeofenceSlotsRegistered,
    Value<String?> lastLifecycleRecoveryReason = const Value.absent(),
  }) => ReminderEngineMetadataRow(
    id: id ?? this.id,
    lastAndroidBootRescheduleUtc: lastAndroidBootRescheduleUtc.present
        ? lastAndroidBootRescheduleUtc.value
        : this.lastAndroidBootRescheduleUtc,
    lastForegroundRecoveryUtc: lastForegroundRecoveryUtc.present
        ? lastForegroundRecoveryUtc.value
        : this.lastForegroundRecoveryUtc,
    monitoringGapDetected: monitoringGapDetected ?? this.monitoringGapDetected,
    monitoringGapNoteRu: monitoringGapNoteRu.present
        ? monitoringGapNoteRu.value
        : this.monitoringGapNoteRu,
    nativeGeofenceSlotsRegistered:
        nativeGeofenceSlotsRegistered ?? this.nativeGeofenceSlotsRegistered,
    lastLifecycleRecoveryReason: lastLifecycleRecoveryReason.present
        ? lastLifecycleRecoveryReason.value
        : this.lastLifecycleRecoveryReason,
  );
  ReminderEngineMetadataRow copyWithCompanion(
    ReminderEngineMetadataTableCompanion data,
  ) {
    return ReminderEngineMetadataRow(
      id: data.id.present ? data.id.value : this.id,
      lastAndroidBootRescheduleUtc: data.lastAndroidBootRescheduleUtc.present
          ? data.lastAndroidBootRescheduleUtc.value
          : this.lastAndroidBootRescheduleUtc,
      lastForegroundRecoveryUtc: data.lastForegroundRecoveryUtc.present
          ? data.lastForegroundRecoveryUtc.value
          : this.lastForegroundRecoveryUtc,
      monitoringGapDetected: data.monitoringGapDetected.present
          ? data.monitoringGapDetected.value
          : this.monitoringGapDetected,
      monitoringGapNoteRu: data.monitoringGapNoteRu.present
          ? data.monitoringGapNoteRu.value
          : this.monitoringGapNoteRu,
      nativeGeofenceSlotsRegistered: data.nativeGeofenceSlotsRegistered.present
          ? data.nativeGeofenceSlotsRegistered.value
          : this.nativeGeofenceSlotsRegistered,
      lastLifecycleRecoveryReason: data.lastLifecycleRecoveryReason.present
          ? data.lastLifecycleRecoveryReason.value
          : this.lastLifecycleRecoveryReason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderEngineMetadataRow(')
          ..write('id: $id, ')
          ..write(
            'lastAndroidBootRescheduleUtc: $lastAndroidBootRescheduleUtc, ',
          )
          ..write('lastForegroundRecoveryUtc: $lastForegroundRecoveryUtc, ')
          ..write('monitoringGapDetected: $monitoringGapDetected, ')
          ..write('monitoringGapNoteRu: $monitoringGapNoteRu, ')
          ..write(
            'nativeGeofenceSlotsRegistered: $nativeGeofenceSlotsRegistered, ',
          )
          ..write('lastLifecycleRecoveryReason: $lastLifecycleRecoveryReason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    lastAndroidBootRescheduleUtc,
    lastForegroundRecoveryUtc,
    monitoringGapDetected,
    monitoringGapNoteRu,
    nativeGeofenceSlotsRegistered,
    lastLifecycleRecoveryReason,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderEngineMetadataRow &&
          other.id == this.id &&
          other.lastAndroidBootRescheduleUtc ==
              this.lastAndroidBootRescheduleUtc &&
          other.lastForegroundRecoveryUtc == this.lastForegroundRecoveryUtc &&
          other.monitoringGapDetected == this.monitoringGapDetected &&
          other.monitoringGapNoteRu == this.monitoringGapNoteRu &&
          other.nativeGeofenceSlotsRegistered ==
              this.nativeGeofenceSlotsRegistered &&
          other.lastLifecycleRecoveryReason ==
              this.lastLifecycleRecoveryReason);
}

class ReminderEngineMetadataTableCompanion
    extends UpdateCompanion<ReminderEngineMetadataRow> {
  final Value<String> id;
  final Value<DateTime?> lastAndroidBootRescheduleUtc;
  final Value<DateTime?> lastForegroundRecoveryUtc;
  final Value<bool> monitoringGapDetected;
  final Value<String?> monitoringGapNoteRu;
  final Value<int> nativeGeofenceSlotsRegistered;
  final Value<String?> lastLifecycleRecoveryReason;
  final Value<int> rowid;
  const ReminderEngineMetadataTableCompanion({
    this.id = const Value.absent(),
    this.lastAndroidBootRescheduleUtc = const Value.absent(),
    this.lastForegroundRecoveryUtc = const Value.absent(),
    this.monitoringGapDetected = const Value.absent(),
    this.monitoringGapNoteRu = const Value.absent(),
    this.nativeGeofenceSlotsRegistered = const Value.absent(),
    this.lastLifecycleRecoveryReason = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReminderEngineMetadataTableCompanion.insert({
    required String id,
    this.lastAndroidBootRescheduleUtc = const Value.absent(),
    this.lastForegroundRecoveryUtc = const Value.absent(),
    this.monitoringGapDetected = const Value.absent(),
    this.monitoringGapNoteRu = const Value.absent(),
    this.nativeGeofenceSlotsRegistered = const Value.absent(),
    this.lastLifecycleRecoveryReason = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<ReminderEngineMetadataRow> custom({
    Expression<String>? id,
    Expression<DateTime>? lastAndroidBootRescheduleUtc,
    Expression<DateTime>? lastForegroundRecoveryUtc,
    Expression<bool>? monitoringGapDetected,
    Expression<String>? monitoringGapNoteRu,
    Expression<int>? nativeGeofenceSlotsRegistered,
    Expression<String>? lastLifecycleRecoveryReason,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lastAndroidBootRescheduleUtc != null)
        'last_android_boot_reschedule_utc': lastAndroidBootRescheduleUtc,
      if (lastForegroundRecoveryUtc != null)
        'last_foreground_recovery_utc': lastForegroundRecoveryUtc,
      if (monitoringGapDetected != null)
        'monitoring_gap_detected': monitoringGapDetected,
      if (monitoringGapNoteRu != null)
        'monitoring_gap_note_ru': monitoringGapNoteRu,
      if (nativeGeofenceSlotsRegistered != null)
        'native_geofence_slots_registered': nativeGeofenceSlotsRegistered,
      if (lastLifecycleRecoveryReason != null)
        'last_lifecycle_recovery_reason': lastLifecycleRecoveryReason,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReminderEngineMetadataTableCompanion copyWith({
    Value<String>? id,
    Value<DateTime?>? lastAndroidBootRescheduleUtc,
    Value<DateTime?>? lastForegroundRecoveryUtc,
    Value<bool>? monitoringGapDetected,
    Value<String?>? monitoringGapNoteRu,
    Value<int>? nativeGeofenceSlotsRegistered,
    Value<String?>? lastLifecycleRecoveryReason,
    Value<int>? rowid,
  }) {
    return ReminderEngineMetadataTableCompanion(
      id: id ?? this.id,
      lastAndroidBootRescheduleUtc:
          lastAndroidBootRescheduleUtc ?? this.lastAndroidBootRescheduleUtc,
      lastForegroundRecoveryUtc:
          lastForegroundRecoveryUtc ?? this.lastForegroundRecoveryUtc,
      monitoringGapDetected:
          monitoringGapDetected ?? this.monitoringGapDetected,
      monitoringGapNoteRu: monitoringGapNoteRu ?? this.monitoringGapNoteRu,
      nativeGeofenceSlotsRegistered:
          nativeGeofenceSlotsRegistered ?? this.nativeGeofenceSlotsRegistered,
      lastLifecycleRecoveryReason:
          lastLifecycleRecoveryReason ?? this.lastLifecycleRecoveryReason,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (lastAndroidBootRescheduleUtc.present) {
      map['last_android_boot_reschedule_utc'] = Variable<DateTime>(
        lastAndroidBootRescheduleUtc.value,
      );
    }
    if (lastForegroundRecoveryUtc.present) {
      map['last_foreground_recovery_utc'] = Variable<DateTime>(
        lastForegroundRecoveryUtc.value,
      );
    }
    if (monitoringGapDetected.present) {
      map['monitoring_gap_detected'] = Variable<bool>(
        monitoringGapDetected.value,
      );
    }
    if (monitoringGapNoteRu.present) {
      map['monitoring_gap_note_ru'] = Variable<String>(
        monitoringGapNoteRu.value,
      );
    }
    if (nativeGeofenceSlotsRegistered.present) {
      map['native_geofence_slots_registered'] = Variable<int>(
        nativeGeofenceSlotsRegistered.value,
      );
    }
    if (lastLifecycleRecoveryReason.present) {
      map['last_lifecycle_recovery_reason'] = Variable<String>(
        lastLifecycleRecoveryReason.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderEngineMetadataTableCompanion(')
          ..write('id: $id, ')
          ..write(
            'lastAndroidBootRescheduleUtc: $lastAndroidBootRescheduleUtc, ',
          )
          ..write('lastForegroundRecoveryUtc: $lastForegroundRecoveryUtc, ')
          ..write('monitoringGapDetected: $monitoringGapDetected, ')
          ..write('monitoringGapNoteRu: $monitoringGapNoteRu, ')
          ..write(
            'nativeGeofenceSlotsRegistered: $nativeGeofenceSlotsRegistered, ',
          )
          ..write('lastLifecycleRecoveryReason: $lastLifecycleRecoveryReason, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KnownWifiNetworksTable extends KnownWifiNetworks
    with TableInfo<$KnownWifiNetworksTable, KnownWifiNetworkRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KnownWifiNetworksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ssidMeta = const VerificationMeta('ssid');
  @override
  late final GeneratedColumn<String> ssid = GeneratedColumn<String>(
    'ssid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastUsedAtMeta = const VerificationMeta(
    'lastUsedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastUsedAt = GeneratedColumn<DateTime>(
    'last_used_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [ssid, lastUsedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'known_wifi_networks';
  @override
  VerificationContext validateIntegrity(
    Insertable<KnownWifiNetworkRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ssid')) {
      context.handle(
        _ssidMeta,
        ssid.isAcceptableOrUnknown(data['ssid']!, _ssidMeta),
      );
    } else if (isInserting) {
      context.missing(_ssidMeta);
    }
    if (data.containsKey('last_used_at')) {
      context.handle(
        _lastUsedAtMeta,
        lastUsedAt.isAcceptableOrUnknown(
          data['last_used_at']!,
          _lastUsedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastUsedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ssid};
  @override
  KnownWifiNetworkRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KnownWifiNetworkRow(
      ssid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ssid'],
      )!,
      lastUsedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_used_at'],
      )!,
    );
  }

  @override
  $KnownWifiNetworksTable createAlias(String alias) {
    return $KnownWifiNetworksTable(attachedDatabase, alias);
  }
}

class KnownWifiNetworkRow extends DataClass
    implements Insertable<KnownWifiNetworkRow> {
  final String ssid;
  final DateTime lastUsedAt;
  const KnownWifiNetworkRow({required this.ssid, required this.lastUsedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ssid'] = Variable<String>(ssid);
    map['last_used_at'] = Variable<DateTime>(lastUsedAt);
    return map;
  }

  KnownWifiNetworksCompanion toCompanion(bool nullToAbsent) {
    return KnownWifiNetworksCompanion(
      ssid: Value(ssid),
      lastUsedAt: Value(lastUsedAt),
    );
  }

  factory KnownWifiNetworkRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KnownWifiNetworkRow(
      ssid: serializer.fromJson<String>(json['ssid']),
      lastUsedAt: serializer.fromJson<DateTime>(json['lastUsedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ssid': serializer.toJson<String>(ssid),
      'lastUsedAt': serializer.toJson<DateTime>(lastUsedAt),
    };
  }

  KnownWifiNetworkRow copyWith({String? ssid, DateTime? lastUsedAt}) =>
      KnownWifiNetworkRow(
        ssid: ssid ?? this.ssid,
        lastUsedAt: lastUsedAt ?? this.lastUsedAt,
      );
  KnownWifiNetworkRow copyWithCompanion(KnownWifiNetworksCompanion data) {
    return KnownWifiNetworkRow(
      ssid: data.ssid.present ? data.ssid.value : this.ssid,
      lastUsedAt: data.lastUsedAt.present
          ? data.lastUsedAt.value
          : this.lastUsedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KnownWifiNetworkRow(')
          ..write('ssid: $ssid, ')
          ..write('lastUsedAt: $lastUsedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ssid, lastUsedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KnownWifiNetworkRow &&
          other.ssid == this.ssid &&
          other.lastUsedAt == this.lastUsedAt);
}

class KnownWifiNetworksCompanion extends UpdateCompanion<KnownWifiNetworkRow> {
  final Value<String> ssid;
  final Value<DateTime> lastUsedAt;
  final Value<int> rowid;
  const KnownWifiNetworksCompanion({
    this.ssid = const Value.absent(),
    this.lastUsedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KnownWifiNetworksCompanion.insert({
    required String ssid,
    required DateTime lastUsedAt,
    this.rowid = const Value.absent(),
  }) : ssid = Value(ssid),
       lastUsedAt = Value(lastUsedAt);
  static Insertable<KnownWifiNetworkRow> custom({
    Expression<String>? ssid,
    Expression<DateTime>? lastUsedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (ssid != null) 'ssid': ssid,
      if (lastUsedAt != null) 'last_used_at': lastUsedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KnownWifiNetworksCompanion copyWith({
    Value<String>? ssid,
    Value<DateTime>? lastUsedAt,
    Value<int>? rowid,
  }) {
    return KnownWifiNetworksCompanion(
      ssid: ssid ?? this.ssid,
      lastUsedAt: lastUsedAt ?? this.lastUsedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ssid.present) {
      map['ssid'] = Variable<String>(ssid.value);
    }
    if (lastUsedAt.present) {
      map['last_used_at'] = Variable<DateTime>(lastUsedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KnownWifiNetworksCompanion(')
          ..write('ssid: $ssid, ')
          ..write('lastUsedAt: $lastUsedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecurrenceRulesTable extends RecurrenceRules
    with TableInfo<$RecurrenceRulesTable, RecurrenceRuleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecurrenceRulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _templateEntryIdMeta = const VerificationMeta(
    'templateEntryId',
  );
  @override
  late final GeneratedColumn<String> templateEntryId = GeneratedColumn<String>(
    'template_entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES journal_entries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<int> frequency = GeneratedColumn<int>(
    'frequency',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intervalMeta = const VerificationMeta(
    'interval',
  );
  @override
  late final GeneratedColumn<int> interval = GeneratedColumn<int>(
    'interval',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _byWeekdayMaskMeta = const VerificationMeta(
    'byWeekdayMask',
  );
  @override
  late final GeneratedColumn<int> byWeekdayMask = GeneratedColumn<int>(
    'by_weekday_mask',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _monthDayMeta = const VerificationMeta(
    'monthDay',
  );
  @override
  late final GeneratedColumn<int> monthDay = GeneratedColumn<int>(
    'month_day',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endAfterCountMeta = const VerificationMeta(
    'endAfterCount',
  );
  @override
  late final GeneratedColumn<int> endAfterCount = GeneratedColumn<int>(
    'end_after_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endOnDateMeta = const VerificationMeta(
    'endOnDate',
  );
  @override
  late final GeneratedColumn<DateTime> endOnDate = GeneratedColumn<DateTime>(
    'end_on_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _extraJsonMeta = const VerificationMeta(
    'extraJson',
  );
  @override
  late final GeneratedColumn<String> extraJson = GeneratedColumn<String>(
    'extra_json',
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    templateEntryId,
    frequency,
    interval,
    byWeekdayMask,
    monthDay,
    endAfterCount,
    endOnDate,
    extraJson,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recurrence_rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecurrenceRuleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('template_entry_id')) {
      context.handle(
        _templateEntryIdMeta,
        templateEntryId.isAcceptableOrUnknown(
          data['template_entry_id']!,
          _templateEntryIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_templateEntryIdMeta);
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    } else if (isInserting) {
      context.missing(_frequencyMeta);
    }
    if (data.containsKey('interval')) {
      context.handle(
        _intervalMeta,
        interval.isAcceptableOrUnknown(data['interval']!, _intervalMeta),
      );
    }
    if (data.containsKey('by_weekday_mask')) {
      context.handle(
        _byWeekdayMaskMeta,
        byWeekdayMask.isAcceptableOrUnknown(
          data['by_weekday_mask']!,
          _byWeekdayMaskMeta,
        ),
      );
    }
    if (data.containsKey('month_day')) {
      context.handle(
        _monthDayMeta,
        monthDay.isAcceptableOrUnknown(data['month_day']!, _monthDayMeta),
      );
    }
    if (data.containsKey('end_after_count')) {
      context.handle(
        _endAfterCountMeta,
        endAfterCount.isAcceptableOrUnknown(
          data['end_after_count']!,
          _endAfterCountMeta,
        ),
      );
    }
    if (data.containsKey('end_on_date')) {
      context.handle(
        _endOnDateMeta,
        endOnDate.isAcceptableOrUnknown(data['end_on_date']!, _endOnDateMeta),
      );
    }
    if (data.containsKey('extra_json')) {
      context.handle(
        _extraJsonMeta,
        extraJson.isAcceptableOrUnknown(data['extra_json']!, _extraJsonMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecurrenceRuleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecurrenceRuleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      templateEntryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_entry_id'],
      )!,
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}frequency'],
      )!,
      interval: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval'],
      )!,
      byWeekdayMask: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}by_weekday_mask'],
      ),
      monthDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month_day'],
      ),
      endAfterCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_after_count'],
      ),
      endOnDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_on_date'],
      ),
      extraJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extra_json'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $RecurrenceRulesTable createAlias(String alias) {
    return $RecurrenceRulesTable(attachedDatabase, alias);
  }
}

class RecurrenceRuleRow extends DataClass
    implements Insertable<RecurrenceRuleRow> {
  final String id;
  final String templateEntryId;
  final int frequency;
  final int interval;
  final int? byWeekdayMask;
  final int? monthDay;
  final int? endAfterCount;
  final DateTime? endOnDate;
  final String? extraJson;
  final DateTime createdAt;
  final DateTime updatedAt;
  const RecurrenceRuleRow({
    required this.id,
    required this.templateEntryId,
    required this.frequency,
    required this.interval,
    this.byWeekdayMask,
    this.monthDay,
    this.endAfterCount,
    this.endOnDate,
    this.extraJson,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['template_entry_id'] = Variable<String>(templateEntryId);
    map['frequency'] = Variable<int>(frequency);
    map['interval'] = Variable<int>(interval);
    if (!nullToAbsent || byWeekdayMask != null) {
      map['by_weekday_mask'] = Variable<int>(byWeekdayMask);
    }
    if (!nullToAbsent || monthDay != null) {
      map['month_day'] = Variable<int>(monthDay);
    }
    if (!nullToAbsent || endAfterCount != null) {
      map['end_after_count'] = Variable<int>(endAfterCount);
    }
    if (!nullToAbsent || endOnDate != null) {
      map['end_on_date'] = Variable<DateTime>(endOnDate);
    }
    if (!nullToAbsent || extraJson != null) {
      map['extra_json'] = Variable<String>(extraJson);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  RecurrenceRulesCompanion toCompanion(bool nullToAbsent) {
    return RecurrenceRulesCompanion(
      id: Value(id),
      templateEntryId: Value(templateEntryId),
      frequency: Value(frequency),
      interval: Value(interval),
      byWeekdayMask: byWeekdayMask == null && nullToAbsent
          ? const Value.absent()
          : Value(byWeekdayMask),
      monthDay: monthDay == null && nullToAbsent
          ? const Value.absent()
          : Value(monthDay),
      endAfterCount: endAfterCount == null && nullToAbsent
          ? const Value.absent()
          : Value(endAfterCount),
      endOnDate: endOnDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endOnDate),
      extraJson: extraJson == null && nullToAbsent
          ? const Value.absent()
          : Value(extraJson),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory RecurrenceRuleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecurrenceRuleRow(
      id: serializer.fromJson<String>(json['id']),
      templateEntryId: serializer.fromJson<String>(json['templateEntryId']),
      frequency: serializer.fromJson<int>(json['frequency']),
      interval: serializer.fromJson<int>(json['interval']),
      byWeekdayMask: serializer.fromJson<int?>(json['byWeekdayMask']),
      monthDay: serializer.fromJson<int?>(json['monthDay']),
      endAfterCount: serializer.fromJson<int?>(json['endAfterCount']),
      endOnDate: serializer.fromJson<DateTime?>(json['endOnDate']),
      extraJson: serializer.fromJson<String?>(json['extraJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'templateEntryId': serializer.toJson<String>(templateEntryId),
      'frequency': serializer.toJson<int>(frequency),
      'interval': serializer.toJson<int>(interval),
      'byWeekdayMask': serializer.toJson<int?>(byWeekdayMask),
      'monthDay': serializer.toJson<int?>(monthDay),
      'endAfterCount': serializer.toJson<int?>(endAfterCount),
      'endOnDate': serializer.toJson<DateTime?>(endOnDate),
      'extraJson': serializer.toJson<String?>(extraJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  RecurrenceRuleRow copyWith({
    String? id,
    String? templateEntryId,
    int? frequency,
    int? interval,
    Value<int?> byWeekdayMask = const Value.absent(),
    Value<int?> monthDay = const Value.absent(),
    Value<int?> endAfterCount = const Value.absent(),
    Value<DateTime?> endOnDate = const Value.absent(),
    Value<String?> extraJson = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => RecurrenceRuleRow(
    id: id ?? this.id,
    templateEntryId: templateEntryId ?? this.templateEntryId,
    frequency: frequency ?? this.frequency,
    interval: interval ?? this.interval,
    byWeekdayMask: byWeekdayMask.present
        ? byWeekdayMask.value
        : this.byWeekdayMask,
    monthDay: monthDay.present ? monthDay.value : this.monthDay,
    endAfterCount: endAfterCount.present
        ? endAfterCount.value
        : this.endAfterCount,
    endOnDate: endOnDate.present ? endOnDate.value : this.endOnDate,
    extraJson: extraJson.present ? extraJson.value : this.extraJson,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  RecurrenceRuleRow copyWithCompanion(RecurrenceRulesCompanion data) {
    return RecurrenceRuleRow(
      id: data.id.present ? data.id.value : this.id,
      templateEntryId: data.templateEntryId.present
          ? data.templateEntryId.value
          : this.templateEntryId,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      interval: data.interval.present ? data.interval.value : this.interval,
      byWeekdayMask: data.byWeekdayMask.present
          ? data.byWeekdayMask.value
          : this.byWeekdayMask,
      monthDay: data.monthDay.present ? data.monthDay.value : this.monthDay,
      endAfterCount: data.endAfterCount.present
          ? data.endAfterCount.value
          : this.endAfterCount,
      endOnDate: data.endOnDate.present ? data.endOnDate.value : this.endOnDate,
      extraJson: data.extraJson.present ? data.extraJson.value : this.extraJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecurrenceRuleRow(')
          ..write('id: $id, ')
          ..write('templateEntryId: $templateEntryId, ')
          ..write('frequency: $frequency, ')
          ..write('interval: $interval, ')
          ..write('byWeekdayMask: $byWeekdayMask, ')
          ..write('monthDay: $monthDay, ')
          ..write('endAfterCount: $endAfterCount, ')
          ..write('endOnDate: $endOnDate, ')
          ..write('extraJson: $extraJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    templateEntryId,
    frequency,
    interval,
    byWeekdayMask,
    monthDay,
    endAfterCount,
    endOnDate,
    extraJson,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecurrenceRuleRow &&
          other.id == this.id &&
          other.templateEntryId == this.templateEntryId &&
          other.frequency == this.frequency &&
          other.interval == this.interval &&
          other.byWeekdayMask == this.byWeekdayMask &&
          other.monthDay == this.monthDay &&
          other.endAfterCount == this.endAfterCount &&
          other.endOnDate == this.endOnDate &&
          other.extraJson == this.extraJson &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class RecurrenceRulesCompanion extends UpdateCompanion<RecurrenceRuleRow> {
  final Value<String> id;
  final Value<String> templateEntryId;
  final Value<int> frequency;
  final Value<int> interval;
  final Value<int?> byWeekdayMask;
  final Value<int?> monthDay;
  final Value<int?> endAfterCount;
  final Value<DateTime?> endOnDate;
  final Value<String?> extraJson;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const RecurrenceRulesCompanion({
    this.id = const Value.absent(),
    this.templateEntryId = const Value.absent(),
    this.frequency = const Value.absent(),
    this.interval = const Value.absent(),
    this.byWeekdayMask = const Value.absent(),
    this.monthDay = const Value.absent(),
    this.endAfterCount = const Value.absent(),
    this.endOnDate = const Value.absent(),
    this.extraJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecurrenceRulesCompanion.insert({
    required String id,
    required String templateEntryId,
    required int frequency,
    this.interval = const Value.absent(),
    this.byWeekdayMask = const Value.absent(),
    this.monthDay = const Value.absent(),
    this.endAfterCount = const Value.absent(),
    this.endOnDate = const Value.absent(),
    this.extraJson = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       templateEntryId = Value(templateEntryId),
       frequency = Value(frequency),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<RecurrenceRuleRow> custom({
    Expression<String>? id,
    Expression<String>? templateEntryId,
    Expression<int>? frequency,
    Expression<int>? interval,
    Expression<int>? byWeekdayMask,
    Expression<int>? monthDay,
    Expression<int>? endAfterCount,
    Expression<DateTime>? endOnDate,
    Expression<String>? extraJson,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (templateEntryId != null) 'template_entry_id': templateEntryId,
      if (frequency != null) 'frequency': frequency,
      if (interval != null) 'interval': interval,
      if (byWeekdayMask != null) 'by_weekday_mask': byWeekdayMask,
      if (monthDay != null) 'month_day': monthDay,
      if (endAfterCount != null) 'end_after_count': endAfterCount,
      if (endOnDate != null) 'end_on_date': endOnDate,
      if (extraJson != null) 'extra_json': extraJson,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecurrenceRulesCompanion copyWith({
    Value<String>? id,
    Value<String>? templateEntryId,
    Value<int>? frequency,
    Value<int>? interval,
    Value<int?>? byWeekdayMask,
    Value<int?>? monthDay,
    Value<int?>? endAfterCount,
    Value<DateTime?>? endOnDate,
    Value<String?>? extraJson,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return RecurrenceRulesCompanion(
      id: id ?? this.id,
      templateEntryId: templateEntryId ?? this.templateEntryId,
      frequency: frequency ?? this.frequency,
      interval: interval ?? this.interval,
      byWeekdayMask: byWeekdayMask ?? this.byWeekdayMask,
      monthDay: monthDay ?? this.monthDay,
      endAfterCount: endAfterCount ?? this.endAfterCount,
      endOnDate: endOnDate ?? this.endOnDate,
      extraJson: extraJson ?? this.extraJson,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (templateEntryId.present) {
      map['template_entry_id'] = Variable<String>(templateEntryId.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<int>(frequency.value);
    }
    if (interval.present) {
      map['interval'] = Variable<int>(interval.value);
    }
    if (byWeekdayMask.present) {
      map['by_weekday_mask'] = Variable<int>(byWeekdayMask.value);
    }
    if (monthDay.present) {
      map['month_day'] = Variable<int>(monthDay.value);
    }
    if (endAfterCount.present) {
      map['end_after_count'] = Variable<int>(endAfterCount.value);
    }
    if (endOnDate.present) {
      map['end_on_date'] = Variable<DateTime>(endOnDate.value);
    }
    if (extraJson.present) {
      map['extra_json'] = Variable<String>(extraJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecurrenceRulesCompanion(')
          ..write('id: $id, ')
          ..write('templateEntryId: $templateEntryId, ')
          ..write('frequency: $frequency, ')
          ..write('interval: $interval, ')
          ..write('byWeekdayMask: $byWeekdayMask, ')
          ..write('monthDay: $monthDay, ')
          ..write('endAfterCount: $endAfterCount, ')
          ..write('endOnDate: $endOnDate, ')
          ..write('extraJson: $extraJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EntryOccurrenceCompletionsTable extends EntryOccurrenceCompletions
    with
        TableInfo<
          $EntryOccurrenceCompletionsTable,
          EntryOccurrenceCompletionRow
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EntryOccurrenceCompletionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _templateEntryIdMeta = const VerificationMeta(
    'templateEntryId',
  );
  @override
  late final GeneratedColumn<String> templateEntryId = GeneratedColumn<String>(
    'template_entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES journal_entries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dayKeyMeta = const VerificationMeta('dayKey');
  @override
  late final GeneratedColumn<String> dayKey = GeneratedColumn<String>(
    'day_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    templateEntryId,
    dayKey,
    isCompleted,
    completedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'entry_occurrence_completions';
  @override
  VerificationContext validateIntegrity(
    Insertable<EntryOccurrenceCompletionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('template_entry_id')) {
      context.handle(
        _templateEntryIdMeta,
        templateEntryId.isAcceptableOrUnknown(
          data['template_entry_id']!,
          _templateEntryIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_templateEntryIdMeta);
    }
    if (data.containsKey('day_key')) {
      context.handle(
        _dayKeyMeta,
        dayKey.isAcceptableOrUnknown(data['day_key']!, _dayKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dayKeyMeta);
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isCompletedMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {templateEntryId, dayKey},
  ];
  @override
  EntryOccurrenceCompletionRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EntryOccurrenceCompletionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      templateEntryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_entry_id'],
      )!,
      dayKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day_key'],
      )!,
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $EntryOccurrenceCompletionsTable createAlias(String alias) {
    return $EntryOccurrenceCompletionsTable(attachedDatabase, alias);
  }
}

class EntryOccurrenceCompletionRow extends DataClass
    implements Insertable<EntryOccurrenceCompletionRow> {
  final String id;
  final String templateEntryId;
  final String dayKey;
  final bool isCompleted;
  final DateTime? completedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const EntryOccurrenceCompletionRow({
    required this.id,
    required this.templateEntryId,
    required this.dayKey,
    required this.isCompleted,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['template_entry_id'] = Variable<String>(templateEntryId);
    map['day_key'] = Variable<String>(dayKey);
    map['is_completed'] = Variable<bool>(isCompleted);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  EntryOccurrenceCompletionsCompanion toCompanion(bool nullToAbsent) {
    return EntryOccurrenceCompletionsCompanion(
      id: Value(id),
      templateEntryId: Value(templateEntryId),
      dayKey: Value(dayKey),
      isCompleted: Value(isCompleted),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory EntryOccurrenceCompletionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EntryOccurrenceCompletionRow(
      id: serializer.fromJson<String>(json['id']),
      templateEntryId: serializer.fromJson<String>(json['templateEntryId']),
      dayKey: serializer.fromJson<String>(json['dayKey']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'templateEntryId': serializer.toJson<String>(templateEntryId),
      'dayKey': serializer.toJson<String>(dayKey),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  EntryOccurrenceCompletionRow copyWith({
    String? id,
    String? templateEntryId,
    String? dayKey,
    bool? isCompleted,
    Value<DateTime?> completedAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => EntryOccurrenceCompletionRow(
    id: id ?? this.id,
    templateEntryId: templateEntryId ?? this.templateEntryId,
    dayKey: dayKey ?? this.dayKey,
    isCompleted: isCompleted ?? this.isCompleted,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  EntryOccurrenceCompletionRow copyWithCompanion(
    EntryOccurrenceCompletionsCompanion data,
  ) {
    return EntryOccurrenceCompletionRow(
      id: data.id.present ? data.id.value : this.id,
      templateEntryId: data.templateEntryId.present
          ? data.templateEntryId.value
          : this.templateEntryId,
      dayKey: data.dayKey.present ? data.dayKey.value : this.dayKey,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EntryOccurrenceCompletionRow(')
          ..write('id: $id, ')
          ..write('templateEntryId: $templateEntryId, ')
          ..write('dayKey: $dayKey, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('completedAt: $completedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    templateEntryId,
    dayKey,
    isCompleted,
    completedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EntryOccurrenceCompletionRow &&
          other.id == this.id &&
          other.templateEntryId == this.templateEntryId &&
          other.dayKey == this.dayKey &&
          other.isCompleted == this.isCompleted &&
          other.completedAt == this.completedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class EntryOccurrenceCompletionsCompanion
    extends UpdateCompanion<EntryOccurrenceCompletionRow> {
  final Value<String> id;
  final Value<String> templateEntryId;
  final Value<String> dayKey;
  final Value<bool> isCompleted;
  final Value<DateTime?> completedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const EntryOccurrenceCompletionsCompanion({
    this.id = const Value.absent(),
    this.templateEntryId = const Value.absent(),
    this.dayKey = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EntryOccurrenceCompletionsCompanion.insert({
    required String id,
    required String templateEntryId,
    required String dayKey,
    required bool isCompleted,
    this.completedAt = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       templateEntryId = Value(templateEntryId),
       dayKey = Value(dayKey),
       isCompleted = Value(isCompleted),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<EntryOccurrenceCompletionRow> custom({
    Expression<String>? id,
    Expression<String>? templateEntryId,
    Expression<String>? dayKey,
    Expression<bool>? isCompleted,
    Expression<DateTime>? completedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (templateEntryId != null) 'template_entry_id': templateEntryId,
      if (dayKey != null) 'day_key': dayKey,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (completedAt != null) 'completed_at': completedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EntryOccurrenceCompletionsCompanion copyWith({
    Value<String>? id,
    Value<String>? templateEntryId,
    Value<String>? dayKey,
    Value<bool>? isCompleted,
    Value<DateTime?>? completedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return EntryOccurrenceCompletionsCompanion(
      id: id ?? this.id,
      templateEntryId: templateEntryId ?? this.templateEntryId,
      dayKey: dayKey ?? this.dayKey,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (templateEntryId.present) {
      map['template_entry_id'] = Variable<String>(templateEntryId.value);
    }
    if (dayKey.present) {
      map['day_key'] = Variable<String>(dayKey.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EntryOccurrenceCompletionsCompanion(')
          ..write('id: $id, ')
          ..write('templateEntryId: $templateEntryId, ')
          ..write('dayKey: $dayKey, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('completedAt: $completedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EntryOccurrenceSuppressionsTable extends EntryOccurrenceSuppressions
    with
        TableInfo<
          $EntryOccurrenceSuppressionsTable,
          EntryOccurrenceSuppressionRow
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EntryOccurrenceSuppressionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _templateEntryIdMeta = const VerificationMeta(
    'templateEntryId',
  );
  @override
  late final GeneratedColumn<String> templateEntryId = GeneratedColumn<String>(
    'template_entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES journal_entries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dayKeyMeta = const VerificationMeta('dayKey');
  @override
  late final GeneratedColumn<String> dayKey = GeneratedColumn<String>(
    'day_key',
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
    templateEntryId,
    dayKey,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'entry_occurrence_suppressions';
  @override
  VerificationContext validateIntegrity(
    Insertable<EntryOccurrenceSuppressionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('template_entry_id')) {
      context.handle(
        _templateEntryIdMeta,
        templateEntryId.isAcceptableOrUnknown(
          data['template_entry_id']!,
          _templateEntryIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_templateEntryIdMeta);
    }
    if (data.containsKey('day_key')) {
      context.handle(
        _dayKeyMeta,
        dayKey.isAcceptableOrUnknown(data['day_key']!, _dayKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dayKeyMeta);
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {templateEntryId, dayKey},
  ];
  @override
  EntryOccurrenceSuppressionRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EntryOccurrenceSuppressionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      templateEntryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_entry_id'],
      )!,
      dayKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day_key'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $EntryOccurrenceSuppressionsTable createAlias(String alias) {
    return $EntryOccurrenceSuppressionsTable(attachedDatabase, alias);
  }
}

class EntryOccurrenceSuppressionRow extends DataClass
    implements Insertable<EntryOccurrenceSuppressionRow> {
  final String id;
  final String templateEntryId;
  final String dayKey;
  final DateTime createdAt;
  const EntryOccurrenceSuppressionRow({
    required this.id,
    required this.templateEntryId,
    required this.dayKey,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['template_entry_id'] = Variable<String>(templateEntryId);
    map['day_key'] = Variable<String>(dayKey);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  EntryOccurrenceSuppressionsCompanion toCompanion(bool nullToAbsent) {
    return EntryOccurrenceSuppressionsCompanion(
      id: Value(id),
      templateEntryId: Value(templateEntryId),
      dayKey: Value(dayKey),
      createdAt: Value(createdAt),
    );
  }

  factory EntryOccurrenceSuppressionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EntryOccurrenceSuppressionRow(
      id: serializer.fromJson<String>(json['id']),
      templateEntryId: serializer.fromJson<String>(json['templateEntryId']),
      dayKey: serializer.fromJson<String>(json['dayKey']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'templateEntryId': serializer.toJson<String>(templateEntryId),
      'dayKey': serializer.toJson<String>(dayKey),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  EntryOccurrenceSuppressionRow copyWith({
    String? id,
    String? templateEntryId,
    String? dayKey,
    DateTime? createdAt,
  }) => EntryOccurrenceSuppressionRow(
    id: id ?? this.id,
    templateEntryId: templateEntryId ?? this.templateEntryId,
    dayKey: dayKey ?? this.dayKey,
    createdAt: createdAt ?? this.createdAt,
  );
  EntryOccurrenceSuppressionRow copyWithCompanion(
    EntryOccurrenceSuppressionsCompanion data,
  ) {
    return EntryOccurrenceSuppressionRow(
      id: data.id.present ? data.id.value : this.id,
      templateEntryId: data.templateEntryId.present
          ? data.templateEntryId.value
          : this.templateEntryId,
      dayKey: data.dayKey.present ? data.dayKey.value : this.dayKey,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EntryOccurrenceSuppressionRow(')
          ..write('id: $id, ')
          ..write('templateEntryId: $templateEntryId, ')
          ..write('dayKey: $dayKey, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, templateEntryId, dayKey, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EntryOccurrenceSuppressionRow &&
          other.id == this.id &&
          other.templateEntryId == this.templateEntryId &&
          other.dayKey == this.dayKey &&
          other.createdAt == this.createdAt);
}

class EntryOccurrenceSuppressionsCompanion
    extends UpdateCompanion<EntryOccurrenceSuppressionRow> {
  final Value<String> id;
  final Value<String> templateEntryId;
  final Value<String> dayKey;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const EntryOccurrenceSuppressionsCompanion({
    this.id = const Value.absent(),
    this.templateEntryId = const Value.absent(),
    this.dayKey = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EntryOccurrenceSuppressionsCompanion.insert({
    required String id,
    required String templateEntryId,
    required String dayKey,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       templateEntryId = Value(templateEntryId),
       dayKey = Value(dayKey),
       createdAt = Value(createdAt);
  static Insertable<EntryOccurrenceSuppressionRow> custom({
    Expression<String>? id,
    Expression<String>? templateEntryId,
    Expression<String>? dayKey,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (templateEntryId != null) 'template_entry_id': templateEntryId,
      if (dayKey != null) 'day_key': dayKey,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EntryOccurrenceSuppressionsCompanion copyWith({
    Value<String>? id,
    Value<String>? templateEntryId,
    Value<String>? dayKey,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return EntryOccurrenceSuppressionsCompanion(
      id: id ?? this.id,
      templateEntryId: templateEntryId ?? this.templateEntryId,
      dayKey: dayKey ?? this.dayKey,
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
    if (templateEntryId.present) {
      map['template_entry_id'] = Variable<String>(templateEntryId.value);
    }
    if (dayKey.present) {
      map['day_key'] = Variable<String>(dayKey.value);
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
    return (StringBuffer('EntryOccurrenceSuppressionsCompanion(')
          ..write('id: $id, ')
          ..write('templateEntryId: $templateEntryId, ')
          ..write('dayKey: $dayKey, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttachmentsTable extends Attachments
    with TableInfo<$AttachmentsTable, AttachmentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttachmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  @override
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES journal_entries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<int> kind = GeneratedColumn<int>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localUriMeta = const VerificationMeta(
    'localUri',
  );
  @override
  late final GeneratedColumn<String> localUri = GeneratedColumn<String>(
    'local_uri',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteUriMeta = const VerificationMeta(
    'remoteUri',
  );
  @override
  late final GeneratedColumn<String> remoteUri = GeneratedColumn<String>(
    'remote_uri',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bytesSizeMeta = const VerificationMeta(
    'bytesSize',
  );
  @override
  late final GeneratedColumn<int> bytesSize = GeneratedColumn<int>(
    'bytes_size',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entryId,
    kind,
    title,
    localUri,
    remoteUri,
    mimeType,
    bytesSize,
    sortOrder,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attachments';
  @override
  VerificationContext validateIntegrity(
    Insertable<AttachmentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('local_uri')) {
      context.handle(
        _localUriMeta,
        localUri.isAcceptableOrUnknown(data['local_uri']!, _localUriMeta),
      );
    }
    if (data.containsKey('remote_uri')) {
      context.handle(
        _remoteUriMeta,
        remoteUri.isAcceptableOrUnknown(data['remote_uri']!, _remoteUriMeta),
      );
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    }
    if (data.containsKey('bytes_size')) {
      context.handle(
        _bytesSizeMeta,
        bytesSize.isAcceptableOrUnknown(data['bytes_size']!, _bytesSizeMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AttachmentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttachmentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kind'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      localUri: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_uri'],
      ),
      remoteUri: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_uri'],
      ),
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      ),
      bytesSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bytes_size'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AttachmentsTable createAlias(String alias) {
    return $AttachmentsTable(attachedDatabase, alias);
  }
}

class AttachmentRow extends DataClass implements Insertable<AttachmentRow> {
  final String id;
  final String entryId;
  final int kind;
  final String? title;
  final String? localUri;
  final String? remoteUri;
  final String? mimeType;
  final int? bytesSize;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;
  const AttachmentRow({
    required this.id,
    required this.entryId,
    required this.kind,
    this.title,
    this.localUri,
    this.remoteUri,
    this.mimeType,
    this.bytesSize,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['entry_id'] = Variable<String>(entryId);
    map['kind'] = Variable<int>(kind);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || localUri != null) {
      map['local_uri'] = Variable<String>(localUri);
    }
    if (!nullToAbsent || remoteUri != null) {
      map['remote_uri'] = Variable<String>(remoteUri);
    }
    if (!nullToAbsent || mimeType != null) {
      map['mime_type'] = Variable<String>(mimeType);
    }
    if (!nullToAbsent || bytesSize != null) {
      map['bytes_size'] = Variable<int>(bytesSize);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AttachmentsCompanion toCompanion(bool nullToAbsent) {
    return AttachmentsCompanion(
      id: Value(id),
      entryId: Value(entryId),
      kind: Value(kind),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      localUri: localUri == null && nullToAbsent
          ? const Value.absent()
          : Value(localUri),
      remoteUri: remoteUri == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteUri),
      mimeType: mimeType == null && nullToAbsent
          ? const Value.absent()
          : Value(mimeType),
      bytesSize: bytesSize == null && nullToAbsent
          ? const Value.absent()
          : Value(bytesSize),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory AttachmentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttachmentRow(
      id: serializer.fromJson<String>(json['id']),
      entryId: serializer.fromJson<String>(json['entryId']),
      kind: serializer.fromJson<int>(json['kind']),
      title: serializer.fromJson<String?>(json['title']),
      localUri: serializer.fromJson<String?>(json['localUri']),
      remoteUri: serializer.fromJson<String?>(json['remoteUri']),
      mimeType: serializer.fromJson<String?>(json['mimeType']),
      bytesSize: serializer.fromJson<int?>(json['bytesSize']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'entryId': serializer.toJson<String>(entryId),
      'kind': serializer.toJson<int>(kind),
      'title': serializer.toJson<String?>(title),
      'localUri': serializer.toJson<String?>(localUri),
      'remoteUri': serializer.toJson<String?>(remoteUri),
      'mimeType': serializer.toJson<String?>(mimeType),
      'bytesSize': serializer.toJson<int?>(bytesSize),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AttachmentRow copyWith({
    String? id,
    String? entryId,
    int? kind,
    Value<String?> title = const Value.absent(),
    Value<String?> localUri = const Value.absent(),
    Value<String?> remoteUri = const Value.absent(),
    Value<String?> mimeType = const Value.absent(),
    Value<int?> bytesSize = const Value.absent(),
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => AttachmentRow(
    id: id ?? this.id,
    entryId: entryId ?? this.entryId,
    kind: kind ?? this.kind,
    title: title.present ? title.value : this.title,
    localUri: localUri.present ? localUri.value : this.localUri,
    remoteUri: remoteUri.present ? remoteUri.value : this.remoteUri,
    mimeType: mimeType.present ? mimeType.value : this.mimeType,
    bytesSize: bytesSize.present ? bytesSize.value : this.bytesSize,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AttachmentRow copyWithCompanion(AttachmentsCompanion data) {
    return AttachmentRow(
      id: data.id.present ? data.id.value : this.id,
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      kind: data.kind.present ? data.kind.value : this.kind,
      title: data.title.present ? data.title.value : this.title,
      localUri: data.localUri.present ? data.localUri.value : this.localUri,
      remoteUri: data.remoteUri.present ? data.remoteUri.value : this.remoteUri,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      bytesSize: data.bytesSize.present ? data.bytesSize.value : this.bytesSize,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentRow(')
          ..write('id: $id, ')
          ..write('entryId: $entryId, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('localUri: $localUri, ')
          ..write('remoteUri: $remoteUri, ')
          ..write('mimeType: $mimeType, ')
          ..write('bytesSize: $bytesSize, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entryId,
    kind,
    title,
    localUri,
    remoteUri,
    mimeType,
    bytesSize,
    sortOrder,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttachmentRow &&
          other.id == this.id &&
          other.entryId == this.entryId &&
          other.kind == this.kind &&
          other.title == this.title &&
          other.localUri == this.localUri &&
          other.remoteUri == this.remoteUri &&
          other.mimeType == this.mimeType &&
          other.bytesSize == this.bytesSize &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AttachmentsCompanion extends UpdateCompanion<AttachmentRow> {
  final Value<String> id;
  final Value<String> entryId;
  final Value<int> kind;
  final Value<String?> title;
  final Value<String?> localUri;
  final Value<String?> remoteUri;
  final Value<String?> mimeType;
  final Value<int?> bytesSize;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AttachmentsCompanion({
    this.id = const Value.absent(),
    this.entryId = const Value.absent(),
    this.kind = const Value.absent(),
    this.title = const Value.absent(),
    this.localUri = const Value.absent(),
    this.remoteUri = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.bytesSize = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttachmentsCompanion.insert({
    required String id,
    required String entryId,
    required int kind,
    this.title = const Value.absent(),
    this.localUri = const Value.absent(),
    this.remoteUri = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.bytesSize = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       entryId = Value(entryId),
       kind = Value(kind),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<AttachmentRow> custom({
    Expression<String>? id,
    Expression<String>? entryId,
    Expression<int>? kind,
    Expression<String>? title,
    Expression<String>? localUri,
    Expression<String>? remoteUri,
    Expression<String>? mimeType,
    Expression<int>? bytesSize,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entryId != null) 'entry_id': entryId,
      if (kind != null) 'kind': kind,
      if (title != null) 'title': title,
      if (localUri != null) 'local_uri': localUri,
      if (remoteUri != null) 'remote_uri': remoteUri,
      if (mimeType != null) 'mime_type': mimeType,
      if (bytesSize != null) 'bytes_size': bytesSize,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttachmentsCompanion copyWith({
    Value<String>? id,
    Value<String>? entryId,
    Value<int>? kind,
    Value<String?>? title,
    Value<String?>? localUri,
    Value<String?>? remoteUri,
    Value<String?>? mimeType,
    Value<int?>? bytesSize,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AttachmentsCompanion(
      id: id ?? this.id,
      entryId: entryId ?? this.entryId,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      localUri: localUri ?? this.localUri,
      remoteUri: remoteUri ?? this.remoteUri,
      mimeType: mimeType ?? this.mimeType,
      bytesSize: bytesSize ?? this.bytesSize,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<int>(kind.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (localUri.present) {
      map['local_uri'] = Variable<String>(localUri.value);
    }
    if (remoteUri.present) {
      map['remote_uri'] = Variable<String>(remoteUri.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (bytesSize.present) {
      map['bytes_size'] = Variable<int>(bytesSize.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentsCompanion(')
          ..write('id: $id, ')
          ..write('entryId: $entryId, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('localUri: $localUri, ')
          ..write('remoteUri: $remoteUri, ')
          ..write('mimeType: $mimeType, ')
          ..write('bytesSize: $bytesSize, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChecklistItemsTable extends ChecklistItems
    with TableInfo<$ChecklistItemsTable, ChecklistItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChecklistItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  @override
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES journal_entries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 2000,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDoneMeta = const VerificationMeta('isDone');
  @override
  late final GeneratedColumn<bool> isDone = GeneratedColumn<bool>(
    'is_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entryId,
    title,
    isDone,
    sortOrder,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'checklist_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChecklistItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('is_done')) {
      context.handle(
        _isDoneMeta,
        isDone.isAcceptableOrUnknown(data['is_done']!, _isDoneMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChecklistItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChecklistItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      isDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_done'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ChecklistItemsTable createAlias(String alias) {
    return $ChecklistItemsTable(attachedDatabase, alias);
  }
}

class ChecklistItemRow extends DataClass
    implements Insertable<ChecklistItemRow> {
  final String id;
  final String entryId;
  final String title;
  final bool isDone;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ChecklistItemRow({
    required this.id,
    required this.entryId,
    required this.title,
    required this.isDone,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['entry_id'] = Variable<String>(entryId);
    map['title'] = Variable<String>(title);
    map['is_done'] = Variable<bool>(isDone);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ChecklistItemsCompanion toCompanion(bool nullToAbsent) {
    return ChecklistItemsCompanion(
      id: Value(id),
      entryId: Value(entryId),
      title: Value(title),
      isDone: Value(isDone),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ChecklistItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChecklistItemRow(
      id: serializer.fromJson<String>(json['id']),
      entryId: serializer.fromJson<String>(json['entryId']),
      title: serializer.fromJson<String>(json['title']),
      isDone: serializer.fromJson<bool>(json['isDone']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'entryId': serializer.toJson<String>(entryId),
      'title': serializer.toJson<String>(title),
      'isDone': serializer.toJson<bool>(isDone),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ChecklistItemRow copyWith({
    String? id,
    String? entryId,
    String? title,
    bool? isDone,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ChecklistItemRow(
    id: id ?? this.id,
    entryId: entryId ?? this.entryId,
    title: title ?? this.title,
    isDone: isDone ?? this.isDone,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ChecklistItemRow copyWithCompanion(ChecklistItemsCompanion data) {
    return ChecklistItemRow(
      id: data.id.present ? data.id.value : this.id,
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      title: data.title.present ? data.title.value : this.title,
      isDone: data.isDone.present ? data.isDone.value : this.isDone,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChecklistItemRow(')
          ..write('id: $id, ')
          ..write('entryId: $entryId, ')
          ..write('title: $title, ')
          ..write('isDone: $isDone, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, entryId, title, isDone, sortOrder, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChecklistItemRow &&
          other.id == this.id &&
          other.entryId == this.entryId &&
          other.title == this.title &&
          other.isDone == this.isDone &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ChecklistItemsCompanion extends UpdateCompanion<ChecklistItemRow> {
  final Value<String> id;
  final Value<String> entryId;
  final Value<String> title;
  final Value<bool> isDone;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ChecklistItemsCompanion({
    this.id = const Value.absent(),
    this.entryId = const Value.absent(),
    this.title = const Value.absent(),
    this.isDone = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChecklistItemsCompanion.insert({
    required String id,
    required String entryId,
    required String title,
    this.isDone = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       entryId = Value(entryId),
       title = Value(title),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ChecklistItemRow> custom({
    Expression<String>? id,
    Expression<String>? entryId,
    Expression<String>? title,
    Expression<bool>? isDone,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entryId != null) 'entry_id': entryId,
      if (title != null) 'title': title,
      if (isDone != null) 'is_done': isDone,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChecklistItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? entryId,
    Value<String>? title,
    Value<bool>? isDone,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ChecklistItemsCompanion(
      id: id ?? this.id,
      entryId: entryId ?? this.entryId,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (isDone.present) {
      map['is_done'] = Variable<bool>(isDone.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChecklistItemsCompanion(')
          ..write('id: $id, ')
          ..write('entryId: $entryId, ')
          ..write('title: $title, ')
          ..write('isDone: $isDone, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppPreferencesTableTable extends AppPreferencesTable
    with TableInfo<$AppPreferencesTableTable, AppPreferencesRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppPreferencesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _morningMinutesFromMidnightMeta =
      const VerificationMeta('morningMinutesFromMidnight');
  @override
  late final GeneratedColumn<int> morningMinutesFromMidnight =
      GeneratedColumn<int>(
        'morning_minutes_from_midnight',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(540),
      );
  static const VerificationMeta _afternoonMinutesFromMidnightMeta =
      const VerificationMeta('afternoonMinutesFromMidnight');
  @override
  late final GeneratedColumn<int> afternoonMinutesFromMidnight =
      GeneratedColumn<int>(
        'afternoon_minutes_from_midnight',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(840),
      );
  static const VerificationMeta _eveningMinutesFromMidnightMeta =
      const VerificationMeta('eveningMinutesFromMidnight');
  @override
  late final GeneratedColumn<int> eveningMinutesFromMidnight =
      GeneratedColumn<int>(
        'evening_minutes_from_midnight',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(1140),
      );
  static const VerificationMeta _completeOnNotificationActionMeta =
      const VerificationMeta('completeOnNotificationAction');
  @override
  late final GeneratedColumn<bool> completeOnNotificationAction =
      GeneratedColumn<bool>(
        'complete_on_notification_action',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("complete_on_notification_action" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _dayCompletedModeMeta = const VerificationMeta(
    'dayCompletedMode',
  );
  @override
  late final GeneratedColumn<int> dayCompletedMode = GeneratedColumn<int>(
    'day_completed_mode',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _completedRowStyleMeta = const VerificationMeta(
    'completedRowStyle',
  );
  @override
  late final GeneratedColumn<int> completedRowStyle = GeneratedColumn<int>(
    'completed_row_style',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _groupCarriedSectionMeta =
      const VerificationMeta('groupCarriedSection');
  @override
  late final GeneratedColumn<bool> groupCarriedSection = GeneratedColumn<bool>(
    'group_carried_section',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("group_carried_section" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _dayListDensityMeta = const VerificationMeta(
    'dayListDensity',
  );
  @override
  late final GeneratedColumn<int> dayListDensity = GeneratedColumn<int>(
    'day_list_density',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _colorNormalArgbMeta = const VerificationMeta(
    'colorNormalArgb',
  );
  @override
  late final GeneratedColumn<int> colorNormalArgb = GeneratedColumn<int>(
    'color_normal_argb',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorCompletedArgbMeta =
      const VerificationMeta('colorCompletedArgb');
  @override
  late final GeneratedColumn<int> colorCompletedArgb = GeneratedColumn<int>(
    'color_completed_argb',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorDeferredArgbMeta = const VerificationMeta(
    'colorDeferredArgb',
  );
  @override
  late final GeneratedColumn<int> colorDeferredArgb = GeneratedColumn<int>(
    'color_deferred_argb',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorImportantArgbMeta =
      const VerificationMeta('colorImportantArgb');
  @override
  late final GeneratedColumn<int> colorImportantArgb = GeneratedColumn<int>(
    'color_important_argb',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorHardArgbMeta = const VerificationMeta(
    'colorHardArgb',
  );
  @override
  late final GeneratedColumn<int> colorHardArgb = GeneratedColumn<int>(
    'color_hard_argb',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _welcomeExperienceCompletedMeta =
      const VerificationMeta('welcomeExperienceCompleted');
  @override
  late final GeneratedColumn<bool> welcomeExperienceCompleted =
      GeneratedColumn<bool>(
        'welcome_experience_completed',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("welcome_experience_completed" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _entryEditorSplitFieldsMeta =
      const VerificationMeta('entryEditorSplitFields');
  @override
  late final GeneratedColumn<bool> entryEditorSplitFields =
      GeneratedColumn<bool>(
        'entry_editor_split_fields',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("entry_editor_split_fields" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    morningMinutesFromMidnight,
    afternoonMinutesFromMidnight,
    eveningMinutesFromMidnight,
    completeOnNotificationAction,
    dayCompletedMode,
    completedRowStyle,
    groupCarriedSection,
    dayListDensity,
    colorNormalArgb,
    colorCompletedArgb,
    colorDeferredArgb,
    colorImportantArgb,
    colorHardArgb,
    welcomeExperienceCompleted,
    entryEditorSplitFields,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_preferences_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppPreferencesRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('morning_minutes_from_midnight')) {
      context.handle(
        _morningMinutesFromMidnightMeta,
        morningMinutesFromMidnight.isAcceptableOrUnknown(
          data['morning_minutes_from_midnight']!,
          _morningMinutesFromMidnightMeta,
        ),
      );
    }
    if (data.containsKey('afternoon_minutes_from_midnight')) {
      context.handle(
        _afternoonMinutesFromMidnightMeta,
        afternoonMinutesFromMidnight.isAcceptableOrUnknown(
          data['afternoon_minutes_from_midnight']!,
          _afternoonMinutesFromMidnightMeta,
        ),
      );
    }
    if (data.containsKey('evening_minutes_from_midnight')) {
      context.handle(
        _eveningMinutesFromMidnightMeta,
        eveningMinutesFromMidnight.isAcceptableOrUnknown(
          data['evening_minutes_from_midnight']!,
          _eveningMinutesFromMidnightMeta,
        ),
      );
    }
    if (data.containsKey('complete_on_notification_action')) {
      context.handle(
        _completeOnNotificationActionMeta,
        completeOnNotificationAction.isAcceptableOrUnknown(
          data['complete_on_notification_action']!,
          _completeOnNotificationActionMeta,
        ),
      );
    }
    if (data.containsKey('day_completed_mode')) {
      context.handle(
        _dayCompletedModeMeta,
        dayCompletedMode.isAcceptableOrUnknown(
          data['day_completed_mode']!,
          _dayCompletedModeMeta,
        ),
      );
    }
    if (data.containsKey('completed_row_style')) {
      context.handle(
        _completedRowStyleMeta,
        completedRowStyle.isAcceptableOrUnknown(
          data['completed_row_style']!,
          _completedRowStyleMeta,
        ),
      );
    }
    if (data.containsKey('group_carried_section')) {
      context.handle(
        _groupCarriedSectionMeta,
        groupCarriedSection.isAcceptableOrUnknown(
          data['group_carried_section']!,
          _groupCarriedSectionMeta,
        ),
      );
    }
    if (data.containsKey('day_list_density')) {
      context.handle(
        _dayListDensityMeta,
        dayListDensity.isAcceptableOrUnknown(
          data['day_list_density']!,
          _dayListDensityMeta,
        ),
      );
    }
    if (data.containsKey('color_normal_argb')) {
      context.handle(
        _colorNormalArgbMeta,
        colorNormalArgb.isAcceptableOrUnknown(
          data['color_normal_argb']!,
          _colorNormalArgbMeta,
        ),
      );
    }
    if (data.containsKey('color_completed_argb')) {
      context.handle(
        _colorCompletedArgbMeta,
        colorCompletedArgb.isAcceptableOrUnknown(
          data['color_completed_argb']!,
          _colorCompletedArgbMeta,
        ),
      );
    }
    if (data.containsKey('color_deferred_argb')) {
      context.handle(
        _colorDeferredArgbMeta,
        colorDeferredArgb.isAcceptableOrUnknown(
          data['color_deferred_argb']!,
          _colorDeferredArgbMeta,
        ),
      );
    }
    if (data.containsKey('color_important_argb')) {
      context.handle(
        _colorImportantArgbMeta,
        colorImportantArgb.isAcceptableOrUnknown(
          data['color_important_argb']!,
          _colorImportantArgbMeta,
        ),
      );
    }
    if (data.containsKey('color_hard_argb')) {
      context.handle(
        _colorHardArgbMeta,
        colorHardArgb.isAcceptableOrUnknown(
          data['color_hard_argb']!,
          _colorHardArgbMeta,
        ),
      );
    }
    if (data.containsKey('welcome_experience_completed')) {
      context.handle(
        _welcomeExperienceCompletedMeta,
        welcomeExperienceCompleted.isAcceptableOrUnknown(
          data['welcome_experience_completed']!,
          _welcomeExperienceCompletedMeta,
        ),
      );
    }
    if (data.containsKey('entry_editor_split_fields')) {
      context.handle(
        _entryEditorSplitFieldsMeta,
        entryEditorSplitFields.isAcceptableOrUnknown(
          data['entry_editor_split_fields']!,
          _entryEditorSplitFieldsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppPreferencesRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppPreferencesRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      morningMinutesFromMidnight: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}morning_minutes_from_midnight'],
      )!,
      afternoonMinutesFromMidnight: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}afternoon_minutes_from_midnight'],
      )!,
      eveningMinutesFromMidnight: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}evening_minutes_from_midnight'],
      )!,
      completeOnNotificationAction: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}complete_on_notification_action'],
      )!,
      dayCompletedMode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_completed_mode'],
      )!,
      completedRowStyle: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_row_style'],
      )!,
      groupCarriedSection: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}group_carried_section'],
      )!,
      dayListDensity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_list_density'],
      )!,
      colorNormalArgb: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_normal_argb'],
      ),
      colorCompletedArgb: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_completed_argb'],
      ),
      colorDeferredArgb: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_deferred_argb'],
      ),
      colorImportantArgb: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_important_argb'],
      ),
      colorHardArgb: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_hard_argb'],
      ),
      welcomeExperienceCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}welcome_experience_completed'],
      )!,
      entryEditorSplitFields: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}entry_editor_split_fields'],
      )!,
    );
  }

  @override
  $AppPreferencesTableTable createAlias(String alias) {
    return $AppPreferencesTableTable(attachedDatabase, alias);
  }
}

class AppPreferencesRow extends DataClass
    implements Insertable<AppPreferencesRow> {
  final String id;

  /// Minutes from midnight for «утро» snooze slot.
  final int morningMinutesFromMidnight;
  final int afternoonMinutesFromMidnight;
  final int eveningMinutesFromMidnight;
  final bool completeOnNotificationAction;

  /// 0 = mixed, 1 = completed at bottom, 2 = hide completed.
  final int dayCompletedMode;

  /// 0 = strikethrough + muted ink, 1 = soft status tint.
  final int completedRowStyle;
  final bool groupCarriedSection;

  /// 0 = comfortable, 1 = compact.
  final int dayListDensity;
  final int? colorNormalArgb;
  final int? colorCompletedArgb;
  final int? colorDeferredArgb;
  final int? colorImportantArgb;
  final int? colorHardArgb;

  /// First-run welcome sheet dismissed (new installs start `false`; upgrades backfilled `true`).
  final bool welcomeExperienceCompleted;

  /// When `false`, entry editor shows one multiline field (first line = title); when `true`, separate title + notes.
  final bool entryEditorSplitFields;
  const AppPreferencesRow({
    required this.id,
    required this.morningMinutesFromMidnight,
    required this.afternoonMinutesFromMidnight,
    required this.eveningMinutesFromMidnight,
    required this.completeOnNotificationAction,
    required this.dayCompletedMode,
    required this.completedRowStyle,
    required this.groupCarriedSection,
    required this.dayListDensity,
    this.colorNormalArgb,
    this.colorCompletedArgb,
    this.colorDeferredArgb,
    this.colorImportantArgb,
    this.colorHardArgb,
    required this.welcomeExperienceCompleted,
    required this.entryEditorSplitFields,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['morning_minutes_from_midnight'] = Variable<int>(
      morningMinutesFromMidnight,
    );
    map['afternoon_minutes_from_midnight'] = Variable<int>(
      afternoonMinutesFromMidnight,
    );
    map['evening_minutes_from_midnight'] = Variable<int>(
      eveningMinutesFromMidnight,
    );
    map['complete_on_notification_action'] = Variable<bool>(
      completeOnNotificationAction,
    );
    map['day_completed_mode'] = Variable<int>(dayCompletedMode);
    map['completed_row_style'] = Variable<int>(completedRowStyle);
    map['group_carried_section'] = Variable<bool>(groupCarriedSection);
    map['day_list_density'] = Variable<int>(dayListDensity);
    if (!nullToAbsent || colorNormalArgb != null) {
      map['color_normal_argb'] = Variable<int>(colorNormalArgb);
    }
    if (!nullToAbsent || colorCompletedArgb != null) {
      map['color_completed_argb'] = Variable<int>(colorCompletedArgb);
    }
    if (!nullToAbsent || colorDeferredArgb != null) {
      map['color_deferred_argb'] = Variable<int>(colorDeferredArgb);
    }
    if (!nullToAbsent || colorImportantArgb != null) {
      map['color_important_argb'] = Variable<int>(colorImportantArgb);
    }
    if (!nullToAbsent || colorHardArgb != null) {
      map['color_hard_argb'] = Variable<int>(colorHardArgb);
    }
    map['welcome_experience_completed'] = Variable<bool>(
      welcomeExperienceCompleted,
    );
    map['entry_editor_split_fields'] = Variable<bool>(entryEditorSplitFields);
    return map;
  }

  AppPreferencesTableCompanion toCompanion(bool nullToAbsent) {
    return AppPreferencesTableCompanion(
      id: Value(id),
      morningMinutesFromMidnight: Value(morningMinutesFromMidnight),
      afternoonMinutesFromMidnight: Value(afternoonMinutesFromMidnight),
      eveningMinutesFromMidnight: Value(eveningMinutesFromMidnight),
      completeOnNotificationAction: Value(completeOnNotificationAction),
      dayCompletedMode: Value(dayCompletedMode),
      completedRowStyle: Value(completedRowStyle),
      groupCarriedSection: Value(groupCarriedSection),
      dayListDensity: Value(dayListDensity),
      colorNormalArgb: colorNormalArgb == null && nullToAbsent
          ? const Value.absent()
          : Value(colorNormalArgb),
      colorCompletedArgb: colorCompletedArgb == null && nullToAbsent
          ? const Value.absent()
          : Value(colorCompletedArgb),
      colorDeferredArgb: colorDeferredArgb == null && nullToAbsent
          ? const Value.absent()
          : Value(colorDeferredArgb),
      colorImportantArgb: colorImportantArgb == null && nullToAbsent
          ? const Value.absent()
          : Value(colorImportantArgb),
      colorHardArgb: colorHardArgb == null && nullToAbsent
          ? const Value.absent()
          : Value(colorHardArgb),
      welcomeExperienceCompleted: Value(welcomeExperienceCompleted),
      entryEditorSplitFields: Value(entryEditorSplitFields),
    );
  }

  factory AppPreferencesRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppPreferencesRow(
      id: serializer.fromJson<String>(json['id']),
      morningMinutesFromMidnight: serializer.fromJson<int>(
        json['morningMinutesFromMidnight'],
      ),
      afternoonMinutesFromMidnight: serializer.fromJson<int>(
        json['afternoonMinutesFromMidnight'],
      ),
      eveningMinutesFromMidnight: serializer.fromJson<int>(
        json['eveningMinutesFromMidnight'],
      ),
      completeOnNotificationAction: serializer.fromJson<bool>(
        json['completeOnNotificationAction'],
      ),
      dayCompletedMode: serializer.fromJson<int>(json['dayCompletedMode']),
      completedRowStyle: serializer.fromJson<int>(json['completedRowStyle']),
      groupCarriedSection: serializer.fromJson<bool>(
        json['groupCarriedSection'],
      ),
      dayListDensity: serializer.fromJson<int>(json['dayListDensity']),
      colorNormalArgb: serializer.fromJson<int?>(json['colorNormalArgb']),
      colorCompletedArgb: serializer.fromJson<int?>(json['colorCompletedArgb']),
      colorDeferredArgb: serializer.fromJson<int?>(json['colorDeferredArgb']),
      colorImportantArgb: serializer.fromJson<int?>(json['colorImportantArgb']),
      colorHardArgb: serializer.fromJson<int?>(json['colorHardArgb']),
      welcomeExperienceCompleted: serializer.fromJson<bool>(
        json['welcomeExperienceCompleted'],
      ),
      entryEditorSplitFields: serializer.fromJson<bool>(
        json['entryEditorSplitFields'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'morningMinutesFromMidnight': serializer.toJson<int>(
        morningMinutesFromMidnight,
      ),
      'afternoonMinutesFromMidnight': serializer.toJson<int>(
        afternoonMinutesFromMidnight,
      ),
      'eveningMinutesFromMidnight': serializer.toJson<int>(
        eveningMinutesFromMidnight,
      ),
      'completeOnNotificationAction': serializer.toJson<bool>(
        completeOnNotificationAction,
      ),
      'dayCompletedMode': serializer.toJson<int>(dayCompletedMode),
      'completedRowStyle': serializer.toJson<int>(completedRowStyle),
      'groupCarriedSection': serializer.toJson<bool>(groupCarriedSection),
      'dayListDensity': serializer.toJson<int>(dayListDensity),
      'colorNormalArgb': serializer.toJson<int?>(colorNormalArgb),
      'colorCompletedArgb': serializer.toJson<int?>(colorCompletedArgb),
      'colorDeferredArgb': serializer.toJson<int?>(colorDeferredArgb),
      'colorImportantArgb': serializer.toJson<int?>(colorImportantArgb),
      'colorHardArgb': serializer.toJson<int?>(colorHardArgb),
      'welcomeExperienceCompleted': serializer.toJson<bool>(
        welcomeExperienceCompleted,
      ),
      'entryEditorSplitFields': serializer.toJson<bool>(entryEditorSplitFields),
    };
  }

  AppPreferencesRow copyWith({
    String? id,
    int? morningMinutesFromMidnight,
    int? afternoonMinutesFromMidnight,
    int? eveningMinutesFromMidnight,
    bool? completeOnNotificationAction,
    int? dayCompletedMode,
    int? completedRowStyle,
    bool? groupCarriedSection,
    int? dayListDensity,
    Value<int?> colorNormalArgb = const Value.absent(),
    Value<int?> colorCompletedArgb = const Value.absent(),
    Value<int?> colorDeferredArgb = const Value.absent(),
    Value<int?> colorImportantArgb = const Value.absent(),
    Value<int?> colorHardArgb = const Value.absent(),
    bool? welcomeExperienceCompleted,
    bool? entryEditorSplitFields,
  }) => AppPreferencesRow(
    id: id ?? this.id,
    morningMinutesFromMidnight:
        morningMinutesFromMidnight ?? this.morningMinutesFromMidnight,
    afternoonMinutesFromMidnight:
        afternoonMinutesFromMidnight ?? this.afternoonMinutesFromMidnight,
    eveningMinutesFromMidnight:
        eveningMinutesFromMidnight ?? this.eveningMinutesFromMidnight,
    completeOnNotificationAction:
        completeOnNotificationAction ?? this.completeOnNotificationAction,
    dayCompletedMode: dayCompletedMode ?? this.dayCompletedMode,
    completedRowStyle: completedRowStyle ?? this.completedRowStyle,
    groupCarriedSection: groupCarriedSection ?? this.groupCarriedSection,
    dayListDensity: dayListDensity ?? this.dayListDensity,
    colorNormalArgb: colorNormalArgb.present
        ? colorNormalArgb.value
        : this.colorNormalArgb,
    colorCompletedArgb: colorCompletedArgb.present
        ? colorCompletedArgb.value
        : this.colorCompletedArgb,
    colorDeferredArgb: colorDeferredArgb.present
        ? colorDeferredArgb.value
        : this.colorDeferredArgb,
    colorImportantArgb: colorImportantArgb.present
        ? colorImportantArgb.value
        : this.colorImportantArgb,
    colorHardArgb: colorHardArgb.present
        ? colorHardArgb.value
        : this.colorHardArgb,
    welcomeExperienceCompleted:
        welcomeExperienceCompleted ?? this.welcomeExperienceCompleted,
    entryEditorSplitFields:
        entryEditorSplitFields ?? this.entryEditorSplitFields,
  );
  AppPreferencesRow copyWithCompanion(AppPreferencesTableCompanion data) {
    return AppPreferencesRow(
      id: data.id.present ? data.id.value : this.id,
      morningMinutesFromMidnight: data.morningMinutesFromMidnight.present
          ? data.morningMinutesFromMidnight.value
          : this.morningMinutesFromMidnight,
      afternoonMinutesFromMidnight: data.afternoonMinutesFromMidnight.present
          ? data.afternoonMinutesFromMidnight.value
          : this.afternoonMinutesFromMidnight,
      eveningMinutesFromMidnight: data.eveningMinutesFromMidnight.present
          ? data.eveningMinutesFromMidnight.value
          : this.eveningMinutesFromMidnight,
      completeOnNotificationAction: data.completeOnNotificationAction.present
          ? data.completeOnNotificationAction.value
          : this.completeOnNotificationAction,
      dayCompletedMode: data.dayCompletedMode.present
          ? data.dayCompletedMode.value
          : this.dayCompletedMode,
      completedRowStyle: data.completedRowStyle.present
          ? data.completedRowStyle.value
          : this.completedRowStyle,
      groupCarriedSection: data.groupCarriedSection.present
          ? data.groupCarriedSection.value
          : this.groupCarriedSection,
      dayListDensity: data.dayListDensity.present
          ? data.dayListDensity.value
          : this.dayListDensity,
      colorNormalArgb: data.colorNormalArgb.present
          ? data.colorNormalArgb.value
          : this.colorNormalArgb,
      colorCompletedArgb: data.colorCompletedArgb.present
          ? data.colorCompletedArgb.value
          : this.colorCompletedArgb,
      colorDeferredArgb: data.colorDeferredArgb.present
          ? data.colorDeferredArgb.value
          : this.colorDeferredArgb,
      colorImportantArgb: data.colorImportantArgb.present
          ? data.colorImportantArgb.value
          : this.colorImportantArgb,
      colorHardArgb: data.colorHardArgb.present
          ? data.colorHardArgb.value
          : this.colorHardArgb,
      welcomeExperienceCompleted: data.welcomeExperienceCompleted.present
          ? data.welcomeExperienceCompleted.value
          : this.welcomeExperienceCompleted,
      entryEditorSplitFields: data.entryEditorSplitFields.present
          ? data.entryEditorSplitFields.value
          : this.entryEditorSplitFields,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppPreferencesRow(')
          ..write('id: $id, ')
          ..write('morningMinutesFromMidnight: $morningMinutesFromMidnight, ')
          ..write(
            'afternoonMinutesFromMidnight: $afternoonMinutesFromMidnight, ',
          )
          ..write('eveningMinutesFromMidnight: $eveningMinutesFromMidnight, ')
          ..write(
            'completeOnNotificationAction: $completeOnNotificationAction, ',
          )
          ..write('dayCompletedMode: $dayCompletedMode, ')
          ..write('completedRowStyle: $completedRowStyle, ')
          ..write('groupCarriedSection: $groupCarriedSection, ')
          ..write('dayListDensity: $dayListDensity, ')
          ..write('colorNormalArgb: $colorNormalArgb, ')
          ..write('colorCompletedArgb: $colorCompletedArgb, ')
          ..write('colorDeferredArgb: $colorDeferredArgb, ')
          ..write('colorImportantArgb: $colorImportantArgb, ')
          ..write('colorHardArgb: $colorHardArgb, ')
          ..write('welcomeExperienceCompleted: $welcomeExperienceCompleted, ')
          ..write('entryEditorSplitFields: $entryEditorSplitFields')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    morningMinutesFromMidnight,
    afternoonMinutesFromMidnight,
    eveningMinutesFromMidnight,
    completeOnNotificationAction,
    dayCompletedMode,
    completedRowStyle,
    groupCarriedSection,
    dayListDensity,
    colorNormalArgb,
    colorCompletedArgb,
    colorDeferredArgb,
    colorImportantArgb,
    colorHardArgb,
    welcomeExperienceCompleted,
    entryEditorSplitFields,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppPreferencesRow &&
          other.id == this.id &&
          other.morningMinutesFromMidnight == this.morningMinutesFromMidnight &&
          other.afternoonMinutesFromMidnight ==
              this.afternoonMinutesFromMidnight &&
          other.eveningMinutesFromMidnight == this.eveningMinutesFromMidnight &&
          other.completeOnNotificationAction ==
              this.completeOnNotificationAction &&
          other.dayCompletedMode == this.dayCompletedMode &&
          other.completedRowStyle == this.completedRowStyle &&
          other.groupCarriedSection == this.groupCarriedSection &&
          other.dayListDensity == this.dayListDensity &&
          other.colorNormalArgb == this.colorNormalArgb &&
          other.colorCompletedArgb == this.colorCompletedArgb &&
          other.colorDeferredArgb == this.colorDeferredArgb &&
          other.colorImportantArgb == this.colorImportantArgb &&
          other.colorHardArgb == this.colorHardArgb &&
          other.welcomeExperienceCompleted == this.welcomeExperienceCompleted &&
          other.entryEditorSplitFields == this.entryEditorSplitFields);
}

class AppPreferencesTableCompanion extends UpdateCompanion<AppPreferencesRow> {
  final Value<String> id;
  final Value<int> morningMinutesFromMidnight;
  final Value<int> afternoonMinutesFromMidnight;
  final Value<int> eveningMinutesFromMidnight;
  final Value<bool> completeOnNotificationAction;
  final Value<int> dayCompletedMode;
  final Value<int> completedRowStyle;
  final Value<bool> groupCarriedSection;
  final Value<int> dayListDensity;
  final Value<int?> colorNormalArgb;
  final Value<int?> colorCompletedArgb;
  final Value<int?> colorDeferredArgb;
  final Value<int?> colorImportantArgb;
  final Value<int?> colorHardArgb;
  final Value<bool> welcomeExperienceCompleted;
  final Value<bool> entryEditorSplitFields;
  final Value<int> rowid;
  const AppPreferencesTableCompanion({
    this.id = const Value.absent(),
    this.morningMinutesFromMidnight = const Value.absent(),
    this.afternoonMinutesFromMidnight = const Value.absent(),
    this.eveningMinutesFromMidnight = const Value.absent(),
    this.completeOnNotificationAction = const Value.absent(),
    this.dayCompletedMode = const Value.absent(),
    this.completedRowStyle = const Value.absent(),
    this.groupCarriedSection = const Value.absent(),
    this.dayListDensity = const Value.absent(),
    this.colorNormalArgb = const Value.absent(),
    this.colorCompletedArgb = const Value.absent(),
    this.colorDeferredArgb = const Value.absent(),
    this.colorImportantArgb = const Value.absent(),
    this.colorHardArgb = const Value.absent(),
    this.welcomeExperienceCompleted = const Value.absent(),
    this.entryEditorSplitFields = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppPreferencesTableCompanion.insert({
    required String id,
    this.morningMinutesFromMidnight = const Value.absent(),
    this.afternoonMinutesFromMidnight = const Value.absent(),
    this.eveningMinutesFromMidnight = const Value.absent(),
    this.completeOnNotificationAction = const Value.absent(),
    this.dayCompletedMode = const Value.absent(),
    this.completedRowStyle = const Value.absent(),
    this.groupCarriedSection = const Value.absent(),
    this.dayListDensity = const Value.absent(),
    this.colorNormalArgb = const Value.absent(),
    this.colorCompletedArgb = const Value.absent(),
    this.colorDeferredArgb = const Value.absent(),
    this.colorImportantArgb = const Value.absent(),
    this.colorHardArgb = const Value.absent(),
    this.welcomeExperienceCompleted = const Value.absent(),
    this.entryEditorSplitFields = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<AppPreferencesRow> custom({
    Expression<String>? id,
    Expression<int>? morningMinutesFromMidnight,
    Expression<int>? afternoonMinutesFromMidnight,
    Expression<int>? eveningMinutesFromMidnight,
    Expression<bool>? completeOnNotificationAction,
    Expression<int>? dayCompletedMode,
    Expression<int>? completedRowStyle,
    Expression<bool>? groupCarriedSection,
    Expression<int>? dayListDensity,
    Expression<int>? colorNormalArgb,
    Expression<int>? colorCompletedArgb,
    Expression<int>? colorDeferredArgb,
    Expression<int>? colorImportantArgb,
    Expression<int>? colorHardArgb,
    Expression<bool>? welcomeExperienceCompleted,
    Expression<bool>? entryEditorSplitFields,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (morningMinutesFromMidnight != null)
        'morning_minutes_from_midnight': morningMinutesFromMidnight,
      if (afternoonMinutesFromMidnight != null)
        'afternoon_minutes_from_midnight': afternoonMinutesFromMidnight,
      if (eveningMinutesFromMidnight != null)
        'evening_minutes_from_midnight': eveningMinutesFromMidnight,
      if (completeOnNotificationAction != null)
        'complete_on_notification_action': completeOnNotificationAction,
      if (dayCompletedMode != null) 'day_completed_mode': dayCompletedMode,
      if (completedRowStyle != null) 'completed_row_style': completedRowStyle,
      if (groupCarriedSection != null)
        'group_carried_section': groupCarriedSection,
      if (dayListDensity != null) 'day_list_density': dayListDensity,
      if (colorNormalArgb != null) 'color_normal_argb': colorNormalArgb,
      if (colorCompletedArgb != null)
        'color_completed_argb': colorCompletedArgb,
      if (colorDeferredArgb != null) 'color_deferred_argb': colorDeferredArgb,
      if (colorImportantArgb != null)
        'color_important_argb': colorImportantArgb,
      if (colorHardArgb != null) 'color_hard_argb': colorHardArgb,
      if (welcomeExperienceCompleted != null)
        'welcome_experience_completed': welcomeExperienceCompleted,
      if (entryEditorSplitFields != null)
        'entry_editor_split_fields': entryEditorSplitFields,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppPreferencesTableCompanion copyWith({
    Value<String>? id,
    Value<int>? morningMinutesFromMidnight,
    Value<int>? afternoonMinutesFromMidnight,
    Value<int>? eveningMinutesFromMidnight,
    Value<bool>? completeOnNotificationAction,
    Value<int>? dayCompletedMode,
    Value<int>? completedRowStyle,
    Value<bool>? groupCarriedSection,
    Value<int>? dayListDensity,
    Value<int?>? colorNormalArgb,
    Value<int?>? colorCompletedArgb,
    Value<int?>? colorDeferredArgb,
    Value<int?>? colorImportantArgb,
    Value<int?>? colorHardArgb,
    Value<bool>? welcomeExperienceCompleted,
    Value<bool>? entryEditorSplitFields,
    Value<int>? rowid,
  }) {
    return AppPreferencesTableCompanion(
      id: id ?? this.id,
      morningMinutesFromMidnight:
          morningMinutesFromMidnight ?? this.morningMinutesFromMidnight,
      afternoonMinutesFromMidnight:
          afternoonMinutesFromMidnight ?? this.afternoonMinutesFromMidnight,
      eveningMinutesFromMidnight:
          eveningMinutesFromMidnight ?? this.eveningMinutesFromMidnight,
      completeOnNotificationAction:
          completeOnNotificationAction ?? this.completeOnNotificationAction,
      dayCompletedMode: dayCompletedMode ?? this.dayCompletedMode,
      completedRowStyle: completedRowStyle ?? this.completedRowStyle,
      groupCarriedSection: groupCarriedSection ?? this.groupCarriedSection,
      dayListDensity: dayListDensity ?? this.dayListDensity,
      colorNormalArgb: colorNormalArgb ?? this.colorNormalArgb,
      colorCompletedArgb: colorCompletedArgb ?? this.colorCompletedArgb,
      colorDeferredArgb: colorDeferredArgb ?? this.colorDeferredArgb,
      colorImportantArgb: colorImportantArgb ?? this.colorImportantArgb,
      colorHardArgb: colorHardArgb ?? this.colorHardArgb,
      welcomeExperienceCompleted:
          welcomeExperienceCompleted ?? this.welcomeExperienceCompleted,
      entryEditorSplitFields:
          entryEditorSplitFields ?? this.entryEditorSplitFields,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (morningMinutesFromMidnight.present) {
      map['morning_minutes_from_midnight'] = Variable<int>(
        morningMinutesFromMidnight.value,
      );
    }
    if (afternoonMinutesFromMidnight.present) {
      map['afternoon_minutes_from_midnight'] = Variable<int>(
        afternoonMinutesFromMidnight.value,
      );
    }
    if (eveningMinutesFromMidnight.present) {
      map['evening_minutes_from_midnight'] = Variable<int>(
        eveningMinutesFromMidnight.value,
      );
    }
    if (completeOnNotificationAction.present) {
      map['complete_on_notification_action'] = Variable<bool>(
        completeOnNotificationAction.value,
      );
    }
    if (dayCompletedMode.present) {
      map['day_completed_mode'] = Variable<int>(dayCompletedMode.value);
    }
    if (completedRowStyle.present) {
      map['completed_row_style'] = Variable<int>(completedRowStyle.value);
    }
    if (groupCarriedSection.present) {
      map['group_carried_section'] = Variable<bool>(groupCarriedSection.value);
    }
    if (dayListDensity.present) {
      map['day_list_density'] = Variable<int>(dayListDensity.value);
    }
    if (colorNormalArgb.present) {
      map['color_normal_argb'] = Variable<int>(colorNormalArgb.value);
    }
    if (colorCompletedArgb.present) {
      map['color_completed_argb'] = Variable<int>(colorCompletedArgb.value);
    }
    if (colorDeferredArgb.present) {
      map['color_deferred_argb'] = Variable<int>(colorDeferredArgb.value);
    }
    if (colorImportantArgb.present) {
      map['color_important_argb'] = Variable<int>(colorImportantArgb.value);
    }
    if (colorHardArgb.present) {
      map['color_hard_argb'] = Variable<int>(colorHardArgb.value);
    }
    if (welcomeExperienceCompleted.present) {
      map['welcome_experience_completed'] = Variable<bool>(
        welcomeExperienceCompleted.value,
      );
    }
    if (entryEditorSplitFields.present) {
      map['entry_editor_split_fields'] = Variable<bool>(
        entryEditorSplitFields.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppPreferencesTableCompanion(')
          ..write('id: $id, ')
          ..write('morningMinutesFromMidnight: $morningMinutesFromMidnight, ')
          ..write(
            'afternoonMinutesFromMidnight: $afternoonMinutesFromMidnight, ',
          )
          ..write('eveningMinutesFromMidnight: $eveningMinutesFromMidnight, ')
          ..write(
            'completeOnNotificationAction: $completeOnNotificationAction, ',
          )
          ..write('dayCompletedMode: $dayCompletedMode, ')
          ..write('completedRowStyle: $completedRowStyle, ')
          ..write('groupCarriedSection: $groupCarriedSection, ')
          ..write('dayListDensity: $dayListDensity, ')
          ..write('colorNormalArgb: $colorNormalArgb, ')
          ..write('colorCompletedArgb: $colorCompletedArgb, ')
          ..write('colorDeferredArgb: $colorDeferredArgb, ')
          ..write('colorImportantArgb: $colorImportantArgb, ')
          ..write('colorHardArgb: $colorHardArgb, ')
          ..write('welcomeExperienceCompleted: $welcomeExperienceCompleted, ')
          ..write('entryEditorSplitFields: $entryEditorSplitFields, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SavedWifiPlacesTable extends SavedWifiPlaces
    with TableInfo<$SavedWifiPlacesTable, SavedWifiPlaceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedWifiPlacesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ssidMeta = const VerificationMeta('ssid');
  @override
  late final GeneratedColumn<String> ssid = GeneratedColumn<String>(
    'ssid',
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
  List<GeneratedColumn> get $columns => [id, label, ssid, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_wifi_places';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedWifiPlaceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('ssid')) {
      context.handle(
        _ssidMeta,
        ssid.isAcceptableOrUnknown(data['ssid']!, _ssidMeta),
      );
    } else if (isInserting) {
      context.missing(_ssidMeta);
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
  SavedWifiPlaceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedWifiPlaceRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      ssid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ssid'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SavedWifiPlacesTable createAlias(String alias) {
    return $SavedWifiPlacesTable(attachedDatabase, alias);
  }
}

class SavedWifiPlaceRow extends DataClass
    implements Insertable<SavedWifiPlaceRow> {
  final String id;
  final String label;
  final String ssid;
  final DateTime createdAt;
  const SavedWifiPlaceRow({
    required this.id,
    required this.label,
    required this.ssid,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['label'] = Variable<String>(label);
    map['ssid'] = Variable<String>(ssid);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SavedWifiPlacesCompanion toCompanion(bool nullToAbsent) {
    return SavedWifiPlacesCompanion(
      id: Value(id),
      label: Value(label),
      ssid: Value(ssid),
      createdAt: Value(createdAt),
    );
  }

  factory SavedWifiPlaceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedWifiPlaceRow(
      id: serializer.fromJson<String>(json['id']),
      label: serializer.fromJson<String>(json['label']),
      ssid: serializer.fromJson<String>(json['ssid']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'label': serializer.toJson<String>(label),
      'ssid': serializer.toJson<String>(ssid),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SavedWifiPlaceRow copyWith({
    String? id,
    String? label,
    String? ssid,
    DateTime? createdAt,
  }) => SavedWifiPlaceRow(
    id: id ?? this.id,
    label: label ?? this.label,
    ssid: ssid ?? this.ssid,
    createdAt: createdAt ?? this.createdAt,
  );
  SavedWifiPlaceRow copyWithCompanion(SavedWifiPlacesCompanion data) {
    return SavedWifiPlaceRow(
      id: data.id.present ? data.id.value : this.id,
      label: data.label.present ? data.label.value : this.label,
      ssid: data.ssid.present ? data.ssid.value : this.ssid,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedWifiPlaceRow(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('ssid: $ssid, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, label, ssid, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedWifiPlaceRow &&
          other.id == this.id &&
          other.label == this.label &&
          other.ssid == this.ssid &&
          other.createdAt == this.createdAt);
}

class SavedWifiPlacesCompanion extends UpdateCompanion<SavedWifiPlaceRow> {
  final Value<String> id;
  final Value<String> label;
  final Value<String> ssid;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const SavedWifiPlacesCompanion({
    this.id = const Value.absent(),
    this.label = const Value.absent(),
    this.ssid = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SavedWifiPlacesCompanion.insert({
    required String id,
    required String label,
    required String ssid,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       label = Value(label),
       ssid = Value(ssid),
       createdAt = Value(createdAt);
  static Insertable<SavedWifiPlaceRow> custom({
    Expression<String>? id,
    Expression<String>? label,
    Expression<String>? ssid,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (label != null) 'label': label,
      if (ssid != null) 'ssid': ssid,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SavedWifiPlacesCompanion copyWith({
    Value<String>? id,
    Value<String>? label,
    Value<String>? ssid,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return SavedWifiPlacesCompanion(
      id: id ?? this.id,
      label: label ?? this.label,
      ssid: ssid ?? this.ssid,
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
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (ssid.present) {
      map['ssid'] = Variable<String>(ssid.value);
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
    return (StringBuffer('SavedWifiPlacesCompanion(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('ssid: $ssid, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $JournalBooksTable journalBooks = $JournalBooksTable(this);
  late final $JournalEntriesTable journalEntries = $JournalEntriesTable(this);
  late final $ReminderRulesTable reminderRules = $ReminderRulesTable(this);
  late final $ReminderSnoozesTable reminderSnoozes = $ReminderSnoozesTable(
    this,
  );
  late final $ReminderEventRuntimeStatesTable reminderEventRuntimeStates =
      $ReminderEventRuntimeStatesTable(this);
  late final $ReminderEngineMetadataTableTable reminderEngineMetadataTable =
      $ReminderEngineMetadataTableTable(this);
  late final $KnownWifiNetworksTable knownWifiNetworks =
      $KnownWifiNetworksTable(this);
  late final $RecurrenceRulesTable recurrenceRules = $RecurrenceRulesTable(
    this,
  );
  late final $EntryOccurrenceCompletionsTable entryOccurrenceCompletions =
      $EntryOccurrenceCompletionsTable(this);
  late final $EntryOccurrenceSuppressionsTable entryOccurrenceSuppressions =
      $EntryOccurrenceSuppressionsTable(this);
  late final $AttachmentsTable attachments = $AttachmentsTable(this);
  late final $ChecklistItemsTable checklistItems = $ChecklistItemsTable(this);
  late final $AppPreferencesTableTable appPreferencesTable =
      $AppPreferencesTableTable(this);
  late final $SavedWifiPlacesTable savedWifiPlaces = $SavedWifiPlacesTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    journalBooks,
    journalEntries,
    reminderRules,
    reminderSnoozes,
    reminderEventRuntimeStates,
    reminderEngineMetadataTable,
    knownWifiNetworks,
    recurrenceRules,
    entryOccurrenceCompletions,
    entryOccurrenceSuppressions,
    attachments,
    checklistItems,
    appPreferencesTable,
    savedWifiPlaces,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'journal_books',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('journal_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'journal_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reminder_rules', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'journal_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reminder_snoozes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'journal_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('reminder_event_runtime_states', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'journal_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recurrence_rules', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'journal_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('entry_occurrence_completions', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'journal_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('entry_occurrence_suppressions', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'journal_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('attachments', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'journal_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('checklist_items', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$JournalBooksTableCreateCompanionBuilder =
    JournalBooksCompanion Function({
      required String id,
      required String title,
      required int colorArgb,
      Value<bool> isVisible,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$JournalBooksTableUpdateCompanionBuilder =
    JournalBooksCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<int> colorArgb,
      Value<bool> isVisible,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$JournalBooksTableReferences
    extends BaseReferences<_$AppDatabase, $JournalBooksTable, JournalBookRow> {
  $$JournalBooksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$JournalEntriesTable, List<JournalEntryRow>>
  _journalEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.journalEntries,
    aliasName: $_aliasNameGenerator(
      db.journalBooks.id,
      db.journalEntries.bookId,
    ),
  );

  $$JournalEntriesTableProcessedTableManager get journalEntriesRefs {
    final manager = $$JournalEntriesTableTableManager(
      $_db,
      $_db.journalEntries,
    ).filter((f) => f.bookId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_journalEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$JournalBooksTableFilterComposer
    extends Composer<_$AppDatabase, $JournalBooksTable> {
  $$JournalBooksTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorArgb => $composableBuilder(
    column: $table.colorArgb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isVisible => $composableBuilder(
    column: $table.isVisible,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> journalEntriesRefs(
    Expression<bool> Function($$JournalEntriesTableFilterComposer f) f,
  ) {
    final $$JournalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.bookId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$JournalBooksTableOrderingComposer
    extends Composer<_$AppDatabase, $JournalBooksTable> {
  $$JournalBooksTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorArgb => $composableBuilder(
    column: $table.colorArgb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVisible => $composableBuilder(
    column: $table.isVisible,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$JournalBooksTableAnnotationComposer
    extends Composer<_$AppDatabase, $JournalBooksTable> {
  $$JournalBooksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get colorArgb =>
      $composableBuilder(column: $table.colorArgb, builder: (column) => column);

  GeneratedColumn<bool> get isVisible =>
      $composableBuilder(column: $table.isVisible, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> journalEntriesRefs<T extends Object>(
    Expression<T> Function($$JournalEntriesTableAnnotationComposer a) f,
  ) {
    final $$JournalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.bookId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$JournalBooksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JournalBooksTable,
          JournalBookRow,
          $$JournalBooksTableFilterComposer,
          $$JournalBooksTableOrderingComposer,
          $$JournalBooksTableAnnotationComposer,
          $$JournalBooksTableCreateCompanionBuilder,
          $$JournalBooksTableUpdateCompanionBuilder,
          (JournalBookRow, $$JournalBooksTableReferences),
          JournalBookRow,
          PrefetchHooks Function({bool journalEntriesRefs})
        > {
  $$JournalBooksTableTableManager(_$AppDatabase db, $JournalBooksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalBooksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalBooksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JournalBooksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> colorArgb = const Value.absent(),
                Value<bool> isVisible = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JournalBooksCompanion(
                id: id,
                title: title,
                colorArgb: colorArgb,
                isVisible: isVisible,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required int colorArgb,
                Value<bool> isVisible = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => JournalBooksCompanion.insert(
                id: id,
                title: title,
                colorArgb: colorArgb,
                isVisible: isVisible,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$JournalBooksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({journalEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (journalEntriesRefs) db.journalEntries,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (journalEntriesRefs)
                    await $_getPrefetchedData<
                      JournalBookRow,
                      $JournalBooksTable,
                      JournalEntryRow
                    >(
                      currentTable: table,
                      referencedTable: $$JournalBooksTableReferences
                          ._journalEntriesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$JournalBooksTableReferences(
                            db,
                            table,
                            p0,
                          ).journalEntriesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.bookId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$JournalBooksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JournalBooksTable,
      JournalBookRow,
      $$JournalBooksTableFilterComposer,
      $$JournalBooksTableOrderingComposer,
      $$JournalBooksTableAnnotationComposer,
      $$JournalBooksTableCreateCompanionBuilder,
      $$JournalBooksTableUpdateCompanionBuilder,
      (JournalBookRow, $$JournalBooksTableReferences),
      JournalBookRow,
      PrefetchHooks Function({bool journalEntriesRefs})
    >;
typedef $$JournalEntriesTableCreateCompanionBuilder =
    JournalEntriesCompanion Function({
      required String id,
      required String bookId,
      required String dayKey,
      required String title,
      Value<String?> notes,
      Value<int> manualPosition,
      Value<int?> timeOfDayMinutes,
      Value<bool> isCompleted,
      Value<DateTime?> completedAt,
      Value<int> visualStatus,
      Value<int?> colorOverride,
      Value<int> sourceType,
      Value<String?> originEntryId,
      Value<String?> parentRecurringId,
      Value<String?> carryFromDayKey,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$JournalEntriesTableUpdateCompanionBuilder =
    JournalEntriesCompanion Function({
      Value<String> id,
      Value<String> bookId,
      Value<String> dayKey,
      Value<String> title,
      Value<String?> notes,
      Value<int> manualPosition,
      Value<int?> timeOfDayMinutes,
      Value<bool> isCompleted,
      Value<DateTime?> completedAt,
      Value<int> visualStatus,
      Value<int?> colorOverride,
      Value<int> sourceType,
      Value<String?> originEntryId,
      Value<String?> parentRecurringId,
      Value<String?> carryFromDayKey,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$JournalEntriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $JournalEntriesTable, JournalEntryRow> {
  $$JournalEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JournalBooksTable _bookIdTable(_$AppDatabase db) =>
      db.journalBooks.createAlias(
        $_aliasNameGenerator(db.journalEntries.bookId, db.journalBooks.id),
      );

  $$JournalBooksTableProcessedTableManager get bookId {
    final $_column = $_itemColumn<String>('book_id')!;

    final manager = $$JournalBooksTableTableManager(
      $_db,
      $_db.journalBooks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_bookIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ReminderRulesTable, List<ReminderRuleRow>>
  _reminderRulesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reminderRules,
    aliasName: $_aliasNameGenerator(
      db.journalEntries.id,
      db.reminderRules.entryId,
    ),
  );

  $$ReminderRulesTableProcessedTableManager get reminderRulesRefs {
    final manager = $$ReminderRulesTableTableManager(
      $_db,
      $_db.reminderRules,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_reminderRulesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReminderSnoozesTable, List<ReminderSnoozeRow>>
  _reminderSnoozesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reminderSnoozes,
    aliasName: $_aliasNameGenerator(
      db.journalEntries.id,
      db.reminderSnoozes.entryId,
    ),
  );

  $$ReminderSnoozesTableProcessedTableManager get reminderSnoozesRefs {
    final manager = $$ReminderSnoozesTableTableManager(
      $_db,
      $_db.reminderSnoozes,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _reminderSnoozesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ReminderEventRuntimeStatesTable,
    List<ReminderEventRuntimeStateRow>
  >
  _reminderEventRuntimeStatesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.reminderEventRuntimeStates,
        aliasName: $_aliasNameGenerator(
          db.journalEntries.id,
          db.reminderEventRuntimeStates.entryId,
        ),
      );

  $$ReminderEventRuntimeStatesTableProcessedTableManager
  get reminderEventRuntimeStatesRefs {
    final manager = $$ReminderEventRuntimeStatesTableTableManager(
      $_db,
      $_db.reminderEventRuntimeStates,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _reminderEventRuntimeStatesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RecurrenceRulesTable, List<RecurrenceRuleRow>>
  _recurrenceRulesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.recurrenceRules,
    aliasName: $_aliasNameGenerator(
      db.journalEntries.id,
      db.recurrenceRules.templateEntryId,
    ),
  );

  $$RecurrenceRulesTableProcessedTableManager get recurrenceRulesRefs {
    final manager =
        $$RecurrenceRulesTableTableManager($_db, $_db.recurrenceRules).filter(
          (f) => f.templateEntryId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _recurrenceRulesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $EntryOccurrenceCompletionsTable,
    List<EntryOccurrenceCompletionRow>
  >
  _entryOccurrenceCompletionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.entryOccurrenceCompletions,
        aliasName: $_aliasNameGenerator(
          db.journalEntries.id,
          db.entryOccurrenceCompletions.templateEntryId,
        ),
      );

  $$EntryOccurrenceCompletionsTableProcessedTableManager
  get entryOccurrenceCompletionsRefs {
    final manager =
        $$EntryOccurrenceCompletionsTableTableManager(
          $_db,
          $_db.entryOccurrenceCompletions,
        ).filter(
          (f) => f.templateEntryId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _entryOccurrenceCompletionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $EntryOccurrenceSuppressionsTable,
    List<EntryOccurrenceSuppressionRow>
  >
  _entryOccurrenceSuppressionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.entryOccurrenceSuppressions,
        aliasName: $_aliasNameGenerator(
          db.journalEntries.id,
          db.entryOccurrenceSuppressions.templateEntryId,
        ),
      );

  $$EntryOccurrenceSuppressionsTableProcessedTableManager
  get entryOccurrenceSuppressionsRefs {
    final manager =
        $$EntryOccurrenceSuppressionsTableTableManager(
          $_db,
          $_db.entryOccurrenceSuppressions,
        ).filter(
          (f) => f.templateEntryId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _entryOccurrenceSuppressionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AttachmentsTable, List<AttachmentRow>>
  _attachmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.attachments,
    aliasName: $_aliasNameGenerator(
      db.journalEntries.id,
      db.attachments.entryId,
    ),
  );

  $$AttachmentsTableProcessedTableManager get attachmentsRefs {
    final manager = $$AttachmentsTableTableManager(
      $_db,
      $_db.attachments,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_attachmentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ChecklistItemsTable, List<ChecklistItemRow>>
  _checklistItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.checklistItems,
    aliasName: $_aliasNameGenerator(
      db.journalEntries.id,
      db.checklistItems.entryId,
    ),
  );

  $$ChecklistItemsTableProcessedTableManager get checklistItemsRefs {
    final manager = $$ChecklistItemsTableTableManager(
      $_db,
      $_db.checklistItems,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_checklistItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$JournalEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableFilterComposer({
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

  ColumnFilters<String> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get manualPosition => $composableBuilder(
    column: $table.manualPosition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timeOfDayMinutes => $composableBuilder(
    column: $table.timeOfDayMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get visualStatus => $composableBuilder(
    column: $table.visualStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorOverride => $composableBuilder(
    column: $table.colorOverride,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originEntryId => $composableBuilder(
    column: $table.originEntryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentRecurringId => $composableBuilder(
    column: $table.parentRecurringId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get carryFromDayKey => $composableBuilder(
    column: $table.carryFromDayKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$JournalBooksTableFilterComposer get bookId {
    final $$JournalBooksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bookId,
      referencedTable: $db.journalBooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalBooksTableFilterComposer(
            $db: $db,
            $table: $db.journalBooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> reminderRulesRefs(
    Expression<bool> Function($$ReminderRulesTableFilterComposer f) f,
  ) {
    final $$ReminderRulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminderRules,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReminderRulesTableFilterComposer(
            $db: $db,
            $table: $db.reminderRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> reminderSnoozesRefs(
    Expression<bool> Function($$ReminderSnoozesTableFilterComposer f) f,
  ) {
    final $$ReminderSnoozesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminderSnoozes,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReminderSnoozesTableFilterComposer(
            $db: $db,
            $table: $db.reminderSnoozes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> reminderEventRuntimeStatesRefs(
    Expression<bool> Function($$ReminderEventRuntimeStatesTableFilterComposer f)
    f,
  ) {
    final $$ReminderEventRuntimeStatesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.reminderEventRuntimeStates,
          getReferencedColumn: (t) => t.entryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ReminderEventRuntimeStatesTableFilterComposer(
                $db: $db,
                $table: $db.reminderEventRuntimeStates,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> recurrenceRulesRefs(
    Expression<bool> Function($$RecurrenceRulesTableFilterComposer f) f,
  ) {
    final $$RecurrenceRulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recurrenceRules,
      getReferencedColumn: (t) => t.templateEntryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecurrenceRulesTableFilterComposer(
            $db: $db,
            $table: $db.recurrenceRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> entryOccurrenceCompletionsRefs(
    Expression<bool> Function($$EntryOccurrenceCompletionsTableFilterComposer f)
    f,
  ) {
    final $$EntryOccurrenceCompletionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.entryOccurrenceCompletions,
          getReferencedColumn: (t) => t.templateEntryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EntryOccurrenceCompletionsTableFilterComposer(
                $db: $db,
                $table: $db.entryOccurrenceCompletions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> entryOccurrenceSuppressionsRefs(
    Expression<bool> Function(
      $$EntryOccurrenceSuppressionsTableFilterComposer f,
    )
    f,
  ) {
    final $$EntryOccurrenceSuppressionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.entryOccurrenceSuppressions,
          getReferencedColumn: (t) => t.templateEntryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EntryOccurrenceSuppressionsTableFilterComposer(
                $db: $db,
                $table: $db.entryOccurrenceSuppressions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> attachmentsRefs(
    Expression<bool> Function($$AttachmentsTableFilterComposer f) f,
  ) {
    final $$AttachmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attachments,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AttachmentsTableFilterComposer(
            $db: $db,
            $table: $db.attachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> checklistItemsRefs(
    Expression<bool> Function($$ChecklistItemsTableFilterComposer f) f,
  ) {
    final $$ChecklistItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.checklistItems,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChecklistItemsTableFilterComposer(
            $db: $db,
            $table: $db.checklistItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$JournalEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get manualPosition => $composableBuilder(
    column: $table.manualPosition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timeOfDayMinutes => $composableBuilder(
    column: $table.timeOfDayMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get visualStatus => $composableBuilder(
    column: $table.visualStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorOverride => $composableBuilder(
    column: $table.colorOverride,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originEntryId => $composableBuilder(
    column: $table.originEntryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentRecurringId => $composableBuilder(
    column: $table.parentRecurringId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get carryFromDayKey => $composableBuilder(
    column: $table.carryFromDayKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$JournalBooksTableOrderingComposer get bookId {
    final $$JournalBooksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bookId,
      referencedTable: $db.journalBooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalBooksTableOrderingComposer(
            $db: $db,
            $table: $db.journalBooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$JournalEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dayKey =>
      $composableBuilder(column: $table.dayKey, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get manualPosition => $composableBuilder(
    column: $table.manualPosition,
    builder: (column) => column,
  );

  GeneratedColumn<int> get timeOfDayMinutes => $composableBuilder(
    column: $table.timeOfDayMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get visualStatus => $composableBuilder(
    column: $table.visualStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get colorOverride => $composableBuilder(
    column: $table.colorOverride,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get originEntryId => $composableBuilder(
    column: $table.originEntryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parentRecurringId => $composableBuilder(
    column: $table.parentRecurringId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get carryFromDayKey => $composableBuilder(
    column: $table.carryFromDayKey,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$JournalBooksTableAnnotationComposer get bookId {
    final $$JournalBooksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bookId,
      referencedTable: $db.journalBooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalBooksTableAnnotationComposer(
            $db: $db,
            $table: $db.journalBooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> reminderRulesRefs<T extends Object>(
    Expression<T> Function($$ReminderRulesTableAnnotationComposer a) f,
  ) {
    final $$ReminderRulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminderRules,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReminderRulesTableAnnotationComposer(
            $db: $db,
            $table: $db.reminderRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> reminderSnoozesRefs<T extends Object>(
    Expression<T> Function($$ReminderSnoozesTableAnnotationComposer a) f,
  ) {
    final $$ReminderSnoozesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminderSnoozes,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReminderSnoozesTableAnnotationComposer(
            $db: $db,
            $table: $db.reminderSnoozes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> reminderEventRuntimeStatesRefs<T extends Object>(
    Expression<T> Function(
      $$ReminderEventRuntimeStatesTableAnnotationComposer a,
    )
    f,
  ) {
    final $$ReminderEventRuntimeStatesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.reminderEventRuntimeStates,
          getReferencedColumn: (t) => t.entryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ReminderEventRuntimeStatesTableAnnotationComposer(
                $db: $db,
                $table: $db.reminderEventRuntimeStates,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> recurrenceRulesRefs<T extends Object>(
    Expression<T> Function($$RecurrenceRulesTableAnnotationComposer a) f,
  ) {
    final $$RecurrenceRulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recurrenceRules,
      getReferencedColumn: (t) => t.templateEntryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecurrenceRulesTableAnnotationComposer(
            $db: $db,
            $table: $db.recurrenceRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> entryOccurrenceCompletionsRefs<T extends Object>(
    Expression<T> Function(
      $$EntryOccurrenceCompletionsTableAnnotationComposer a,
    )
    f,
  ) {
    final $$EntryOccurrenceCompletionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.entryOccurrenceCompletions,
          getReferencedColumn: (t) => t.templateEntryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EntryOccurrenceCompletionsTableAnnotationComposer(
                $db: $db,
                $table: $db.entryOccurrenceCompletions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> entryOccurrenceSuppressionsRefs<T extends Object>(
    Expression<T> Function(
      $$EntryOccurrenceSuppressionsTableAnnotationComposer a,
    )
    f,
  ) {
    final $$EntryOccurrenceSuppressionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.entryOccurrenceSuppressions,
          getReferencedColumn: (t) => t.templateEntryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EntryOccurrenceSuppressionsTableAnnotationComposer(
                $db: $db,
                $table: $db.entryOccurrenceSuppressions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> attachmentsRefs<T extends Object>(
    Expression<T> Function($$AttachmentsTableAnnotationComposer a) f,
  ) {
    final $$AttachmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attachments,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AttachmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.attachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> checklistItemsRefs<T extends Object>(
    Expression<T> Function($$ChecklistItemsTableAnnotationComposer a) f,
  ) {
    final $$ChecklistItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.checklistItems,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChecklistItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.checklistItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$JournalEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JournalEntriesTable,
          JournalEntryRow,
          $$JournalEntriesTableFilterComposer,
          $$JournalEntriesTableOrderingComposer,
          $$JournalEntriesTableAnnotationComposer,
          $$JournalEntriesTableCreateCompanionBuilder,
          $$JournalEntriesTableUpdateCompanionBuilder,
          (JournalEntryRow, $$JournalEntriesTableReferences),
          JournalEntryRow,
          PrefetchHooks Function({
            bool bookId,
            bool reminderRulesRefs,
            bool reminderSnoozesRefs,
            bool reminderEventRuntimeStatesRefs,
            bool recurrenceRulesRefs,
            bool entryOccurrenceCompletionsRefs,
            bool entryOccurrenceSuppressionsRefs,
            bool attachmentsRefs,
            bool checklistItemsRefs,
          })
        > {
  $$JournalEntriesTableTableManager(
    _$AppDatabase db,
    $JournalEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JournalEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> bookId = const Value.absent(),
                Value<String> dayKey = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> manualPosition = const Value.absent(),
                Value<int?> timeOfDayMinutes = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> visualStatus = const Value.absent(),
                Value<int?> colorOverride = const Value.absent(),
                Value<int> sourceType = const Value.absent(),
                Value<String?> originEntryId = const Value.absent(),
                Value<String?> parentRecurringId = const Value.absent(),
                Value<String?> carryFromDayKey = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JournalEntriesCompanion(
                id: id,
                bookId: bookId,
                dayKey: dayKey,
                title: title,
                notes: notes,
                manualPosition: manualPosition,
                timeOfDayMinutes: timeOfDayMinutes,
                isCompleted: isCompleted,
                completedAt: completedAt,
                visualStatus: visualStatus,
                colorOverride: colorOverride,
                sourceType: sourceType,
                originEntryId: originEntryId,
                parentRecurringId: parentRecurringId,
                carryFromDayKey: carryFromDayKey,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String bookId,
                required String dayKey,
                required String title,
                Value<String?> notes = const Value.absent(),
                Value<int> manualPosition = const Value.absent(),
                Value<int?> timeOfDayMinutes = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> visualStatus = const Value.absent(),
                Value<int?> colorOverride = const Value.absent(),
                Value<int> sourceType = const Value.absent(),
                Value<String?> originEntryId = const Value.absent(),
                Value<String?> parentRecurringId = const Value.absent(),
                Value<String?> carryFromDayKey = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => JournalEntriesCompanion.insert(
                id: id,
                bookId: bookId,
                dayKey: dayKey,
                title: title,
                notes: notes,
                manualPosition: manualPosition,
                timeOfDayMinutes: timeOfDayMinutes,
                isCompleted: isCompleted,
                completedAt: completedAt,
                visualStatus: visualStatus,
                colorOverride: colorOverride,
                sourceType: sourceType,
                originEntryId: originEntryId,
                parentRecurringId: parentRecurringId,
                carryFromDayKey: carryFromDayKey,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$JournalEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                bookId = false,
                reminderRulesRefs = false,
                reminderSnoozesRefs = false,
                reminderEventRuntimeStatesRefs = false,
                recurrenceRulesRefs = false,
                entryOccurrenceCompletionsRefs = false,
                entryOccurrenceSuppressionsRefs = false,
                attachmentsRefs = false,
                checklistItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (reminderRulesRefs) db.reminderRules,
                    if (reminderSnoozesRefs) db.reminderSnoozes,
                    if (reminderEventRuntimeStatesRefs)
                      db.reminderEventRuntimeStates,
                    if (recurrenceRulesRefs) db.recurrenceRules,
                    if (entryOccurrenceCompletionsRefs)
                      db.entryOccurrenceCompletions,
                    if (entryOccurrenceSuppressionsRefs)
                      db.entryOccurrenceSuppressions,
                    if (attachmentsRefs) db.attachments,
                    if (checklistItemsRefs) db.checklistItems,
                  ],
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
                        if (bookId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.bookId,
                                    referencedTable:
                                        $$JournalEntriesTableReferences
                                            ._bookIdTable(db),
                                    referencedColumn:
                                        $$JournalEntriesTableReferences
                                            ._bookIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (reminderRulesRefs)
                        await $_getPrefetchedData<
                          JournalEntryRow,
                          $JournalEntriesTable,
                          ReminderRuleRow
                        >(
                          currentTable: table,
                          referencedTable: $$JournalEntriesTableReferences
                              ._reminderRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$JournalEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).reminderRulesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.entryId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (reminderSnoozesRefs)
                        await $_getPrefetchedData<
                          JournalEntryRow,
                          $JournalEntriesTable,
                          ReminderSnoozeRow
                        >(
                          currentTable: table,
                          referencedTable: $$JournalEntriesTableReferences
                              ._reminderSnoozesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$JournalEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).reminderSnoozesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.entryId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (reminderEventRuntimeStatesRefs)
                        await $_getPrefetchedData<
                          JournalEntryRow,
                          $JournalEntriesTable,
                          ReminderEventRuntimeStateRow
                        >(
                          currentTable: table,
                          referencedTable: $$JournalEntriesTableReferences
                              ._reminderEventRuntimeStatesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$JournalEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).reminderEventRuntimeStatesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.entryId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (recurrenceRulesRefs)
                        await $_getPrefetchedData<
                          JournalEntryRow,
                          $JournalEntriesTable,
                          RecurrenceRuleRow
                        >(
                          currentTable: table,
                          referencedTable: $$JournalEntriesTableReferences
                              ._recurrenceRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$JournalEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).recurrenceRulesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.templateEntryId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (entryOccurrenceCompletionsRefs)
                        await $_getPrefetchedData<
                          JournalEntryRow,
                          $JournalEntriesTable,
                          EntryOccurrenceCompletionRow
                        >(
                          currentTable: table,
                          referencedTable: $$JournalEntriesTableReferences
                              ._entryOccurrenceCompletionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$JournalEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).entryOccurrenceCompletionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.templateEntryId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (entryOccurrenceSuppressionsRefs)
                        await $_getPrefetchedData<
                          JournalEntryRow,
                          $JournalEntriesTable,
                          EntryOccurrenceSuppressionRow
                        >(
                          currentTable: table,
                          referencedTable: $$JournalEntriesTableReferences
                              ._entryOccurrenceSuppressionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$JournalEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).entryOccurrenceSuppressionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.templateEntryId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (attachmentsRefs)
                        await $_getPrefetchedData<
                          JournalEntryRow,
                          $JournalEntriesTable,
                          AttachmentRow
                        >(
                          currentTable: table,
                          referencedTable: $$JournalEntriesTableReferences
                              ._attachmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$JournalEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).attachmentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.entryId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (checklistItemsRefs)
                        await $_getPrefetchedData<
                          JournalEntryRow,
                          $JournalEntriesTable,
                          ChecklistItemRow
                        >(
                          currentTable: table,
                          referencedTable: $$JournalEntriesTableReferences
                              ._checklistItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$JournalEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).checklistItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.entryId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$JournalEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JournalEntriesTable,
      JournalEntryRow,
      $$JournalEntriesTableFilterComposer,
      $$JournalEntriesTableOrderingComposer,
      $$JournalEntriesTableAnnotationComposer,
      $$JournalEntriesTableCreateCompanionBuilder,
      $$JournalEntriesTableUpdateCompanionBuilder,
      (JournalEntryRow, $$JournalEntriesTableReferences),
      JournalEntryRow,
      PrefetchHooks Function({
        bool bookId,
        bool reminderRulesRefs,
        bool reminderSnoozesRefs,
        bool reminderEventRuntimeStatesRefs,
        bool recurrenceRulesRefs,
        bool entryOccurrenceCompletionsRefs,
        bool entryOccurrenceSuppressionsRefs,
        bool attachmentsRefs,
        bool checklistItemsRefs,
      })
    >;
typedef $$ReminderRulesTableCreateCompanionBuilder =
    ReminderRulesCompanion Function({
      required String id,
      required String entryId,
      required int kind,
      required String payloadJson,
      Value<bool> isEnabled,
      Value<int> sortOrder,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$ReminderRulesTableUpdateCompanionBuilder =
    ReminderRulesCompanion Function({
      Value<String> id,
      Value<String> entryId,
      Value<int> kind,
      Value<String> payloadJson,
      Value<bool> isEnabled,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$ReminderRulesTableReferences
    extends
        BaseReferences<_$AppDatabase, $ReminderRulesTable, ReminderRuleRow> {
  $$ReminderRulesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JournalEntriesTable _entryIdTable(_$AppDatabase db) =>
      db.journalEntries.createAlias(
        $_aliasNameGenerator(db.reminderRules.entryId, db.journalEntries.id),
      );

  $$JournalEntriesTableProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $$JournalEntriesTableTableManager(
      $_db,
      $_db.journalEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReminderRulesTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderRulesTable> {
  $$ReminderRulesTableFilterComposer({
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

  ColumnFilters<int> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$JournalEntriesTableFilterComposer get entryId {
    final $$JournalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderRulesTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderRulesTable> {
  $$ReminderRulesTableOrderingComposer({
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

  ColumnOrderings<int> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$JournalEntriesTableOrderingComposer get entryId {
    final $$JournalEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderRulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderRulesTable> {
  $$ReminderRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$JournalEntriesTableAnnotationComposer get entryId {
    final $$JournalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderRulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderRulesTable,
          ReminderRuleRow,
          $$ReminderRulesTableFilterComposer,
          $$ReminderRulesTableOrderingComposer,
          $$ReminderRulesTableAnnotationComposer,
          $$ReminderRulesTableCreateCompanionBuilder,
          $$ReminderRulesTableUpdateCompanionBuilder,
          (ReminderRuleRow, $$ReminderRulesTableReferences),
          ReminderRuleRow,
          PrefetchHooks Function({bool entryId})
        > {
  $$ReminderRulesTableTableManager(_$AppDatabase db, $ReminderRulesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderRulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReminderRulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReminderRulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> entryId = const Value.absent(),
                Value<int> kind = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReminderRulesCompanion(
                id: id,
                entryId: entryId,
                kind: kind,
                payloadJson: payloadJson,
                isEnabled: isEnabled,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String entryId,
                required int kind,
                required String payloadJson,
                Value<bool> isEnabled = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ReminderRulesCompanion.insert(
                id: id,
                entryId: entryId,
                kind: kind,
                payloadJson: payloadJson,
                isEnabled: isEnabled,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ReminderRulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false}) {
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
                    if (entryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.entryId,
                                referencedTable: $$ReminderRulesTableReferences
                                    ._entryIdTable(db),
                                referencedColumn: $$ReminderRulesTableReferences
                                    ._entryIdTable(db)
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

typedef $$ReminderRulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderRulesTable,
      ReminderRuleRow,
      $$ReminderRulesTableFilterComposer,
      $$ReminderRulesTableOrderingComposer,
      $$ReminderRulesTableAnnotationComposer,
      $$ReminderRulesTableCreateCompanionBuilder,
      $$ReminderRulesTableUpdateCompanionBuilder,
      (ReminderRuleRow, $$ReminderRulesTableReferences),
      ReminderRuleRow,
      PrefetchHooks Function({bool entryId})
    >;
typedef $$ReminderSnoozesTableCreateCompanionBuilder =
    ReminderSnoozesCompanion Function({
      required String entryId,
      required DateTime untilUtc,
      Value<int?> presetKind,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$ReminderSnoozesTableUpdateCompanionBuilder =
    ReminderSnoozesCompanion Function({
      Value<String> entryId,
      Value<DateTime> untilUtc,
      Value<int?> presetKind,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$ReminderSnoozesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ReminderSnoozesTable,
          ReminderSnoozeRow
        > {
  $$ReminderSnoozesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JournalEntriesTable _entryIdTable(_$AppDatabase db) =>
      db.journalEntries.createAlias(
        $_aliasNameGenerator(db.reminderSnoozes.entryId, db.journalEntries.id),
      );

  $$JournalEntriesTableProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $$JournalEntriesTableTableManager(
      $_db,
      $_db.journalEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReminderSnoozesTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderSnoozesTable> {
  $$ReminderSnoozesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get untilUtc => $composableBuilder(
    column: $table.untilUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get presetKind => $composableBuilder(
    column: $table.presetKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$JournalEntriesTableFilterComposer get entryId {
    final $$JournalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderSnoozesTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderSnoozesTable> {
  $$ReminderSnoozesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get untilUtc => $composableBuilder(
    column: $table.untilUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get presetKind => $composableBuilder(
    column: $table.presetKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$JournalEntriesTableOrderingComposer get entryId {
    final $$JournalEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderSnoozesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderSnoozesTable> {
  $$ReminderSnoozesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get untilUtc =>
      $composableBuilder(column: $table.untilUtc, builder: (column) => column);

  GeneratedColumn<int> get presetKind => $composableBuilder(
    column: $table.presetKind,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$JournalEntriesTableAnnotationComposer get entryId {
    final $$JournalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderSnoozesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderSnoozesTable,
          ReminderSnoozeRow,
          $$ReminderSnoozesTableFilterComposer,
          $$ReminderSnoozesTableOrderingComposer,
          $$ReminderSnoozesTableAnnotationComposer,
          $$ReminderSnoozesTableCreateCompanionBuilder,
          $$ReminderSnoozesTableUpdateCompanionBuilder,
          (ReminderSnoozeRow, $$ReminderSnoozesTableReferences),
          ReminderSnoozeRow,
          PrefetchHooks Function({bool entryId})
        > {
  $$ReminderSnoozesTableTableManager(
    _$AppDatabase db,
    $ReminderSnoozesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderSnoozesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReminderSnoozesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReminderSnoozesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entryId = const Value.absent(),
                Value<DateTime> untilUtc = const Value.absent(),
                Value<int?> presetKind = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReminderSnoozesCompanion(
                entryId: entryId,
                untilUtc: untilUtc,
                presetKind: presetKind,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entryId,
                required DateTime untilUtc,
                Value<int?> presetKind = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ReminderSnoozesCompanion.insert(
                entryId: entryId,
                untilUtc: untilUtc,
                presetKind: presetKind,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ReminderSnoozesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false}) {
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
                    if (entryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.entryId,
                                referencedTable:
                                    $$ReminderSnoozesTableReferences
                                        ._entryIdTable(db),
                                referencedColumn:
                                    $$ReminderSnoozesTableReferences
                                        ._entryIdTable(db)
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

typedef $$ReminderSnoozesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderSnoozesTable,
      ReminderSnoozeRow,
      $$ReminderSnoozesTableFilterComposer,
      $$ReminderSnoozesTableOrderingComposer,
      $$ReminderSnoozesTableAnnotationComposer,
      $$ReminderSnoozesTableCreateCompanionBuilder,
      $$ReminderSnoozesTableUpdateCompanionBuilder,
      (ReminderSnoozeRow, $$ReminderSnoozesTableReferences),
      ReminderSnoozeRow,
      PrefetchHooks Function({bool entryId})
    >;
typedef $$ReminderEventRuntimeStatesTableCreateCompanionBuilder =
    ReminderEventRuntimeStatesCompanion Function({
      required String entryId,
      Value<bool?> wifiOnTarget,
      Value<String?> wifiPendingKind,
      Value<DateTime?> wifiPendingDeadlineUtc,
      Value<DateTime?> wifiLastFiredAtUtc,
      Value<bool?> geoInside,
      Value<String?> geoPendingKind,
      Value<DateTime?> geoPendingDeadlineUtc,
      Value<DateTime?> geoLastFiredAtUtc,
      required DateTime updatedAtUtc,
      Value<int> rowid,
    });
typedef $$ReminderEventRuntimeStatesTableUpdateCompanionBuilder =
    ReminderEventRuntimeStatesCompanion Function({
      Value<String> entryId,
      Value<bool?> wifiOnTarget,
      Value<String?> wifiPendingKind,
      Value<DateTime?> wifiPendingDeadlineUtc,
      Value<DateTime?> wifiLastFiredAtUtc,
      Value<bool?> geoInside,
      Value<String?> geoPendingKind,
      Value<DateTime?> geoPendingDeadlineUtc,
      Value<DateTime?> geoLastFiredAtUtc,
      Value<DateTime> updatedAtUtc,
      Value<int> rowid,
    });

final class $$ReminderEventRuntimeStatesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ReminderEventRuntimeStatesTable,
          ReminderEventRuntimeStateRow
        > {
  $$ReminderEventRuntimeStatesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JournalEntriesTable _entryIdTable(_$AppDatabase db) =>
      db.journalEntries.createAlias(
        $_aliasNameGenerator(
          db.reminderEventRuntimeStates.entryId,
          db.journalEntries.id,
        ),
      );

  $$JournalEntriesTableProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $$JournalEntriesTableTableManager(
      $_db,
      $_db.journalEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReminderEventRuntimeStatesTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderEventRuntimeStatesTable> {
  $$ReminderEventRuntimeStatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get wifiOnTarget => $composableBuilder(
    column: $table.wifiOnTarget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get wifiPendingKind => $composableBuilder(
    column: $table.wifiPendingKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get wifiPendingDeadlineUtc => $composableBuilder(
    column: $table.wifiPendingDeadlineUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get wifiLastFiredAtUtc => $composableBuilder(
    column: $table.wifiLastFiredAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get geoInside => $composableBuilder(
    column: $table.geoInside,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get geoPendingKind => $composableBuilder(
    column: $table.geoPendingKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get geoPendingDeadlineUtc => $composableBuilder(
    column: $table.geoPendingDeadlineUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get geoLastFiredAtUtc => $composableBuilder(
    column: $table.geoLastFiredAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$JournalEntriesTableFilterComposer get entryId {
    final $$JournalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderEventRuntimeStatesTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderEventRuntimeStatesTable> {
  $$ReminderEventRuntimeStatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get wifiOnTarget => $composableBuilder(
    column: $table.wifiOnTarget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get wifiPendingKind => $composableBuilder(
    column: $table.wifiPendingKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get wifiPendingDeadlineUtc => $composableBuilder(
    column: $table.wifiPendingDeadlineUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get wifiLastFiredAtUtc => $composableBuilder(
    column: $table.wifiLastFiredAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get geoInside => $composableBuilder(
    column: $table.geoInside,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get geoPendingKind => $composableBuilder(
    column: $table.geoPendingKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get geoPendingDeadlineUtc => $composableBuilder(
    column: $table.geoPendingDeadlineUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get geoLastFiredAtUtc => $composableBuilder(
    column: $table.geoLastFiredAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$JournalEntriesTableOrderingComposer get entryId {
    final $$JournalEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderEventRuntimeStatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderEventRuntimeStatesTable> {
  $$ReminderEventRuntimeStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get wifiOnTarget => $composableBuilder(
    column: $table.wifiOnTarget,
    builder: (column) => column,
  );

  GeneratedColumn<String> get wifiPendingKind => $composableBuilder(
    column: $table.wifiPendingKind,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get wifiPendingDeadlineUtc => $composableBuilder(
    column: $table.wifiPendingDeadlineUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get wifiLastFiredAtUtc => $composableBuilder(
    column: $table.wifiLastFiredAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get geoInside =>
      $composableBuilder(column: $table.geoInside, builder: (column) => column);

  GeneratedColumn<String> get geoPendingKind => $composableBuilder(
    column: $table.geoPendingKind,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get geoPendingDeadlineUtc => $composableBuilder(
    column: $table.geoPendingDeadlineUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get geoLastFiredAtUtc => $composableBuilder(
    column: $table.geoLastFiredAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  $$JournalEntriesTableAnnotationComposer get entryId {
    final $$JournalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderEventRuntimeStatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderEventRuntimeStatesTable,
          ReminderEventRuntimeStateRow,
          $$ReminderEventRuntimeStatesTableFilterComposer,
          $$ReminderEventRuntimeStatesTableOrderingComposer,
          $$ReminderEventRuntimeStatesTableAnnotationComposer,
          $$ReminderEventRuntimeStatesTableCreateCompanionBuilder,
          $$ReminderEventRuntimeStatesTableUpdateCompanionBuilder,
          (
            ReminderEventRuntimeStateRow,
            $$ReminderEventRuntimeStatesTableReferences,
          ),
          ReminderEventRuntimeStateRow,
          PrefetchHooks Function({bool entryId})
        > {
  $$ReminderEventRuntimeStatesTableTableManager(
    _$AppDatabase db,
    $ReminderEventRuntimeStatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderEventRuntimeStatesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ReminderEventRuntimeStatesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ReminderEventRuntimeStatesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> entryId = const Value.absent(),
                Value<bool?> wifiOnTarget = const Value.absent(),
                Value<String?> wifiPendingKind = const Value.absent(),
                Value<DateTime?> wifiPendingDeadlineUtc = const Value.absent(),
                Value<DateTime?> wifiLastFiredAtUtc = const Value.absent(),
                Value<bool?> geoInside = const Value.absent(),
                Value<String?> geoPendingKind = const Value.absent(),
                Value<DateTime?> geoPendingDeadlineUtc = const Value.absent(),
                Value<DateTime?> geoLastFiredAtUtc = const Value.absent(),
                Value<DateTime> updatedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReminderEventRuntimeStatesCompanion(
                entryId: entryId,
                wifiOnTarget: wifiOnTarget,
                wifiPendingKind: wifiPendingKind,
                wifiPendingDeadlineUtc: wifiPendingDeadlineUtc,
                wifiLastFiredAtUtc: wifiLastFiredAtUtc,
                geoInside: geoInside,
                geoPendingKind: geoPendingKind,
                geoPendingDeadlineUtc: geoPendingDeadlineUtc,
                geoLastFiredAtUtc: geoLastFiredAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entryId,
                Value<bool?> wifiOnTarget = const Value.absent(),
                Value<String?> wifiPendingKind = const Value.absent(),
                Value<DateTime?> wifiPendingDeadlineUtc = const Value.absent(),
                Value<DateTime?> wifiLastFiredAtUtc = const Value.absent(),
                Value<bool?> geoInside = const Value.absent(),
                Value<String?> geoPendingKind = const Value.absent(),
                Value<DateTime?> geoPendingDeadlineUtc = const Value.absent(),
                Value<DateTime?> geoLastFiredAtUtc = const Value.absent(),
                required DateTime updatedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => ReminderEventRuntimeStatesCompanion.insert(
                entryId: entryId,
                wifiOnTarget: wifiOnTarget,
                wifiPendingKind: wifiPendingKind,
                wifiPendingDeadlineUtc: wifiPendingDeadlineUtc,
                wifiLastFiredAtUtc: wifiLastFiredAtUtc,
                geoInside: geoInside,
                geoPendingKind: geoPendingKind,
                geoPendingDeadlineUtc: geoPendingDeadlineUtc,
                geoLastFiredAtUtc: geoLastFiredAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ReminderEventRuntimeStatesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false}) {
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
                    if (entryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.entryId,
                                referencedTable:
                                    $$ReminderEventRuntimeStatesTableReferences
                                        ._entryIdTable(db),
                                referencedColumn:
                                    $$ReminderEventRuntimeStatesTableReferences
                                        ._entryIdTable(db)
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

typedef $$ReminderEventRuntimeStatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderEventRuntimeStatesTable,
      ReminderEventRuntimeStateRow,
      $$ReminderEventRuntimeStatesTableFilterComposer,
      $$ReminderEventRuntimeStatesTableOrderingComposer,
      $$ReminderEventRuntimeStatesTableAnnotationComposer,
      $$ReminderEventRuntimeStatesTableCreateCompanionBuilder,
      $$ReminderEventRuntimeStatesTableUpdateCompanionBuilder,
      (
        ReminderEventRuntimeStateRow,
        $$ReminderEventRuntimeStatesTableReferences,
      ),
      ReminderEventRuntimeStateRow,
      PrefetchHooks Function({bool entryId})
    >;
typedef $$ReminderEngineMetadataTableTableCreateCompanionBuilder =
    ReminderEngineMetadataTableCompanion Function({
      required String id,
      Value<DateTime?> lastAndroidBootRescheduleUtc,
      Value<DateTime?> lastForegroundRecoveryUtc,
      Value<bool> monitoringGapDetected,
      Value<String?> monitoringGapNoteRu,
      Value<int> nativeGeofenceSlotsRegistered,
      Value<String?> lastLifecycleRecoveryReason,
      Value<int> rowid,
    });
typedef $$ReminderEngineMetadataTableTableUpdateCompanionBuilder =
    ReminderEngineMetadataTableCompanion Function({
      Value<String> id,
      Value<DateTime?> lastAndroidBootRescheduleUtc,
      Value<DateTime?> lastForegroundRecoveryUtc,
      Value<bool> monitoringGapDetected,
      Value<String?> monitoringGapNoteRu,
      Value<int> nativeGeofenceSlotsRegistered,
      Value<String?> lastLifecycleRecoveryReason,
      Value<int> rowid,
    });

class $$ReminderEngineMetadataTableTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderEngineMetadataTableTable> {
  $$ReminderEngineMetadataTableTableFilterComposer({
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

  ColumnFilters<DateTime> get lastAndroidBootRescheduleUtc =>
      $composableBuilder(
        column: $table.lastAndroidBootRescheduleUtc,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<DateTime> get lastForegroundRecoveryUtc => $composableBuilder(
    column: $table.lastForegroundRecoveryUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get monitoringGapDetected => $composableBuilder(
    column: $table.monitoringGapDetected,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get monitoringGapNoteRu => $composableBuilder(
    column: $table.monitoringGapNoteRu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nativeGeofenceSlotsRegistered => $composableBuilder(
    column: $table.nativeGeofenceSlotsRegistered,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastLifecycleRecoveryReason => $composableBuilder(
    column: $table.lastLifecycleRecoveryReason,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReminderEngineMetadataTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderEngineMetadataTableTable> {
  $$ReminderEngineMetadataTableTableOrderingComposer({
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

  ColumnOrderings<DateTime> get lastAndroidBootRescheduleUtc =>
      $composableBuilder(
        column: $table.lastAndroidBootRescheduleUtc,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<DateTime> get lastForegroundRecoveryUtc => $composableBuilder(
    column: $table.lastForegroundRecoveryUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get monitoringGapDetected => $composableBuilder(
    column: $table.monitoringGapDetected,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get monitoringGapNoteRu => $composableBuilder(
    column: $table.monitoringGapNoteRu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nativeGeofenceSlotsRegistered => $composableBuilder(
    column: $table.nativeGeofenceSlotsRegistered,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastLifecycleRecoveryReason => $composableBuilder(
    column: $table.lastLifecycleRecoveryReason,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReminderEngineMetadataTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderEngineMetadataTableTable> {
  $$ReminderEngineMetadataTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get lastAndroidBootRescheduleUtc =>
      $composableBuilder(
        column: $table.lastAndroidBootRescheduleUtc,
        builder: (column) => column,
      );

  GeneratedColumn<DateTime> get lastForegroundRecoveryUtc => $composableBuilder(
    column: $table.lastForegroundRecoveryUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get monitoringGapDetected => $composableBuilder(
    column: $table.monitoringGapDetected,
    builder: (column) => column,
  );

  GeneratedColumn<String> get monitoringGapNoteRu => $composableBuilder(
    column: $table.monitoringGapNoteRu,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nativeGeofenceSlotsRegistered => $composableBuilder(
    column: $table.nativeGeofenceSlotsRegistered,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastLifecycleRecoveryReason => $composableBuilder(
    column: $table.lastLifecycleRecoveryReason,
    builder: (column) => column,
  );
}

class $$ReminderEngineMetadataTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderEngineMetadataTableTable,
          ReminderEngineMetadataRow,
          $$ReminderEngineMetadataTableTableFilterComposer,
          $$ReminderEngineMetadataTableTableOrderingComposer,
          $$ReminderEngineMetadataTableTableAnnotationComposer,
          $$ReminderEngineMetadataTableTableCreateCompanionBuilder,
          $$ReminderEngineMetadataTableTableUpdateCompanionBuilder,
          (
            ReminderEngineMetadataRow,
            BaseReferences<
              _$AppDatabase,
              $ReminderEngineMetadataTableTable,
              ReminderEngineMetadataRow
            >,
          ),
          ReminderEngineMetadataRow,
          PrefetchHooks Function()
        > {
  $$ReminderEngineMetadataTableTableTableManager(
    _$AppDatabase db,
    $ReminderEngineMetadataTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderEngineMetadataTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ReminderEngineMetadataTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ReminderEngineMetadataTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime?> lastAndroidBootRescheduleUtc =
                    const Value.absent(),
                Value<DateTime?> lastForegroundRecoveryUtc =
                    const Value.absent(),
                Value<bool> monitoringGapDetected = const Value.absent(),
                Value<String?> monitoringGapNoteRu = const Value.absent(),
                Value<int> nativeGeofenceSlotsRegistered = const Value.absent(),
                Value<String?> lastLifecycleRecoveryReason =
                    const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReminderEngineMetadataTableCompanion(
                id: id,
                lastAndroidBootRescheduleUtc: lastAndroidBootRescheduleUtc,
                lastForegroundRecoveryUtc: lastForegroundRecoveryUtc,
                monitoringGapDetected: monitoringGapDetected,
                monitoringGapNoteRu: monitoringGapNoteRu,
                nativeGeofenceSlotsRegistered: nativeGeofenceSlotsRegistered,
                lastLifecycleRecoveryReason: lastLifecycleRecoveryReason,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime?> lastAndroidBootRescheduleUtc =
                    const Value.absent(),
                Value<DateTime?> lastForegroundRecoveryUtc =
                    const Value.absent(),
                Value<bool> monitoringGapDetected = const Value.absent(),
                Value<String?> monitoringGapNoteRu = const Value.absent(),
                Value<int> nativeGeofenceSlotsRegistered = const Value.absent(),
                Value<String?> lastLifecycleRecoveryReason =
                    const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReminderEngineMetadataTableCompanion.insert(
                id: id,
                lastAndroidBootRescheduleUtc: lastAndroidBootRescheduleUtc,
                lastForegroundRecoveryUtc: lastForegroundRecoveryUtc,
                monitoringGapDetected: monitoringGapDetected,
                monitoringGapNoteRu: monitoringGapNoteRu,
                nativeGeofenceSlotsRegistered: nativeGeofenceSlotsRegistered,
                lastLifecycleRecoveryReason: lastLifecycleRecoveryReason,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReminderEngineMetadataTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderEngineMetadataTableTable,
      ReminderEngineMetadataRow,
      $$ReminderEngineMetadataTableTableFilterComposer,
      $$ReminderEngineMetadataTableTableOrderingComposer,
      $$ReminderEngineMetadataTableTableAnnotationComposer,
      $$ReminderEngineMetadataTableTableCreateCompanionBuilder,
      $$ReminderEngineMetadataTableTableUpdateCompanionBuilder,
      (
        ReminderEngineMetadataRow,
        BaseReferences<
          _$AppDatabase,
          $ReminderEngineMetadataTableTable,
          ReminderEngineMetadataRow
        >,
      ),
      ReminderEngineMetadataRow,
      PrefetchHooks Function()
    >;
typedef $$KnownWifiNetworksTableCreateCompanionBuilder =
    KnownWifiNetworksCompanion Function({
      required String ssid,
      required DateTime lastUsedAt,
      Value<int> rowid,
    });
typedef $$KnownWifiNetworksTableUpdateCompanionBuilder =
    KnownWifiNetworksCompanion Function({
      Value<String> ssid,
      Value<DateTime> lastUsedAt,
      Value<int> rowid,
    });

class $$KnownWifiNetworksTableFilterComposer
    extends Composer<_$AppDatabase, $KnownWifiNetworksTable> {
  $$KnownWifiNetworksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get ssid => $composableBuilder(
    column: $table.ssid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$KnownWifiNetworksTableOrderingComposer
    extends Composer<_$AppDatabase, $KnownWifiNetworksTable> {
  $$KnownWifiNetworksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get ssid => $composableBuilder(
    column: $table.ssid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KnownWifiNetworksTableAnnotationComposer
    extends Composer<_$AppDatabase, $KnownWifiNetworksTable> {
  $$KnownWifiNetworksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get ssid =>
      $composableBuilder(column: $table.ssid, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => column,
  );
}

class $$KnownWifiNetworksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KnownWifiNetworksTable,
          KnownWifiNetworkRow,
          $$KnownWifiNetworksTableFilterComposer,
          $$KnownWifiNetworksTableOrderingComposer,
          $$KnownWifiNetworksTableAnnotationComposer,
          $$KnownWifiNetworksTableCreateCompanionBuilder,
          $$KnownWifiNetworksTableUpdateCompanionBuilder,
          (
            KnownWifiNetworkRow,
            BaseReferences<
              _$AppDatabase,
              $KnownWifiNetworksTable,
              KnownWifiNetworkRow
            >,
          ),
          KnownWifiNetworkRow,
          PrefetchHooks Function()
        > {
  $$KnownWifiNetworksTableTableManager(
    _$AppDatabase db,
    $KnownWifiNetworksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KnownWifiNetworksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KnownWifiNetworksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KnownWifiNetworksTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> ssid = const Value.absent(),
                Value<DateTime> lastUsedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KnownWifiNetworksCompanion(
                ssid: ssid,
                lastUsedAt: lastUsedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String ssid,
                required DateTime lastUsedAt,
                Value<int> rowid = const Value.absent(),
              }) => KnownWifiNetworksCompanion.insert(
                ssid: ssid,
                lastUsedAt: lastUsedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$KnownWifiNetworksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KnownWifiNetworksTable,
      KnownWifiNetworkRow,
      $$KnownWifiNetworksTableFilterComposer,
      $$KnownWifiNetworksTableOrderingComposer,
      $$KnownWifiNetworksTableAnnotationComposer,
      $$KnownWifiNetworksTableCreateCompanionBuilder,
      $$KnownWifiNetworksTableUpdateCompanionBuilder,
      (
        KnownWifiNetworkRow,
        BaseReferences<
          _$AppDatabase,
          $KnownWifiNetworksTable,
          KnownWifiNetworkRow
        >,
      ),
      KnownWifiNetworkRow,
      PrefetchHooks Function()
    >;
typedef $$RecurrenceRulesTableCreateCompanionBuilder =
    RecurrenceRulesCompanion Function({
      required String id,
      required String templateEntryId,
      required int frequency,
      Value<int> interval,
      Value<int?> byWeekdayMask,
      Value<int?> monthDay,
      Value<int?> endAfterCount,
      Value<DateTime?> endOnDate,
      Value<String?> extraJson,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$RecurrenceRulesTableUpdateCompanionBuilder =
    RecurrenceRulesCompanion Function({
      Value<String> id,
      Value<String> templateEntryId,
      Value<int> frequency,
      Value<int> interval,
      Value<int?> byWeekdayMask,
      Value<int?> monthDay,
      Value<int?> endAfterCount,
      Value<DateTime?> endOnDate,
      Value<String?> extraJson,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$RecurrenceRulesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $RecurrenceRulesTable,
          RecurrenceRuleRow
        > {
  $$RecurrenceRulesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JournalEntriesTable _templateEntryIdTable(_$AppDatabase db) =>
      db.journalEntries.createAlias(
        $_aliasNameGenerator(
          db.recurrenceRules.templateEntryId,
          db.journalEntries.id,
        ),
      );

  $$JournalEntriesTableProcessedTableManager get templateEntryId {
    final $_column = $_itemColumn<String>('template_entry_id')!;

    final manager = $$JournalEntriesTableTableManager(
      $_db,
      $_db.journalEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_templateEntryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecurrenceRulesTableFilterComposer
    extends Composer<_$AppDatabase, $RecurrenceRulesTable> {
  $$RecurrenceRulesTableFilterComposer({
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

  ColumnFilters<int> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get interval => $composableBuilder(
    column: $table.interval,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get byWeekdayMask => $composableBuilder(
    column: $table.byWeekdayMask,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monthDay => $composableBuilder(
    column: $table.monthDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endAfterCount => $composableBuilder(
    column: $table.endAfterCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endOnDate => $composableBuilder(
    column: $table.endOnDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extraJson => $composableBuilder(
    column: $table.extraJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$JournalEntriesTableFilterComposer get templateEntryId {
    final $$JournalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateEntryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecurrenceRulesTableOrderingComposer
    extends Composer<_$AppDatabase, $RecurrenceRulesTable> {
  $$RecurrenceRulesTableOrderingComposer({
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

  ColumnOrderings<int> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get interval => $composableBuilder(
    column: $table.interval,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get byWeekdayMask => $composableBuilder(
    column: $table.byWeekdayMask,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monthDay => $composableBuilder(
    column: $table.monthDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endAfterCount => $composableBuilder(
    column: $table.endAfterCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endOnDate => $composableBuilder(
    column: $table.endOnDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extraJson => $composableBuilder(
    column: $table.extraJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$JournalEntriesTableOrderingComposer get templateEntryId {
    final $$JournalEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateEntryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecurrenceRulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecurrenceRulesTable> {
  $$RecurrenceRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<int> get interval =>
      $composableBuilder(column: $table.interval, builder: (column) => column);

  GeneratedColumn<int> get byWeekdayMask => $composableBuilder(
    column: $table.byWeekdayMask,
    builder: (column) => column,
  );

  GeneratedColumn<int> get monthDay =>
      $composableBuilder(column: $table.monthDay, builder: (column) => column);

  GeneratedColumn<int> get endAfterCount => $composableBuilder(
    column: $table.endAfterCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get endOnDate =>
      $composableBuilder(column: $table.endOnDate, builder: (column) => column);

  GeneratedColumn<String> get extraJson =>
      $composableBuilder(column: $table.extraJson, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$JournalEntriesTableAnnotationComposer get templateEntryId {
    final $$JournalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateEntryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecurrenceRulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecurrenceRulesTable,
          RecurrenceRuleRow,
          $$RecurrenceRulesTableFilterComposer,
          $$RecurrenceRulesTableOrderingComposer,
          $$RecurrenceRulesTableAnnotationComposer,
          $$RecurrenceRulesTableCreateCompanionBuilder,
          $$RecurrenceRulesTableUpdateCompanionBuilder,
          (RecurrenceRuleRow, $$RecurrenceRulesTableReferences),
          RecurrenceRuleRow,
          PrefetchHooks Function({bool templateEntryId})
        > {
  $$RecurrenceRulesTableTableManager(
    _$AppDatabase db,
    $RecurrenceRulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecurrenceRulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecurrenceRulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecurrenceRulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> templateEntryId = const Value.absent(),
                Value<int> frequency = const Value.absent(),
                Value<int> interval = const Value.absent(),
                Value<int?> byWeekdayMask = const Value.absent(),
                Value<int?> monthDay = const Value.absent(),
                Value<int?> endAfterCount = const Value.absent(),
                Value<DateTime?> endOnDate = const Value.absent(),
                Value<String?> extraJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecurrenceRulesCompanion(
                id: id,
                templateEntryId: templateEntryId,
                frequency: frequency,
                interval: interval,
                byWeekdayMask: byWeekdayMask,
                monthDay: monthDay,
                endAfterCount: endAfterCount,
                endOnDate: endOnDate,
                extraJson: extraJson,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String templateEntryId,
                required int frequency,
                Value<int> interval = const Value.absent(),
                Value<int?> byWeekdayMask = const Value.absent(),
                Value<int?> monthDay = const Value.absent(),
                Value<int?> endAfterCount = const Value.absent(),
                Value<DateTime?> endOnDate = const Value.absent(),
                Value<String?> extraJson = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => RecurrenceRulesCompanion.insert(
                id: id,
                templateEntryId: templateEntryId,
                frequency: frequency,
                interval: interval,
                byWeekdayMask: byWeekdayMask,
                monthDay: monthDay,
                endAfterCount: endAfterCount,
                endOnDate: endOnDate,
                extraJson: extraJson,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RecurrenceRulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({templateEntryId = false}) {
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
                    if (templateEntryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.templateEntryId,
                                referencedTable:
                                    $$RecurrenceRulesTableReferences
                                        ._templateEntryIdTable(db),
                                referencedColumn:
                                    $$RecurrenceRulesTableReferences
                                        ._templateEntryIdTable(db)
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

typedef $$RecurrenceRulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecurrenceRulesTable,
      RecurrenceRuleRow,
      $$RecurrenceRulesTableFilterComposer,
      $$RecurrenceRulesTableOrderingComposer,
      $$RecurrenceRulesTableAnnotationComposer,
      $$RecurrenceRulesTableCreateCompanionBuilder,
      $$RecurrenceRulesTableUpdateCompanionBuilder,
      (RecurrenceRuleRow, $$RecurrenceRulesTableReferences),
      RecurrenceRuleRow,
      PrefetchHooks Function({bool templateEntryId})
    >;
typedef $$EntryOccurrenceCompletionsTableCreateCompanionBuilder =
    EntryOccurrenceCompletionsCompanion Function({
      required String id,
      required String templateEntryId,
      required String dayKey,
      required bool isCompleted,
      Value<DateTime?> completedAt,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$EntryOccurrenceCompletionsTableUpdateCompanionBuilder =
    EntryOccurrenceCompletionsCompanion Function({
      Value<String> id,
      Value<String> templateEntryId,
      Value<String> dayKey,
      Value<bool> isCompleted,
      Value<DateTime?> completedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$EntryOccurrenceCompletionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EntryOccurrenceCompletionsTable,
          EntryOccurrenceCompletionRow
        > {
  $$EntryOccurrenceCompletionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JournalEntriesTable _templateEntryIdTable(_$AppDatabase db) =>
      db.journalEntries.createAlias(
        $_aliasNameGenerator(
          db.entryOccurrenceCompletions.templateEntryId,
          db.journalEntries.id,
        ),
      );

  $$JournalEntriesTableProcessedTableManager get templateEntryId {
    final $_column = $_itemColumn<String>('template_entry_id')!;

    final manager = $$JournalEntriesTableTableManager(
      $_db,
      $_db.journalEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_templateEntryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EntryOccurrenceCompletionsTableFilterComposer
    extends Composer<_$AppDatabase, $EntryOccurrenceCompletionsTable> {
  $$EntryOccurrenceCompletionsTableFilterComposer({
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

  ColumnFilters<String> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$JournalEntriesTableFilterComposer get templateEntryId {
    final $$JournalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateEntryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EntryOccurrenceCompletionsTableOrderingComposer
    extends Composer<_$AppDatabase, $EntryOccurrenceCompletionsTable> {
  $$EntryOccurrenceCompletionsTableOrderingComposer({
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

  ColumnOrderings<String> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$JournalEntriesTableOrderingComposer get templateEntryId {
    final $$JournalEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateEntryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EntryOccurrenceCompletionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EntryOccurrenceCompletionsTable> {
  $$EntryOccurrenceCompletionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dayKey =>
      $composableBuilder(column: $table.dayKey, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$JournalEntriesTableAnnotationComposer get templateEntryId {
    final $$JournalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateEntryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EntryOccurrenceCompletionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EntryOccurrenceCompletionsTable,
          EntryOccurrenceCompletionRow,
          $$EntryOccurrenceCompletionsTableFilterComposer,
          $$EntryOccurrenceCompletionsTableOrderingComposer,
          $$EntryOccurrenceCompletionsTableAnnotationComposer,
          $$EntryOccurrenceCompletionsTableCreateCompanionBuilder,
          $$EntryOccurrenceCompletionsTableUpdateCompanionBuilder,
          (
            EntryOccurrenceCompletionRow,
            $$EntryOccurrenceCompletionsTableReferences,
          ),
          EntryOccurrenceCompletionRow,
          PrefetchHooks Function({bool templateEntryId})
        > {
  $$EntryOccurrenceCompletionsTableTableManager(
    _$AppDatabase db,
    $EntryOccurrenceCompletionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EntryOccurrenceCompletionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$EntryOccurrenceCompletionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$EntryOccurrenceCompletionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> templateEntryId = const Value.absent(),
                Value<String> dayKey = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EntryOccurrenceCompletionsCompanion(
                id: id,
                templateEntryId: templateEntryId,
                dayKey: dayKey,
                isCompleted: isCompleted,
                completedAt: completedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String templateEntryId,
                required String dayKey,
                required bool isCompleted,
                Value<DateTime?> completedAt = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => EntryOccurrenceCompletionsCompanion.insert(
                id: id,
                templateEntryId: templateEntryId,
                dayKey: dayKey,
                isCompleted: isCompleted,
                completedAt: completedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$EntryOccurrenceCompletionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({templateEntryId = false}) {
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
                    if (templateEntryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.templateEntryId,
                                referencedTable:
                                    $$EntryOccurrenceCompletionsTableReferences
                                        ._templateEntryIdTable(db),
                                referencedColumn:
                                    $$EntryOccurrenceCompletionsTableReferences
                                        ._templateEntryIdTable(db)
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

typedef $$EntryOccurrenceCompletionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EntryOccurrenceCompletionsTable,
      EntryOccurrenceCompletionRow,
      $$EntryOccurrenceCompletionsTableFilterComposer,
      $$EntryOccurrenceCompletionsTableOrderingComposer,
      $$EntryOccurrenceCompletionsTableAnnotationComposer,
      $$EntryOccurrenceCompletionsTableCreateCompanionBuilder,
      $$EntryOccurrenceCompletionsTableUpdateCompanionBuilder,
      (
        EntryOccurrenceCompletionRow,
        $$EntryOccurrenceCompletionsTableReferences,
      ),
      EntryOccurrenceCompletionRow,
      PrefetchHooks Function({bool templateEntryId})
    >;
typedef $$EntryOccurrenceSuppressionsTableCreateCompanionBuilder =
    EntryOccurrenceSuppressionsCompanion Function({
      required String id,
      required String templateEntryId,
      required String dayKey,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$EntryOccurrenceSuppressionsTableUpdateCompanionBuilder =
    EntryOccurrenceSuppressionsCompanion Function({
      Value<String> id,
      Value<String> templateEntryId,
      Value<String> dayKey,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$EntryOccurrenceSuppressionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EntryOccurrenceSuppressionsTable,
          EntryOccurrenceSuppressionRow
        > {
  $$EntryOccurrenceSuppressionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JournalEntriesTable _templateEntryIdTable(_$AppDatabase db) =>
      db.journalEntries.createAlias(
        $_aliasNameGenerator(
          db.entryOccurrenceSuppressions.templateEntryId,
          db.journalEntries.id,
        ),
      );

  $$JournalEntriesTableProcessedTableManager get templateEntryId {
    final $_column = $_itemColumn<String>('template_entry_id')!;

    final manager = $$JournalEntriesTableTableManager(
      $_db,
      $_db.journalEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_templateEntryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EntryOccurrenceSuppressionsTableFilterComposer
    extends Composer<_$AppDatabase, $EntryOccurrenceSuppressionsTable> {
  $$EntryOccurrenceSuppressionsTableFilterComposer({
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

  ColumnFilters<String> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$JournalEntriesTableFilterComposer get templateEntryId {
    final $$JournalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateEntryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EntryOccurrenceSuppressionsTableOrderingComposer
    extends Composer<_$AppDatabase, $EntryOccurrenceSuppressionsTable> {
  $$EntryOccurrenceSuppressionsTableOrderingComposer({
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

  ColumnOrderings<String> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$JournalEntriesTableOrderingComposer get templateEntryId {
    final $$JournalEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateEntryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EntryOccurrenceSuppressionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EntryOccurrenceSuppressionsTable> {
  $$EntryOccurrenceSuppressionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dayKey =>
      $composableBuilder(column: $table.dayKey, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$JournalEntriesTableAnnotationComposer get templateEntryId {
    final $$JournalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateEntryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EntryOccurrenceSuppressionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EntryOccurrenceSuppressionsTable,
          EntryOccurrenceSuppressionRow,
          $$EntryOccurrenceSuppressionsTableFilterComposer,
          $$EntryOccurrenceSuppressionsTableOrderingComposer,
          $$EntryOccurrenceSuppressionsTableAnnotationComposer,
          $$EntryOccurrenceSuppressionsTableCreateCompanionBuilder,
          $$EntryOccurrenceSuppressionsTableUpdateCompanionBuilder,
          (
            EntryOccurrenceSuppressionRow,
            $$EntryOccurrenceSuppressionsTableReferences,
          ),
          EntryOccurrenceSuppressionRow,
          PrefetchHooks Function({bool templateEntryId})
        > {
  $$EntryOccurrenceSuppressionsTableTableManager(
    _$AppDatabase db,
    $EntryOccurrenceSuppressionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EntryOccurrenceSuppressionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$EntryOccurrenceSuppressionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$EntryOccurrenceSuppressionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> templateEntryId = const Value.absent(),
                Value<String> dayKey = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EntryOccurrenceSuppressionsCompanion(
                id: id,
                templateEntryId: templateEntryId,
                dayKey: dayKey,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String templateEntryId,
                required String dayKey,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => EntryOccurrenceSuppressionsCompanion.insert(
                id: id,
                templateEntryId: templateEntryId,
                dayKey: dayKey,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$EntryOccurrenceSuppressionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({templateEntryId = false}) {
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
                    if (templateEntryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.templateEntryId,
                                referencedTable:
                                    $$EntryOccurrenceSuppressionsTableReferences
                                        ._templateEntryIdTable(db),
                                referencedColumn:
                                    $$EntryOccurrenceSuppressionsTableReferences
                                        ._templateEntryIdTable(db)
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

typedef $$EntryOccurrenceSuppressionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EntryOccurrenceSuppressionsTable,
      EntryOccurrenceSuppressionRow,
      $$EntryOccurrenceSuppressionsTableFilterComposer,
      $$EntryOccurrenceSuppressionsTableOrderingComposer,
      $$EntryOccurrenceSuppressionsTableAnnotationComposer,
      $$EntryOccurrenceSuppressionsTableCreateCompanionBuilder,
      $$EntryOccurrenceSuppressionsTableUpdateCompanionBuilder,
      (
        EntryOccurrenceSuppressionRow,
        $$EntryOccurrenceSuppressionsTableReferences,
      ),
      EntryOccurrenceSuppressionRow,
      PrefetchHooks Function({bool templateEntryId})
    >;
typedef $$AttachmentsTableCreateCompanionBuilder =
    AttachmentsCompanion Function({
      required String id,
      required String entryId,
      required int kind,
      Value<String?> title,
      Value<String?> localUri,
      Value<String?> remoteUri,
      Value<String?> mimeType,
      Value<int?> bytesSize,
      Value<int> sortOrder,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$AttachmentsTableUpdateCompanionBuilder =
    AttachmentsCompanion Function({
      Value<String> id,
      Value<String> entryId,
      Value<int> kind,
      Value<String?> title,
      Value<String?> localUri,
      Value<String?> remoteUri,
      Value<String?> mimeType,
      Value<int?> bytesSize,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$AttachmentsTableReferences
    extends BaseReferences<_$AppDatabase, $AttachmentsTable, AttachmentRow> {
  $$AttachmentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $JournalEntriesTable _entryIdTable(_$AppDatabase db) =>
      db.journalEntries.createAlias(
        $_aliasNameGenerator(db.attachments.entryId, db.journalEntries.id),
      );

  $$JournalEntriesTableProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $$JournalEntriesTableTableManager(
      $_db,
      $_db.journalEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AttachmentsTableFilterComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableFilterComposer({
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

  ColumnFilters<int> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localUri => $composableBuilder(
    column: $table.localUri,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteUri => $composableBuilder(
    column: $table.remoteUri,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bytesSize => $composableBuilder(
    column: $table.bytesSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$JournalEntriesTableFilterComposer get entryId {
    final $$JournalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttachmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableOrderingComposer({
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

  ColumnOrderings<int> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localUri => $composableBuilder(
    column: $table.localUri,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteUri => $composableBuilder(
    column: $table.remoteUri,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bytesSize => $composableBuilder(
    column: $table.bytesSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$JournalEntriesTableOrderingComposer get entryId {
    final $$JournalEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttachmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get localUri =>
      $composableBuilder(column: $table.localUri, builder: (column) => column);

  GeneratedColumn<String> get remoteUri =>
      $composableBuilder(column: $table.remoteUri, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get bytesSize =>
      $composableBuilder(column: $table.bytesSize, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$JournalEntriesTableAnnotationComposer get entryId {
    final $$JournalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttachmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttachmentsTable,
          AttachmentRow,
          $$AttachmentsTableFilterComposer,
          $$AttachmentsTableOrderingComposer,
          $$AttachmentsTableAnnotationComposer,
          $$AttachmentsTableCreateCompanionBuilder,
          $$AttachmentsTableUpdateCompanionBuilder,
          (AttachmentRow, $$AttachmentsTableReferences),
          AttachmentRow,
          PrefetchHooks Function({bool entryId})
        > {
  $$AttachmentsTableTableManager(_$AppDatabase db, $AttachmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttachmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttachmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttachmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> entryId = const Value.absent(),
                Value<int> kind = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> localUri = const Value.absent(),
                Value<String?> remoteUri = const Value.absent(),
                Value<String?> mimeType = const Value.absent(),
                Value<int?> bytesSize = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttachmentsCompanion(
                id: id,
                entryId: entryId,
                kind: kind,
                title: title,
                localUri: localUri,
                remoteUri: remoteUri,
                mimeType: mimeType,
                bytesSize: bytesSize,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String entryId,
                required int kind,
                Value<String?> title = const Value.absent(),
                Value<String?> localUri = const Value.absent(),
                Value<String?> remoteUri = const Value.absent(),
                Value<String?> mimeType = const Value.absent(),
                Value<int?> bytesSize = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AttachmentsCompanion.insert(
                id: id,
                entryId: entryId,
                kind: kind,
                title: title,
                localUri: localUri,
                remoteUri: remoteUri,
                mimeType: mimeType,
                bytesSize: bytesSize,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AttachmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false}) {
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
                    if (entryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.entryId,
                                referencedTable: $$AttachmentsTableReferences
                                    ._entryIdTable(db),
                                referencedColumn: $$AttachmentsTableReferences
                                    ._entryIdTable(db)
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

typedef $$AttachmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttachmentsTable,
      AttachmentRow,
      $$AttachmentsTableFilterComposer,
      $$AttachmentsTableOrderingComposer,
      $$AttachmentsTableAnnotationComposer,
      $$AttachmentsTableCreateCompanionBuilder,
      $$AttachmentsTableUpdateCompanionBuilder,
      (AttachmentRow, $$AttachmentsTableReferences),
      AttachmentRow,
      PrefetchHooks Function({bool entryId})
    >;
typedef $$ChecklistItemsTableCreateCompanionBuilder =
    ChecklistItemsCompanion Function({
      required String id,
      required String entryId,
      required String title,
      Value<bool> isDone,
      Value<int> sortOrder,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$ChecklistItemsTableUpdateCompanionBuilder =
    ChecklistItemsCompanion Function({
      Value<String> id,
      Value<String> entryId,
      Value<String> title,
      Value<bool> isDone,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$ChecklistItemsTableReferences
    extends
        BaseReferences<_$AppDatabase, $ChecklistItemsTable, ChecklistItemRow> {
  $$ChecklistItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JournalEntriesTable _entryIdTable(_$AppDatabase db) =>
      db.journalEntries.createAlias(
        $_aliasNameGenerator(db.checklistItems.entryId, db.journalEntries.id),
      );

  $$JournalEntriesTableProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $$JournalEntriesTableTableManager(
      $_db,
      $_db.journalEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ChecklistItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ChecklistItemsTable> {
  $$ChecklistItemsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDone => $composableBuilder(
    column: $table.isDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$JournalEntriesTableFilterComposer get entryId {
    final $$JournalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChecklistItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChecklistItemsTable> {
  $$ChecklistItemsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDone => $composableBuilder(
    column: $table.isDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$JournalEntriesTableOrderingComposer get entryId {
    final $$JournalEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChecklistItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChecklistItemsTable> {
  $$ChecklistItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<bool> get isDone =>
      $composableBuilder(column: $table.isDone, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$JournalEntriesTableAnnotationComposer get entryId {
    final $$JournalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChecklistItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChecklistItemsTable,
          ChecklistItemRow,
          $$ChecklistItemsTableFilterComposer,
          $$ChecklistItemsTableOrderingComposer,
          $$ChecklistItemsTableAnnotationComposer,
          $$ChecklistItemsTableCreateCompanionBuilder,
          $$ChecklistItemsTableUpdateCompanionBuilder,
          (ChecklistItemRow, $$ChecklistItemsTableReferences),
          ChecklistItemRow,
          PrefetchHooks Function({bool entryId})
        > {
  $$ChecklistItemsTableTableManager(
    _$AppDatabase db,
    $ChecklistItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChecklistItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChecklistItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChecklistItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> entryId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<bool> isDone = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChecklistItemsCompanion(
                id: id,
                entryId: entryId,
                title: title,
                isDone: isDone,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String entryId,
                required String title,
                Value<bool> isDone = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ChecklistItemsCompanion.insert(
                id: id,
                entryId: entryId,
                title: title,
                isDone: isDone,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ChecklistItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false}) {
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
                    if (entryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.entryId,
                                referencedTable: $$ChecklistItemsTableReferences
                                    ._entryIdTable(db),
                                referencedColumn:
                                    $$ChecklistItemsTableReferences
                                        ._entryIdTable(db)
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

typedef $$ChecklistItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChecklistItemsTable,
      ChecklistItemRow,
      $$ChecklistItemsTableFilterComposer,
      $$ChecklistItemsTableOrderingComposer,
      $$ChecklistItemsTableAnnotationComposer,
      $$ChecklistItemsTableCreateCompanionBuilder,
      $$ChecklistItemsTableUpdateCompanionBuilder,
      (ChecklistItemRow, $$ChecklistItemsTableReferences),
      ChecklistItemRow,
      PrefetchHooks Function({bool entryId})
    >;
typedef $$AppPreferencesTableTableCreateCompanionBuilder =
    AppPreferencesTableCompanion Function({
      required String id,
      Value<int> morningMinutesFromMidnight,
      Value<int> afternoonMinutesFromMidnight,
      Value<int> eveningMinutesFromMidnight,
      Value<bool> completeOnNotificationAction,
      Value<int> dayCompletedMode,
      Value<int> completedRowStyle,
      Value<bool> groupCarriedSection,
      Value<int> dayListDensity,
      Value<int?> colorNormalArgb,
      Value<int?> colorCompletedArgb,
      Value<int?> colorDeferredArgb,
      Value<int?> colorImportantArgb,
      Value<int?> colorHardArgb,
      Value<bool> welcomeExperienceCompleted,
      Value<bool> entryEditorSplitFields,
      Value<int> rowid,
    });
typedef $$AppPreferencesTableTableUpdateCompanionBuilder =
    AppPreferencesTableCompanion Function({
      Value<String> id,
      Value<int> morningMinutesFromMidnight,
      Value<int> afternoonMinutesFromMidnight,
      Value<int> eveningMinutesFromMidnight,
      Value<bool> completeOnNotificationAction,
      Value<int> dayCompletedMode,
      Value<int> completedRowStyle,
      Value<bool> groupCarriedSection,
      Value<int> dayListDensity,
      Value<int?> colorNormalArgb,
      Value<int?> colorCompletedArgb,
      Value<int?> colorDeferredArgb,
      Value<int?> colorImportantArgb,
      Value<int?> colorHardArgb,
      Value<bool> welcomeExperienceCompleted,
      Value<bool> entryEditorSplitFields,
      Value<int> rowid,
    });

class $$AppPreferencesTableTableFilterComposer
    extends Composer<_$AppDatabase, $AppPreferencesTableTable> {
  $$AppPreferencesTableTableFilterComposer({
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

  ColumnFilters<int> get morningMinutesFromMidnight => $composableBuilder(
    column: $table.morningMinutesFromMidnight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get afternoonMinutesFromMidnight => $composableBuilder(
    column: $table.afternoonMinutesFromMidnight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eveningMinutesFromMidnight => $composableBuilder(
    column: $table.eveningMinutesFromMidnight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completeOnNotificationAction => $composableBuilder(
    column: $table.completeOnNotificationAction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayCompletedMode => $composableBuilder(
    column: $table.dayCompletedMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedRowStyle => $composableBuilder(
    column: $table.completedRowStyle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get groupCarriedSection => $composableBuilder(
    column: $table.groupCarriedSection,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayListDensity => $composableBuilder(
    column: $table.dayListDensity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorNormalArgb => $composableBuilder(
    column: $table.colorNormalArgb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorCompletedArgb => $composableBuilder(
    column: $table.colorCompletedArgb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorDeferredArgb => $composableBuilder(
    column: $table.colorDeferredArgb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorImportantArgb => $composableBuilder(
    column: $table.colorImportantArgb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorHardArgb => $composableBuilder(
    column: $table.colorHardArgb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get welcomeExperienceCompleted => $composableBuilder(
    column: $table.welcomeExperienceCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get entryEditorSplitFields => $composableBuilder(
    column: $table.entryEditorSplitFields,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppPreferencesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AppPreferencesTableTable> {
  $$AppPreferencesTableTableOrderingComposer({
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

  ColumnOrderings<int> get morningMinutesFromMidnight => $composableBuilder(
    column: $table.morningMinutesFromMidnight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get afternoonMinutesFromMidnight => $composableBuilder(
    column: $table.afternoonMinutesFromMidnight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eveningMinutesFromMidnight => $composableBuilder(
    column: $table.eveningMinutesFromMidnight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completeOnNotificationAction => $composableBuilder(
    column: $table.completeOnNotificationAction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayCompletedMode => $composableBuilder(
    column: $table.dayCompletedMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedRowStyle => $composableBuilder(
    column: $table.completedRowStyle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get groupCarriedSection => $composableBuilder(
    column: $table.groupCarriedSection,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayListDensity => $composableBuilder(
    column: $table.dayListDensity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorNormalArgb => $composableBuilder(
    column: $table.colorNormalArgb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorCompletedArgb => $composableBuilder(
    column: $table.colorCompletedArgb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorDeferredArgb => $composableBuilder(
    column: $table.colorDeferredArgb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorImportantArgb => $composableBuilder(
    column: $table.colorImportantArgb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorHardArgb => $composableBuilder(
    column: $table.colorHardArgb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get welcomeExperienceCompleted => $composableBuilder(
    column: $table.welcomeExperienceCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get entryEditorSplitFields => $composableBuilder(
    column: $table.entryEditorSplitFields,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppPreferencesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppPreferencesTableTable> {
  $$AppPreferencesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get morningMinutesFromMidnight => $composableBuilder(
    column: $table.morningMinutesFromMidnight,
    builder: (column) => column,
  );

  GeneratedColumn<int> get afternoonMinutesFromMidnight => $composableBuilder(
    column: $table.afternoonMinutesFromMidnight,
    builder: (column) => column,
  );

  GeneratedColumn<int> get eveningMinutesFromMidnight => $composableBuilder(
    column: $table.eveningMinutesFromMidnight,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get completeOnNotificationAction => $composableBuilder(
    column: $table.completeOnNotificationAction,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dayCompletedMode => $composableBuilder(
    column: $table.dayCompletedMode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get completedRowStyle => $composableBuilder(
    column: $table.completedRowStyle,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get groupCarriedSection => $composableBuilder(
    column: $table.groupCarriedSection,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dayListDensity => $composableBuilder(
    column: $table.dayListDensity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get colorNormalArgb => $composableBuilder(
    column: $table.colorNormalArgb,
    builder: (column) => column,
  );

  GeneratedColumn<int> get colorCompletedArgb => $composableBuilder(
    column: $table.colorCompletedArgb,
    builder: (column) => column,
  );

  GeneratedColumn<int> get colorDeferredArgb => $composableBuilder(
    column: $table.colorDeferredArgb,
    builder: (column) => column,
  );

  GeneratedColumn<int> get colorImportantArgb => $composableBuilder(
    column: $table.colorImportantArgb,
    builder: (column) => column,
  );

  GeneratedColumn<int> get colorHardArgb => $composableBuilder(
    column: $table.colorHardArgb,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get welcomeExperienceCompleted => $composableBuilder(
    column: $table.welcomeExperienceCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get entryEditorSplitFields => $composableBuilder(
    column: $table.entryEditorSplitFields,
    builder: (column) => column,
  );
}

class $$AppPreferencesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppPreferencesTableTable,
          AppPreferencesRow,
          $$AppPreferencesTableTableFilterComposer,
          $$AppPreferencesTableTableOrderingComposer,
          $$AppPreferencesTableTableAnnotationComposer,
          $$AppPreferencesTableTableCreateCompanionBuilder,
          $$AppPreferencesTableTableUpdateCompanionBuilder,
          (
            AppPreferencesRow,
            BaseReferences<
              _$AppDatabase,
              $AppPreferencesTableTable,
              AppPreferencesRow
            >,
          ),
          AppPreferencesRow,
          PrefetchHooks Function()
        > {
  $$AppPreferencesTableTableTableManager(
    _$AppDatabase db,
    $AppPreferencesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppPreferencesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppPreferencesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AppPreferencesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> morningMinutesFromMidnight = const Value.absent(),
                Value<int> afternoonMinutesFromMidnight = const Value.absent(),
                Value<int> eveningMinutesFromMidnight = const Value.absent(),
                Value<bool> completeOnNotificationAction = const Value.absent(),
                Value<int> dayCompletedMode = const Value.absent(),
                Value<int> completedRowStyle = const Value.absent(),
                Value<bool> groupCarriedSection = const Value.absent(),
                Value<int> dayListDensity = const Value.absent(),
                Value<int?> colorNormalArgb = const Value.absent(),
                Value<int?> colorCompletedArgb = const Value.absent(),
                Value<int?> colorDeferredArgb = const Value.absent(),
                Value<int?> colorImportantArgb = const Value.absent(),
                Value<int?> colorHardArgb = const Value.absent(),
                Value<bool> welcomeExperienceCompleted = const Value.absent(),
                Value<bool> entryEditorSplitFields = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppPreferencesTableCompanion(
                id: id,
                morningMinutesFromMidnight: morningMinutesFromMidnight,
                afternoonMinutesFromMidnight: afternoonMinutesFromMidnight,
                eveningMinutesFromMidnight: eveningMinutesFromMidnight,
                completeOnNotificationAction: completeOnNotificationAction,
                dayCompletedMode: dayCompletedMode,
                completedRowStyle: completedRowStyle,
                groupCarriedSection: groupCarriedSection,
                dayListDensity: dayListDensity,
                colorNormalArgb: colorNormalArgb,
                colorCompletedArgb: colorCompletedArgb,
                colorDeferredArgb: colorDeferredArgb,
                colorImportantArgb: colorImportantArgb,
                colorHardArgb: colorHardArgb,
                welcomeExperienceCompleted: welcomeExperienceCompleted,
                entryEditorSplitFields: entryEditorSplitFields,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<int> morningMinutesFromMidnight = const Value.absent(),
                Value<int> afternoonMinutesFromMidnight = const Value.absent(),
                Value<int> eveningMinutesFromMidnight = const Value.absent(),
                Value<bool> completeOnNotificationAction = const Value.absent(),
                Value<int> dayCompletedMode = const Value.absent(),
                Value<int> completedRowStyle = const Value.absent(),
                Value<bool> groupCarriedSection = const Value.absent(),
                Value<int> dayListDensity = const Value.absent(),
                Value<int?> colorNormalArgb = const Value.absent(),
                Value<int?> colorCompletedArgb = const Value.absent(),
                Value<int?> colorDeferredArgb = const Value.absent(),
                Value<int?> colorImportantArgb = const Value.absent(),
                Value<int?> colorHardArgb = const Value.absent(),
                Value<bool> welcomeExperienceCompleted = const Value.absent(),
                Value<bool> entryEditorSplitFields = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppPreferencesTableCompanion.insert(
                id: id,
                morningMinutesFromMidnight: morningMinutesFromMidnight,
                afternoonMinutesFromMidnight: afternoonMinutesFromMidnight,
                eveningMinutesFromMidnight: eveningMinutesFromMidnight,
                completeOnNotificationAction: completeOnNotificationAction,
                dayCompletedMode: dayCompletedMode,
                completedRowStyle: completedRowStyle,
                groupCarriedSection: groupCarriedSection,
                dayListDensity: dayListDensity,
                colorNormalArgb: colorNormalArgb,
                colorCompletedArgb: colorCompletedArgb,
                colorDeferredArgb: colorDeferredArgb,
                colorImportantArgb: colorImportantArgb,
                colorHardArgb: colorHardArgb,
                welcomeExperienceCompleted: welcomeExperienceCompleted,
                entryEditorSplitFields: entryEditorSplitFields,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppPreferencesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppPreferencesTableTable,
      AppPreferencesRow,
      $$AppPreferencesTableTableFilterComposer,
      $$AppPreferencesTableTableOrderingComposer,
      $$AppPreferencesTableTableAnnotationComposer,
      $$AppPreferencesTableTableCreateCompanionBuilder,
      $$AppPreferencesTableTableUpdateCompanionBuilder,
      (
        AppPreferencesRow,
        BaseReferences<
          _$AppDatabase,
          $AppPreferencesTableTable,
          AppPreferencesRow
        >,
      ),
      AppPreferencesRow,
      PrefetchHooks Function()
    >;
typedef $$SavedWifiPlacesTableCreateCompanionBuilder =
    SavedWifiPlacesCompanion Function({
      required String id,
      required String label,
      required String ssid,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$SavedWifiPlacesTableUpdateCompanionBuilder =
    SavedWifiPlacesCompanion Function({
      Value<String> id,
      Value<String> label,
      Value<String> ssid,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$SavedWifiPlacesTableFilterComposer
    extends Composer<_$AppDatabase, $SavedWifiPlacesTable> {
  $$SavedWifiPlacesTableFilterComposer({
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

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ssid => $composableBuilder(
    column: $table.ssid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SavedWifiPlacesTableOrderingComposer
    extends Composer<_$AppDatabase, $SavedWifiPlacesTable> {
  $$SavedWifiPlacesTableOrderingComposer({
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

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ssid => $composableBuilder(
    column: $table.ssid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavedWifiPlacesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavedWifiPlacesTable> {
  $$SavedWifiPlacesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get ssid =>
      $composableBuilder(column: $table.ssid, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SavedWifiPlacesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavedWifiPlacesTable,
          SavedWifiPlaceRow,
          $$SavedWifiPlacesTableFilterComposer,
          $$SavedWifiPlacesTableOrderingComposer,
          $$SavedWifiPlacesTableAnnotationComposer,
          $$SavedWifiPlacesTableCreateCompanionBuilder,
          $$SavedWifiPlacesTableUpdateCompanionBuilder,
          (
            SavedWifiPlaceRow,
            BaseReferences<
              _$AppDatabase,
              $SavedWifiPlacesTable,
              SavedWifiPlaceRow
            >,
          ),
          SavedWifiPlaceRow,
          PrefetchHooks Function()
        > {
  $$SavedWifiPlacesTableTableManager(
    _$AppDatabase db,
    $SavedWifiPlacesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedWifiPlacesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedWifiPlacesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedWifiPlacesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String> ssid = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SavedWifiPlacesCompanion(
                id: id,
                label: label,
                ssid: ssid,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String label,
                required String ssid,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => SavedWifiPlacesCompanion.insert(
                id: id,
                label: label,
                ssid: ssid,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SavedWifiPlacesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavedWifiPlacesTable,
      SavedWifiPlaceRow,
      $$SavedWifiPlacesTableFilterComposer,
      $$SavedWifiPlacesTableOrderingComposer,
      $$SavedWifiPlacesTableAnnotationComposer,
      $$SavedWifiPlacesTableCreateCompanionBuilder,
      $$SavedWifiPlacesTableUpdateCompanionBuilder,
      (
        SavedWifiPlaceRow,
        BaseReferences<_$AppDatabase, $SavedWifiPlacesTable, SavedWifiPlaceRow>,
      ),
      SavedWifiPlaceRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$JournalBooksTableTableManager get journalBooks =>
      $$JournalBooksTableTableManager(_db, _db.journalBooks);
  $$JournalEntriesTableTableManager get journalEntries =>
      $$JournalEntriesTableTableManager(_db, _db.journalEntries);
  $$ReminderRulesTableTableManager get reminderRules =>
      $$ReminderRulesTableTableManager(_db, _db.reminderRules);
  $$ReminderSnoozesTableTableManager get reminderSnoozes =>
      $$ReminderSnoozesTableTableManager(_db, _db.reminderSnoozes);
  $$ReminderEventRuntimeStatesTableTableManager
  get reminderEventRuntimeStates =>
      $$ReminderEventRuntimeStatesTableTableManager(
        _db,
        _db.reminderEventRuntimeStates,
      );
  $$ReminderEngineMetadataTableTableTableManager
  get reminderEngineMetadataTable =>
      $$ReminderEngineMetadataTableTableTableManager(
        _db,
        _db.reminderEngineMetadataTable,
      );
  $$KnownWifiNetworksTableTableManager get knownWifiNetworks =>
      $$KnownWifiNetworksTableTableManager(_db, _db.knownWifiNetworks);
  $$RecurrenceRulesTableTableManager get recurrenceRules =>
      $$RecurrenceRulesTableTableManager(_db, _db.recurrenceRules);
  $$EntryOccurrenceCompletionsTableTableManager
  get entryOccurrenceCompletions =>
      $$EntryOccurrenceCompletionsTableTableManager(
        _db,
        _db.entryOccurrenceCompletions,
      );
  $$EntryOccurrenceSuppressionsTableTableManager
  get entryOccurrenceSuppressions =>
      $$EntryOccurrenceSuppressionsTableTableManager(
        _db,
        _db.entryOccurrenceSuppressions,
      );
  $$AttachmentsTableTableManager get attachments =>
      $$AttachmentsTableTableManager(_db, _db.attachments);
  $$ChecklistItemsTableTableManager get checklistItems =>
      $$ChecklistItemsTableTableManager(_db, _db.checklistItems);
  $$AppPreferencesTableTableTableManager get appPreferencesTable =>
      $$AppPreferencesTableTableTableManager(_db, _db.appPreferencesTable);
  $$SavedWifiPlacesTableTableManager get savedWifiPlaces =>
      $$SavedWifiPlacesTableTableManager(_db, _db.savedWifiPlaces);
}
