import 'package:flutter_test/flutter_test.dart';

import 'package:neurobuddy/core/rag/vector_store.dart';

void main() {
  group('VectorStore', () {
    test('returns the closest embedding using cosine similarity', () async {
      final store = VectorStore.inMemory();
      await store.upsertEmbedding('top', 'Top', [1.0, 0.0, 0.0]);
      await store.upsertEmbedding('side', 'Side', [0.0, 1.0, 0.0]);

      final matches = await store.querySimilar(
        [1.0, 0.1, 0.0],
        k: 1,
        threshold: 0.1,
      );

      expect(matches, hasLength(1));
      expect(matches.first.id, 'top');
      expect(matches.first.score, greaterThan(0.9));
    });
  });
}
