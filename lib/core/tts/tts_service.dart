import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../audio/audio_player.dart';

abstract class TtsService {
  Future<void> speak(String text);
  Future<void> stop();
}

class ElevenLabsTtsService implements TtsService {
  ElevenLabsTtsService({
    required String apiKey,
    required String voiceId,
    Dio? dio,
    CoachAudioPlayer? player,
  }) : _dio = dio ?? Dio(),
       _voiceId = voiceId,
       _player = player ?? CoachAudioPlayer(),
       _apiKey = apiKey;

  final Dio _dio;
  final String _voiceId;
  final String _apiKey;
  final CoachAudioPlayer _player;

  static const _baseUrl = 'https://api.elevenlabs.io/v1';

  @override
  Future<void> speak(String text) async {
    final response = await _dio.post<Uint8List>(
      '$_baseUrl/text-to-speech/$_voiceId',
      data: {
        'text': text,
        'model_id': 'eleven_monolingual_v1',
        'voice_settings': const {'stability': 0.4, 'similarity_boost': 0.7},
      },
      options: Options(
        headers: {
          'xi-api-key': _apiKey,
          'accept': 'audio/mpeg',
          'content-type': 'application/json',
        },
        responseType: ResponseType.bytes,
      ),
    );

    final bytes = response.data;
    if (bytes == null) {
      throw StateError('No audio returned from ElevenLabs');
    }

    await _player.playBytes(bytes);
  }

  @override
  Future<void> stop() => _player.stop();
}

class FlutterTtsService implements TtsService {
  FlutterTtsService({FlutterTts? flutterTts})
    : _tts = flutterTts ?? FlutterTts();

  final FlutterTts _tts;

  @override
  Future<void> speak(String text) async {
    await _tts.awaitSpeakCompletion(true);
    await _tts.setSpeechRate(0.5);
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.0);
    final result = await _tts.speak(text);
    if (result == 0) {
      throw StateError('Failed to start Flutter TTS');
    }
  }

  @override
  Future<void> stop() => _tts.stop();
}

class CompositeTtsService implements TtsService {
  CompositeTtsService({required this.primary, required this.fallback});

  final TtsService primary;
  final TtsService fallback;

  @override
  Future<void> speak(String text) async {
    try {
      await primary.speak(text);
    } catch (_) {
      await fallback.speak(text);
    }
  }

  @override
  Future<void> stop() async {
    await primary.stop();
    await fallback.stop();
  }
}
