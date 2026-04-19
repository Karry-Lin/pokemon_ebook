import 'package:audioplayers/audioplayers.dart';

class BgmService {
  BgmService._();

  static final BgmService instance = BgmService._();
  final AudioPlayer _player = AudioPlayer();
  bool _inited = false;

  Future<void> initAndPlay() async {
    if (_inited) return;
    _inited = true;
    await _player.setReleaseMode(ReleaseMode.loop);
    await _player.play(AssetSource('music/background.mp3'));
  }

  Future<void> stop() => _player.stop();
  Future<void> pause() => _player.pause();
  Future<void> resume() => _player.resume();
  Future<void> dispose() => _player.dispose();
}
