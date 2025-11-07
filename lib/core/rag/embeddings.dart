import '../llm/llm_client.dart';

class EmbeddingsService {
  EmbeddingsService(this._client);

  final LlmClient _client;

  Future<List<double>> embed(String text) => _client.embed(text);
}
