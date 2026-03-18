import 'package:audioplayers/audioplayers.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();

  double _volume = 1.0;

  String? _currentPath;

  /// Reproducir canción desde assets
  Future<void> play(String assetPath) async {
    _currentPath = assetPath;

    await _player.stop();

    await _player.play(
      AssetSource(assetPath.replaceFirst("assets/", "")),
      volume: _volume,
    );
  }

  /// Pausar reproducción
  Future<void> pause() async {
    await _player.pause();
  }

  /// Reanudar reproducción
  Future<void> resume() async {
    await _player.resume();
  }

  /// Detener reproducción
  Future<void> stop() async {
    await _player.stop();
  }

  /// Ajustar volumen (0.0 - 1.0)
  Future<void> setVolume(double value) async {
    _volume = value.clamp(0.0, 1.0);

    await _player.setVolume(_volume);
  }

  /// Obtener volumen actual
  double get volume => _volume;

  /// Ruta actual
  String? get currentPath => _currentPath;

  /// Liberar recursos
  Future<void> dispose() async {
    await _player.dispose();
  }
}
