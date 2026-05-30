import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(userProgressProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil'), backgroundColor: const Color(0xFF3A7BD5)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 12),
            CircleAvatar(radius: 44, child: const Icon(Icons.person, size: 44)),
            const SizedBox(height: 12),
            Text('Nivel ${progress.level}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('XP: ${progress.xp}  •  Monedas: ${progress.coins}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 24),
            const Text('Insignias', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(spacing: 12, children: [
              Chip(label: Text('Primera letra')), Chip(label: Text('5 prácticas'))
            ])
          ],
        ),
      ),
    );
  }
}

