import 'package:flutter/material.dart';
import '../controllers/player_controller.dart';
import '../models/song.dart';

class SongList extends StatelessWidget {
  final PlayerController controller;

  const SongList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final songs = controller.songs;
    final current = controller.currentSong;

    if (songs.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      itemCount: songs.length,
      itemBuilder: (context, index) {
        final Song song = songs[index];
        final isSelected = song == current;

        return ListTile(
          title: Text(song.title),
          subtitle: Text(song.artist),

          selected: isSelected,

          onTap: () {
            controller.playSong(song);
          },

          trailing: isSelected ? const Icon(Icons.play_arrow) : null,
        );
      },
    );
  }
}
