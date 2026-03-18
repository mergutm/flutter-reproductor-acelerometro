import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/song.dart';

class SongService {
  static const String _path = "assets/musica/songs.json";

  /// Cargar canciones desde JSON en assets
  Future<List<Song>> loadSongs() async {
    final String jsonString = await rootBundle.loadString(_path);

    final List<dynamic> jsonList = json.decode(jsonString);

    final List<Song> songs =
        jsonList.map((item) => Song.fromJson(item)).toList();

    return songs;
  }
}
