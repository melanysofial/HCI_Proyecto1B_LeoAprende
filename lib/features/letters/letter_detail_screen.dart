import 'package:flutter/material.dart';
import '../../models/letter.dart';
import '../../core/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LetterDetailScreen extends ConsumerWidget {
  final String letterId;
  const LetterDetailScreen({Key? key, required this.letterId}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tts = ref.read(ttsServiceProvider);
    final letter = lettersSample.firstWhere((l) => l.id == letterId, orElse: () => lettersSample.first);

    return Scaffold(
      appBar: AppBar(title: Text('Letra ${letter.char}'), backgroundColor: const Color(0xFF3A7BD5)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 8),
            Text(letter.char, style: const TextStyle(fontSize: 160, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => tts.speak(letter.char),
              icon: const Icon(Icons.volume_up),
              label: const Text('Escuchar'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: letter.examples.length,
                itemBuilder: (context, i) {
                  final ex = letter.examples[i];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: CircleAvatar(child: Text(letter.char)),
                      title: Text(ex, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      trailing: IconButton(onPressed: () => tts.speak(ex), icon: const Icon(Icons.volume_up)),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}


