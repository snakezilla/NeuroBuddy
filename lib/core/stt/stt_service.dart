import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

typedef PartialResultHandler = void Function(String value);
typedef FinalResultHandler = void Function(String value);

abstract class SttService {
  Future<void> start({
    PartialResultHandler? onPartial,
    FinalResultHandler? onFinal,
  });

  Future<void> stop();

  bool get isListening;
}

class SpeechToTextService implements SttService {
  SpeechToTextService({SpeechToText? speechToText})
    : _speechToText = speechToText ?? SpeechToText();

  final SpeechToText _speechToText;

  @override
  bool get isListening => _speechToText.isListening;

  @override
  Future<void> start({
    PartialResultHandler? onPartial,
    FinalResultHandler? onFinal,
  }) async {
    if (_speechToText.isListening) {
      return;
    }

    final available = await _speechToText.initialize(
      onStatus: (status) => debugPrint('STT status: $status'),
      onError: (error) => debugPrint('STT error: $error'),
    );

    if (!available) {
      throw StateError('Speech recognition not available on this device');
    }

    await _speechToText.listen(
      listenOptions: SpeechListenOptions(
        listenMode: ListenMode.dictation,
        partialResults: true,
      ),
      onResult: (SpeechRecognitionResult result) {
        if (result.finalResult) {
          if (result.recognizedWords.isEmpty) {
            return;
          }
          onFinal?.call(result.recognizedWords.trim());
        } else {
          onPartial?.call(result.recognizedWords.trim());
        }
      },
    );
  }

  @override
  Future<void> stop() async {
    await _speechToText.stop();
  }
}
