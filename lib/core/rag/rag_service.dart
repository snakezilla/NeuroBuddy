import 'vector_store.dart';
import 'embeddings.dart';

class RagSeedDocument {
  const RagSeedDocument({required this.id, required this.text});

  final String id;
  final String text;
}

class RagService {
  RagService(this._vectorStore, this._embeddings);

  final VectorStore _vectorStore;
  final EmbeddingsService _embeddings;

  Future<void> seedDocuments(List<RagSeedDocument> docs) async {
    for (final doc in docs) {
      final embedding = await _embeddings.embed(doc.text);
      await _vectorStore.upsertEmbedding(doc.id, doc.text, embedding);
    }
  }

  Future<List<String>> retrieve(String query, {int k = 3}) async {
    final embedding = await _embeddings.embed(query);
    final matches = await _vectorStore.querySimilar(embedding, k: k);
    return matches.map((match) => match.text).toList(growable: false);
  }
}
