// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'memory_store.dart';

// ignore_for_file: type=lint
class $ShortTermMessagesTable extends ShortTermMessages
    with TableInfo<$ShortTermMessagesTable, ShortTermMessage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShortTermMessagesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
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
  static const VerificationMeta _tsMeta = const VerificationMeta('ts');
  @override
  late final GeneratedColumn<DateTime> ts = GeneratedColumn<DateTime>(
    'ts',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, sessionId, role, content, ts];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'short_term_messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShortTermMessage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('ts')) {
      context.handle(_tsMeta, ts.isAcceptableOrUnknown(data['ts']!, _tsMeta));
    } else if (isInserting) {
      context.missing(_tsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShortTermMessage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShortTermMessage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      ts: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ts'],
      )!,
    );
  }

  @override
  $ShortTermMessagesTable createAlias(String alias) {
    return $ShortTermMessagesTable(attachedDatabase, alias);
  }
}

class ShortTermMessage extends DataClass
    implements Insertable<ShortTermMessage> {
  final int id;
  final String sessionId;
  final String role;
  final String content;
  final DateTime ts;
  const ShortTermMessage({
    required this.id,
    required this.sessionId,
    required this.role,
    required this.content,
    required this.ts,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['role'] = Variable<String>(role);
    map['content'] = Variable<String>(content);
    map['ts'] = Variable<DateTime>(ts);
    return map;
  }

  ShortTermMessagesCompanion toCompanion(bool nullToAbsent) {
    return ShortTermMessagesCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      role: Value(role),
      content: Value(content),
      ts: Value(ts),
    );
  }

  factory ShortTermMessage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShortTermMessage(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      role: serializer.fromJson<String>(json['role']),
      content: serializer.fromJson<String>(json['content']),
      ts: serializer.fromJson<DateTime>(json['ts']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'role': serializer.toJson<String>(role),
      'content': serializer.toJson<String>(content),
      'ts': serializer.toJson<DateTime>(ts),
    };
  }

  ShortTermMessage copyWith({
    int? id,
    String? sessionId,
    String? role,
    String? content,
    DateTime? ts,
  }) => ShortTermMessage(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    role: role ?? this.role,
    content: content ?? this.content,
    ts: ts ?? this.ts,
  );
  ShortTermMessage copyWithCompanion(ShortTermMessagesCompanion data) {
    return ShortTermMessage(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      role: data.role.present ? data.role.value : this.role,
      content: data.content.present ? data.content.value : this.content,
      ts: data.ts.present ? data.ts.value : this.ts,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShortTermMessage(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('role: $role, ')
          ..write('content: $content, ')
          ..write('ts: $ts')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, sessionId, role, content, ts);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShortTermMessage &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.role == this.role &&
          other.content == this.content &&
          other.ts == this.ts);
}

class ShortTermMessagesCompanion extends UpdateCompanion<ShortTermMessage> {
  final Value<int> id;
  final Value<String> sessionId;
  final Value<String> role;
  final Value<String> content;
  final Value<DateTime> ts;
  const ShortTermMessagesCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.role = const Value.absent(),
    this.content = const Value.absent(),
    this.ts = const Value.absent(),
  });
  ShortTermMessagesCompanion.insert({
    this.id = const Value.absent(),
    required String sessionId,
    required String role,
    required String content,
    required DateTime ts,
  }) : sessionId = Value(sessionId),
       role = Value(role),
       content = Value(content),
       ts = Value(ts);
  static Insertable<ShortTermMessage> custom({
    Expression<int>? id,
    Expression<String>? sessionId,
    Expression<String>? role,
    Expression<String>? content,
    Expression<DateTime>? ts,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (role != null) 'role': role,
      if (content != null) 'content': content,
      if (ts != null) 'ts': ts,
    });
  }

  ShortTermMessagesCompanion copyWith({
    Value<int>? id,
    Value<String>? sessionId,
    Value<String>? role,
    Value<String>? content,
    Value<DateTime>? ts,
  }) {
    return ShortTermMessagesCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      role: role ?? this.role,
      content: content ?? this.content,
      ts: ts ?? this.ts,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (ts.present) {
      map['ts'] = Variable<DateTime>(ts.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShortTermMessagesCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('role: $role, ')
          ..write('content: $content, ')
          ..write('ts: $ts')
          ..write(')'))
        .toString();
  }
}

