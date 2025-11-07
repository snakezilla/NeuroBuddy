import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'vector_store.g.dart';

class Embeddings extends Table {
  TextColumn get id => text()();
  TextColumn get content => text()();
  BlobColumn get vector => blob()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(tables: [Embeddings])
class VectorStoreDatabase extends _$VectorStoreDatabase {
  VectorStoreDatabase() : super(_openConnection());

  VectorStoreDatabase.test(super.executor);

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'vector_store.db'));
    return NativeDatabase.createInBackground(file);
  });
}

class EmbeddingMatch {
  EmbeddingMatch({required this.id, required this.text, required this.score});

  final String id;
  final String text;
  final double score;
}

class VectorStore {
  VectorStore(this._db);

  final VectorStoreDatabase _db;

  factory VectorStore.create() => VectorStore(VectorStoreDatabase());

  factory VectorStore.inMemory() =>
      VectorStore(VectorStoreDatabase.test(NativeDatabase.memory()));

  Future<void> upsertEmbedding(
    String id,
    String text,
    List<double> vector,
  ) async {
    final bytes = _toBytes(vector);
    await _db
        .into(_db.embeddings)
        .insertOnConflictUpdate(
          Embedding(id: id, content: text, vector: bytes),
        );
  }

  Future<List<EmbeddingMatch>> querySimilar(
    List<double> queryVector, {
    int k = 3,
    double threshold = 0.75,
  }) async {
    final rows = await _db.select(_db.embeddings).get();
    final matches = <EmbeddingMatch>[];
    for (final row in rows) {
      final vector = _fromBytes(row.vector);
      final similarity = cosineSimilarity(queryVector, vector);
      if (similarity >= threshold) {
        matches.add(
          EmbeddingMatch(id: row.id, text: row.content, score: similarity),
        );
      }
    }
    matches.sort((a, b) => b.score.compareTo(a.score));
    return matches.take(k).toList(growable: false);
  }

  double cosineSimilarity(List<double> a, List<double> b) {
    if (a.length != b.length || a.isEmpty) {
      return 0;
    }
    var dot = 0.0;
    var magA = 0.0;
    var magB = 0.0;
    for (var i = 0; i < a.length; i++) {
      final va = a[i];
      final vb = b[i];
      dot += va * vb;
      magA += va * va;
      magB += vb * vb;
    }
    if (magA == 0 || magB == 0) {
      return 0;
    }
    return dot / (math.sqrt(magA) * math.sqrt(magB));
  }
}

Uint8List _toBytes(List<double> vector) {
  final float32 = Float32List.fromList(vector);
  return float32.buffer.asUint8List();
}

List<double> _fromBytes(Uint8List data) {
  final float32 = data.buffer.asFloat32List();
  return float32.toList(growable: false);
}
