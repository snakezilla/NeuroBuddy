import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../models/memory.dart';

part 'memory_store.g.dart';

class ShortTermMessages extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get sessionId => text()();
  TextColumn get role => text()();
  TextColumn get content => text()();
  DateTimeColumn get ts => dateTime()();
}

class RoutineProgressEntries extends Table {
  TextColumn get sessionId => text()();
  IntColumn get stepIndex => integer()();
  DateTimeColumn get ts => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {sessionId};
}

@DriftDatabase(tables: [ShortTermMessages, RoutineProgressEntries])
class MemoryDatabase extends _$MemoryDatabase {
  MemoryDatabase() : super(_openConnection());

  MemoryDatabase.test(super.executor);

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'memory_store.db'));
    return NativeDatabase.createInBackground(file);
  });
}

class MemoryStore {
  MemoryStore(this._db);

  final MemoryDatabase _db;

  factory MemoryStore.create() => MemoryStore(MemoryDatabase());

  factory MemoryStore.inMemory() =>
      MemoryStore(MemoryDatabase.test(NativeDatabase.memory()));

  Future<void> appendMessage({
    required String sessionId,
    required String role,
    required String content,
  }) async {
    await _db
        .into(_db.shortTermMessages)
        .insert(
          ShortTermMessagesCompanion.insert(
            sessionId: sessionId,
            role: role,
            content: content,
            ts: DateTime.now(),
          ),
        );
  }

  Future<List<MemoryEntry>> getContext({
    required String sessionId,
    int limit = 10,
  }) async {
    final query = _db.select(_db.shortTermMessages)
      ..where((tbl) => tbl.sessionId.equals(sessionId))
      ..orderBy([
        (tbl) => OrderingTerm(expression: tbl.ts, mode: OrderingMode.desc),
        (tbl) => OrderingTerm(expression: tbl.id, mode: OrderingMode.desc),
      ])
      ..limit(limit);

    final rows = await query.get();
    return rows
        .map(
          (row) => MemoryEntry(
            role: row.role,
            content: row.content,
            timestamp: row.ts,
          ),
        )
        .toList()
        .reversed
        .toList(growable: false);
  }

  Future<int?> getProgress(String sessionId) async {
    final row = await (_db.select(
      _db.routineProgressEntries,
    )..where((tbl) => tbl.sessionId.equals(sessionId))).getSingleOrNull();
    return row?.stepIndex;
  }

  Future<void> setProgress(String sessionId, int stepIndex) async {
    await _db
        .into(_db.routineProgressEntries)
        .insertOnConflictUpdate(
          RoutineProgressEntry(
            sessionId: sessionId,
            stepIndex: stepIndex,
            ts: DateTime.now(),
          ),
        );
  }
}
