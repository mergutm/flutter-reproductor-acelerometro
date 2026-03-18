import 'package:flutter/material.dart';

import '../controllers/player_controller.dart';
import 'song_list.dart';
import 'player_controls.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PlayerController controller = PlayerController();

  @override
  void initState() {
    super.initState();
    controller.init();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(title: const Text("Reproductor")),

          body: Column(
            children: [
              Expanded(flex: 2, child: SongList(controller: controller)),

              const Divider(height: 1),

              Expanded(flex: 1, child: PlayerControls(controller: controller)),
            ],
          ),
        );
      },
    );
  }
}