class $RoutineProgressEntriesTable extends RoutineProgressEntries
    with TableInfo<$RoutineProgressEntriesTable, RoutineProgressEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoutineProgressEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepIndexMeta = const VerificationMeta(
    'stepIndex',
  );
  @override
  late final GeneratedColumn<int> stepIndex = GeneratedColumn<int>(
    'step_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tsMeta = const VerificationMeta('ts');
  @override
  late final GeneratedColumn<DateTime> ts = GeneratedColumn<DateTime>(
    'ts',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [sessionId, stepIndex, ts];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routine_progress_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoutineProgressEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('step_index')) {
      context.handle(
        _stepIndexMeta,
        stepIndex.isAcceptableOrUnknown(data['step_index']!, _stepIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_stepIndexMeta);
    }
    if (data.containsKey('ts')) {
      context.handle(_tsMeta, ts.isAcceptableOrUnknown(data['ts']!, _tsMeta));
    } else if (isInserting) {
      context.missing(_tsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sessionId};
  @override
  RoutineProgressEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoutineProgressEntry(
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      stepIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}step_index'],
      )!,
      ts: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ts'],
      )!,
    );
  }

  @override
  $RoutineProgressEntriesTable createAlias(String alias) {
    return $RoutineProgressEntriesTable(attachedDatabase, alias);
  }
}

