import 'package:dio/dio.dart';

import '../../common/utils/logger.dart';
import '../env/env.dart';
import '../models/message.dart';

class LlmClient {
  LlmClient(this._env, {Dio? dio}) : _dio = dio ?? Dio();

  final EnvConfig _env;
  final Dio _dio;
  static const _baseUrl = 'https://api.openai.com/v1';

  Future<String> chat({
    required String system,
    required List<Message> history,
    required String user,
  }) async {
    final messages = [
      {'role': 'system', 'content': system},
      ...history.map(
        (msg) => {'role': msg.role.wireValue, 'content': msg.content},
      ),
      {'role': 'user', 'content': user},
    ];

    final response = await _dio.post<Map<String, dynamic>>(
      '$_baseUrl/chat/completions',
      data: {
        'model': _env.modelName,
        'messages': messages,
        'temperature': 0.3,
        'max_tokens': 120,
      },
      options: Options(headers: _headers),
    );

    final content =
        response.data?['choices']?[0]?['message']?['content'] as String?;
    if (content == null) {
      throw StateError('LLM responded without content');
    }
    appLogger.i('LLM response: $content');
    return content.trim();
  }

  Future<List<double>> embed(String text) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '$_baseUrl/embeddings',
      data: {'model': _env.embeddingModel, 'input': text},
      options: Options(headers: _headers),
    );

    final data = response.data?['data'] as List<dynamic>?;
    if (data == null || data.isEmpty) {
      throw StateError('Embedding request returned empty data');
    }

    final embedding = data.first['embedding'] as List<dynamic>;
    return embedding
        .map<double>((value) => (value as num).toDouble())
        .toList(growable: false);
  }

  Map<String, String> get _headers => {
    'Authorization': 'Bearer ${_env.openAiKey}',
    'Content-Type': 'application/json',
  };
}
