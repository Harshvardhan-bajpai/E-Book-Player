import 'dart:async';
import 'package:audio_service/audio_service.dart';
import 'package:just_audio/just_audio.dart';
import 'database_service.dart';

class MyAudioHandler extends BaseAudioHandler {
  final AudioPlayer _player = AudioPlayer();

  StreamSubscription<Duration>? _positionSub;

  Future<void> playAudio(String path) async {
    await _player.setFilePath(path);

    final savedPosition = await DatabaseService.getPosition(path);

    await _player.seek(Duration(milliseconds: savedPosition));

    await _player.play();

    _positionSub?.cancel();

    _positionSub = _player.positionStream.listen((position) {
      DatabaseService.savePosition(
        path,
        position.inMilliseconds,
      );
    });
  }

  AudioPlayer get player => _player;

  @override
  Future<void> play() => _player.play();

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> stop() async {
    await _positionSub?.cancel();
    await _player.stop();
  }
}