class RoutineProgressEntry extends DataClass
    implements Insertable<RoutineProgressEntry> {
  final String sessionId;
  final int stepIndex;
  final DateTime ts;
  const RoutineProgressEntry({
    required this.sessionId,
    required this.stepIndex,
    required this.ts,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['session_id'] = Variable<String>(sessionId);
    map['step_index'] = Variable<int>(stepIndex);
    map['ts'] = Variable<DateTime>(ts);
    return map;
  }

  RoutineProgressEntriesCompanion toCompanion(bool nullToAbsent) {
    return RoutineProgressEntriesCompanion(
      sessionId: Value(sessionId),
      stepIndex: Value(stepIndex),
      ts: Value(ts),
    );
  }

  factory RoutineProgressEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoutineProgressEntry(
      sessionId: serializer.fromJson<String>(json['sessionId']),
      stepIndex: serializer.fromJson<int>(json['stepIndex']),
      ts: serializer.fromJson<DateTime>(json['ts']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sessionId': serializer.toJson<String>(sessionId),
      'stepIndex': serializer.toJson<int>(stepIndex),
      'ts': serializer.toJson<DateTime>(ts),
    };
  }

  RoutineProgressEntry copyWith({
    String? sessionId,
    int? stepIndex,
    DateTime? ts,
  }) => RoutineProgressEntry(
    sessionId: sessionId ?? this.sessionId,
    stepIndex: stepIndex ?? this.stepIndex,
    ts: ts ?? this.ts,
  );
  RoutineProgressEntry copyWithCompanion(RoutineProgressEntriesCompanion data) {
    return RoutineProgressEntry(
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      stepIndex: data.stepIndex.present ? data.stepIndex.value : this.stepIndex,
      ts: data.ts.present ? data.ts.value : this.ts,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoutineProgressEntry(')
          ..write('sessionId: $sessionId, ')
          ..write('stepIndex: $stepIndex, ')
          ..write('ts: $ts')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(sessionId, stepIndex, ts);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoutineProgressEntry &&
          other.sessionId == this.sessionId &&
          other.stepIndex == this.stepIndex &&
          other.ts == this.ts);
}

class RoutineProgressEntriesCompanion
    extends UpdateCompanion<RoutineProgressEntry> {
  final Value<String> sessionId;
  final Value<int> stepIndex;
  final Value<DateTime> ts;
  final Value<int> rowid;
  const RoutineProgressEntriesCompanion({
    this.sessionId = const Value.absent(),
    this.stepIndex = const Value.absent(),
    this.ts = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoutineProgressEntriesCompanion.insert({
    required String sessionId,
    required int stepIndex,
    required DateTime ts,
    this.rowid = const Value.absent(),
  }) : sessionId = Value(sessionId),
       stepIndex = Value(stepIndex),
       ts = Value(ts);
  static Insertable<RoutineProgressEntry> custom({
    Expression<String>? sessionId,
    Expression<int>? stepIndex,
    Expression<DateTime>? ts,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sessionId != null) 'session_id': sessionId,
      if (stepIndex != null) 'step_index': stepIndex,
      if (ts != null) 'ts': ts,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoutineProgressEntriesCompanion copyWith({
    Value<String>? sessionId,
    Value<int>? stepIndex,
    Value<DateTime>? ts,
    Value<int>? rowid,
  }) {
    return RoutineProgressEntriesCompanion(
      sessionId: sessionId ?? this.sessionId,
      stepIndex: stepIndex ?? this.stepIndex,
      ts: ts ?? this.ts,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (stepIndex.present) {
      map['step_index'] = Variable<int>(stepIndex.value);
    }
    if (ts.present) {
      map['ts'] = Variable<DateTime>(ts.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutineProgressEntriesCompanion(')
          ..write('sessionId: $sessionId, ')
          ..write('stepIndex: $stepIndex, ')
          ..write('ts: $ts, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$MemoryDatabase extends GeneratedDatabase {
  _$MemoryDatabase(QueryExecutor e) : super(e);
  $MemoryDatabaseManager get managers => $MemoryDatabaseManager(this);
  late final $ShortTermMessagesTable shortTermMessages =
      $ShortTermMessagesTable(this);
  late final $RoutineProgressEntriesTable routineProgressEntries =
      $RoutineProgressEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    shortTermMessages,
    routineProgressEntries,
  ];
}

typedef $$ShortTermMessagesTableCreateCompanionBuilder =
    ShortTermMessagesCompanion Function({
      Value<int> id,
      required String sessionId,
      required String role,
      required String content,
      required DateTime ts,
    });
typedef $$ShortTermMessagesTableUpdateCompanionBuilder =
    ShortTermMessagesCompanion Function({
      Value<int> id,
      Value<String> sessionId,
      Value<String> role,
      Value<String> content,
      Value<DateTime> ts,
    });

class $$ShortTermMessagesTableFilterComposer
    extends Composer<_$MemoryDatabase, $ShortTermMessagesTable> {
  $$ShortTermMessagesTableFilterComposer({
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

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ShortTermMessagesTableOrderingComposer
    extends Composer<_$MemoryDatabase, $ShortTermMessagesTable> {
  $$ShortTermMessagesTableOrderingComposer({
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

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShortTermMessagesTableAnnotationComposer
    extends Composer<_$MemoryDatabase, $ShortTermMessagesTable> {
  $$ShortTermMessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<DateTime> get ts =>
      $composableBuilder(column: $table.ts, builder: (column) => column);
}

class $$ShortTermMessagesTableTableManager
    extends
        RootTableManager<
          _$MemoryDatabase,
          $ShortTermMessagesTable,
          ShortTermMessage,
          $$ShortTermMessagesTableFilterComposer,
          $$ShortTermMessagesTableOrderingComposer,
          $$ShortTermMessagesTableAnnotationComposer,
          $$ShortTermMessagesTableCreateCompanionBuilder,
          $$ShortTermMessagesTableUpdateCompanionBuilder,
          (
            ShortTermMessage,
            BaseReferences<
              _$MemoryDatabase,
              $ShortTermMessagesTable,
              ShortTermMessage
            >,
          ),
          ShortTermMessage,
          PrefetchHooks Function()
        > {
  $$ShortTermMessagesTableTableManager(
    _$MemoryDatabase db,
    $ShortTermMessagesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShortTermMessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShortTermMessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShortTermMessagesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<DateTime> ts = const Value.absent(),
              }) => ShortTermMessagesCompanion(
                id: id,
                sessionId: sessionId,
                role: role,
                content: content,
                ts: ts,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String sessionId,
                required String role,
                required String content,
                required DateTime ts,
              }) => ShortTermMessagesCompanion.insert(
                id: id,
                sessionId: sessionId,
                role: role,
                content: content,
                ts: ts,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ShortTermMessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$MemoryDatabase,
      $ShortTermMessagesTable,
      ShortTermMessage,
      $$ShortTermMessagesTableFilterComposer,
      $$ShortTermMessagesTableOrderingComposer,
      $$ShortTermMessagesTableAnnotationComposer,
      $$ShortTermMessagesTableCreateCompanionBuilder,
      $$ShortTermMessagesTableUpdateCompanionBuilder,
      (
        ShortTermMessage,
        BaseReferences<
          _$MemoryDatabase,
          $ShortTermMessagesTable,
          ShortTermMessage
        >,
      ),
      ShortTermMessage,
      PrefetchHooks Function()
    >;
typedef $$RoutineProgressEntriesTableCreateCompanionBuilder =
    RoutineProgressEntriesCompanion Function({
      required String sessionId,
      required int stepIndex,
      required DateTime ts,
      Value<int> rowid,
    });
typedef $$RoutineProgressEntriesTableUpdateCompanionBuilder =
    RoutineProgressEntriesCompanion Function({
      Value<String> sessionId,
      Value<int> stepIndex,
      Value<DateTime> ts,
      Value<int> rowid,
    });

class $$RoutineProgressEntriesTableFilterComposer
    extends Composer<_$MemoryDatabase, $RoutineProgressEntriesTable> {
  $$RoutineProgressEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stepIndex => $composableBuilder(
    column: $table.stepIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RoutineProgressEntriesTableOrderingComposer
    extends Composer<_$MemoryDatabase, $RoutineProgressEntriesTable> {
  $$RoutineProgressEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stepIndex => $composableBuilder(
    column: $table.stepIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RoutineProgressEntriesTableAnnotationComposer
    extends Composer<_$MemoryDatabase, $RoutineProgressEntriesTable> {
  $$RoutineProgressEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<int> get stepIndex =>
      $composableBuilder(column: $table.stepIndex, builder: (column) => column);

  GeneratedColumn<DateTime> get ts =>
      $composableBuilder(column: $table.ts, builder: (column) => column);
}

class $$RoutineProgressEntriesTableTableManager
    extends
        RootTableManager<
          _$MemoryDatabase,
          $RoutineProgressEntriesTable,
          RoutineProgressEntry,
          $$RoutineProgressEntriesTableFilterComposer,
          $$RoutineProgressEntriesTableOrderingComposer,
          $$RoutineProgressEntriesTableAnnotationComposer,
          $$RoutineProgressEntriesTableCreateCompanionBuilder,
          $$RoutineProgressEntriesTableUpdateCompanionBuilder,
          (
            RoutineProgressEntry,
            BaseReferences<
              _$MemoryDatabase,
              $RoutineProgressEntriesTable,
              RoutineProgressEntry
            >,
          ),
          RoutineProgressEntry,
          PrefetchHooks Function()
        > {
  $$RoutineProgressEntriesTableTableManager(
    _$MemoryDatabase db,
    $RoutineProgressEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoutineProgressEntriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$RoutineProgressEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$RoutineProgressEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> sessionId = const Value.absent(),
                Value<int> stepIndex = const Value.absent(),
                Value<DateTime> ts = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutineProgressEntriesCompanion(
                sessionId: sessionId,
                stepIndex: stepIndex,
                ts: ts,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sessionId,
                required int stepIndex,
                required DateTime ts,
                Value<int> rowid = const Value.absent(),
              }) => RoutineProgressEntriesCompanion.insert(
                sessionId: sessionId,
                stepIndex: stepIndex,
                ts: ts,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RoutineProgressEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$MemoryDatabase,
      $RoutineProgressEntriesTable,
      RoutineProgressEntry,
      $$RoutineProgressEntriesTableFilterComposer,
      $$RoutineProgressEntriesTableOrderingComposer,
      $$RoutineProgressEntriesTableAnnotationComposer,
      $$RoutineProgressEntriesTableCreateCompanionBuilder,
      $$RoutineProgressEntriesTableUpdateCompanionBuilder,
      (
        RoutineProgressEntry,
        BaseReferences<
          _$MemoryDatabase,
          $RoutineProgressEntriesTable,
          RoutineProgressEntry
        >,
      ),
      RoutineProgressEntry,
      PrefetchHooks Function()
    >;

class $MemoryDatabaseManager {
  final _$MemoryDatabase _db;
  $MemoryDatabaseManager(this._db);
  $$ShortTermMessagesTableTableManager get shortTermMessages =>
      $$ShortTermMessagesTableTableManager(_db, _db.shortTermMessages);
  $$RoutineProgressEntriesTableTableManager get routineProgressEntries =>
      $$RoutineProgressEntriesTableTableManager(
        _db,
        _db.routineProgressEntries,
      );
}
