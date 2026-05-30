import 'package:flutter/material.dart';
import '../../models/word.dart';
import '../../core/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WordsScreen extends ConsumerWidget {
  const WordsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tts = ref.read(ttsServiceProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Palabras'), backgroundColor: const Color(0xFF3A7BD5)),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: wordsSample.length,
        itemBuilder: (c, i) {
          final w = wordsSample[i];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: CircleAvatar(child: Text(w.text[0].toUpperCase())),
              title: Text(w.text, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              trailing: IconButton(icon: const Icon(Icons.volume_up), onPressed: () => tts.speak(w.text)),
            ),
          );
        },
      ),
    );
  }
}

