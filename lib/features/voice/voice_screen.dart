import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/providers.dart';

class VoiceScreen extends ConsumerStatefulWidget {
  const VoiceScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<VoiceScreen> createState() => _VoiceScreenState();
}

class _VoiceScreenState extends ConsumerState<VoiceScreen> {
  String resultText = '';

  @override
  Widget build(BuildContext context) {
    final speech = ref.read(speechServiceProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Pronunciación'), backgroundColor: const Color(0xFF3A7BD5)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(resultText.isEmpty ? 'Presiona y habla' : resultText, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () async {
                final ok = await speech.init();
                if (!ok) return;
                speech.listen((text) => setState(() => resultText = text));
              },
              icon: const Icon(Icons.mic),
              label: const Text('Escuchar'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(onPressed: () => speech.stop(), icon: const Icon(Icons.stop), label: const Text('Detener'))
          ],
        ),
      ),
    );
  }
}

