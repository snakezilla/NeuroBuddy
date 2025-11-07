import 'dart:async';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart' as record;

typedef AmplitudeListener = void Function(double level);

class CoachAudioRecorder {
  CoachAudioRecorder({record.AudioRecorder? recorder})
      : _recorder = recorder ?? record.AudioRecorder();

  final record.AudioRecorder _recorder;
  StreamSubscription<record.Amplitude>? _amplitudeSub;

  Future<void> start({AmplitudeListener? onAmplitude}) async {
    final hasPermission = await _recorder.hasPermission();
    if (!hasPermission) {
      return;
    }

    await _recorder.start(
      const record.RecordConfig(
        encoder: record.AudioEncoder.wav,
        sampleRate: 16000,
        numChannels: 1,
      ),
      path: await _tempPath(),
    );

    _amplitudeSub = _recorder
        .onAmplitudeChanged(const Duration(milliseconds: 80))
        .listen((amplitude) {
      final normalized = _normalize(amplitude.current);
      onAmplitude?.call(normalized);
    });
  }

  bool isSpeech(double sample, {double threshold = 0.35}) => sample > threshold;

  Future<void> stop() async {
    await _amplitudeSub?.cancel();
    _amplitudeSub = null;
    final path = await _recorder.stop();
    if (path == null) {
      return;
    }
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }

  double _normalize(double db) {
    if (db <= -60) {
      return 0;
    }
    final clamped = db.clamp(-20, 0);
    return (clamped + 20) / 20;
  }
}

Future<String> _tempPath() async {
  final dir = await getTemporaryDirectory();
  final file = File(p.join(dir.path, 'coach_rec_${DateTime.now().millisecondsSinceEpoch}.m4a'));
  if (await file.exists()) {
    await file.delete();
  }
  return file.path;
}
