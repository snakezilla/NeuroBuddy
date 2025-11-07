import 'dart:typed_data';

import 'package:just_audio/just_audio.dart';

class CoachAudioPlayer {
  CoachAudioPlayer({AudioPlayer? player}) : _player = player ?? AudioPlayer();

  final AudioPlayer _player;

  Future<void> playBytes(
    Uint8List data, {
    String mimeType = 'audio/mpeg',
  }) async {
    await _player.stop();
    final uri = Uri.dataFromBytes(data, mimeType: mimeType);
    await _player.setUrl(uri.toString());
    await _player.play();
  }

  Future<void> stop() async {
    await _player.stop();
  }

  void dispose() {
    _player.dispose();
  }
}
