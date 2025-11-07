import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef DotEnvLike = DotEnv;

class EnvConfig {
  EnvConfig({
    required this.openAiKey,
    required this.modelName,
    required this.embeddingModel,
    required this.useElevenLabs,
    this.elevenLabsKey,
    this.elevenLabsVoiceId,
  });

  factory EnvConfig.fromDotEnv(DotEnvLike env) {
    return EnvConfig(
      openAiKey: env.get('OPENAI_API_KEY', fallback: ''),
      elevenLabsKey: env.maybeGet('ELEVENLABS_API_KEY'),
      elevenLabsVoiceId: env.maybeGet('ELEVENLABS_VOICE_ID'),
      useElevenLabs:
          env.get('USE_ELEVENLABS', fallback: 'true').toLowerCase() != 'false',
      modelName: env.get('MODEL_NAME', fallback: 'gpt-4o-mini'),
      embeddingModel: env.get(
        'EMBEDDING_MODEL',
        fallback: 'text-embedding-3-small',
      ),
    );
  }

  final String openAiKey;
  final String? elevenLabsKey;
  final String? elevenLabsVoiceId;
  final bool useElevenLabs;
  final String modelName;
  final String embeddingModel;

  bool get hasElevenLabs =>
      useElevenLabs &&
      (elevenLabsKey?.isNotEmpty ?? false) &&
      (elevenLabsVoiceId?.isNotEmpty ?? false);
}

final envProvider = Provider<EnvConfig>((ref) {
  throw UnimplementedError('EnvConfig not loaded');
});
