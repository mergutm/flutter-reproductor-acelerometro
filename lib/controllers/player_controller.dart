import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../models/song.dart';
import '../services/song_service.dart';
import '../services/audio_service.dart';

class PlayerController extends ChangeNotifier {
  final SongService _songService = SongService();
  final AudioService _audioService = AudioService();

  List<Song> songs = [];
  Song? currentSong;

  double volume = 1.0;

  StreamSubscription? _sensorSubscription;

  DateTime _lastShake = DateTime.now();

  /// Inicialización
  Future<void> init() async {
    songs = await _songService.loadSongs();

    if (songs.isNotEmpty) {
      currentSong = songs.first;
    }

    _startSensors();

    notifyListeners();
  }

  /// Reproducir canción
  Future<void> playSong(Song song) async {
    currentSong = song;

    await _audioService.play(song.assetPath);

    notifyListeners();
  }

  /// Play/Pause simple
  Future<void> togglePlay() async {
    await _audioService.resume();
  }

  /// Ajustar volumen
  Future<void> setVolume(double value) async {
    volume = value.clamp(0.0, 1.0);

    await _audioService.setVolume(volume);

    notifyListeners();
  }

  /// Selección aleatoria
  Future<void> playRandom() async {
    if (songs.isEmpty) return;

    final random = Random();
    final song = songs[random.nextInt(songs.length)];

    await playSong(song);
  }

  /// Sensores
  void _startSensors() {
    _sensorSubscription = accelerometerEventStream().listen((event) {
      final x = event.x;
      final y = event.y;
      final z = event.z;

      // ----------- VOLUMEN POR INCLINACIÓN -----------
      double newVolume = ((y + 10) / 20).clamp(0.0, 1.0);

      setVolume(newVolume);

      // ----------- DETECCIÓN DE SHAKE -----------
      double magnitude = sqrt(x * x + y * y + z * z);

      if (magnitude > 15) {
        final now = DateTime.now();

        if (now.difference(_lastShake).inMilliseconds > 1000) {
          _lastShake = now;
          playRandom();
        }
      }
    });
  }

  /// Liberar recursos
  @override
  void dispose() {
    _sensorSubscription?.cancel();
    _audioService.dispose();

    super.dispose();
  }
}
