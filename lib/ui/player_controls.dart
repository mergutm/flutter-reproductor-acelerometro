import 'package:flutter/material.dart';
import '../controllers/player_controller.dart';

class PlayerControls extends StatelessWidget {
  final PlayerController controller;

  const PlayerControls({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final song = controller.currentSong;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (song != null) ...[
            Text(
              song.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(song.artist),
          ] else ...[
            const Text("No hay canción seleccionada"),
          ],

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.play_arrow),
                onPressed: () {
                  if (song != null) {
                    controller.playSong(song);
                  }
                },
              ),

              IconButton(
                icon: const Icon(Icons.shuffle),
                onPressed: () {
                  controller.playRandom();
                },
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text("Volumen: ${(controller.volume * 100).toInt()}%"),
        ],
      ),
    );
  }
}
