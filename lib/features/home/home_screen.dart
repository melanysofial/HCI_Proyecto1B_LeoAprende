import 'package:flutter/material.dart';
import '../../widgets/owl_widget.dart';
import '../../widgets/big_play_button.dart';
import '../../widgets/audio_button.dart';
import '../../widgets/activity_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF3A7BD5), Color(0xFF00B4DB)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(width: 48),
                    const OwlWidget(size: 100),
                    AudioButton(onTap: () {
                      // global audio help
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Center(child: BigPlayButton(onTap: () { Navigator.of(context).pushNamed('/letters'); })),
              const SizedBox(height: 16),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 16),
                        ActivityCard(title: '📖 Lectura', icon: Icons.menu_book, onTap: () => Navigator.of(context).pushNamed('/letters')),
                        ActivityCard(title: '✏️ Escritura', icon: Icons.edit, onTap: () => Navigator.of(context).pushNamed('/words')),
                        ActivityCard(title: '🎤 Pronunciación', icon: Icons.mic, onTap: () => Navigator.of(context).pushNamed('/voice')),
                        ActivityCard(title: '🎮 Juegos', icon: Icons.sports_esports, onTap: () => Navigator.of(context).pushNamed('/games')),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 72,
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(onPressed: () => Navigator.of(context).pushNamed('/home'), icon: const Icon(Icons.home, color: Colors.blue, size: 34)),
            IconButton(onPressed: () => Navigator.of(context).pushNamed('/letters'), icon: const Icon(Icons.text_fields, color: Colors.grey, size: 34)),
            IconButton(onPressed: () => Navigator.of(context).pushNamed('/games'), icon: const Icon(Icons.videogame_asset, color: Colors.grey, size: 34)),
            IconButton(onPressed: () => Navigator.of(context).pushNamed('/profile'), icon: const Icon(Icons.person, color: Colors.grey, size: 34)),
          ],
        ),
      ),
    );
  }
}

