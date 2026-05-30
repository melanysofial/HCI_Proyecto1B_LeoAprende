import 'package:flutter/material.dart';
import '../../models/syllable.dart';

class SyllablesScreen extends StatefulWidget {
  const SyllablesScreen({Key? key}) : super(key: key);

  @override
  State<SyllablesScreen> createState() => _SyllablesScreenState();
}

class _SyllablesScreenState extends State<SyllablesScreen> {
  String target = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sílabas'), backgroundColor: const Color(0xFF3A7BD5)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              children: syllablesSample.map((s) => Draggable<String>(
                data: s.text,
                feedback: Material(child: Chip(label: Text(s.text, style: const TextStyle(fontSize: 28)))),
                childWhenDragging: Opacity(opacity: 0.3, child: Chip(label: Text(s.text, style: const TextStyle(fontSize: 24)))),
                child: Chip(label: Text(s.text, style: const TextStyle(fontSize: 24))),
              )).toList(),
            ),
            const SizedBox(height: 36),
            DragTarget<String>(
              builder: (context, candidate, rejected) {
                return Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: Colors.white, border: Border.all(color: Colors.black12)),
                  child: Center(child: Text(target.isEmpty ? 'Arrastra aquí las sílabas' : target, style: const TextStyle(fontSize: 36))),
                );
              },
              onAcceptWithDetails: (details) => setState(() => target = (target + details.data)),
            ),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: () => setState(() => target = ''), child: const Text('Reiniciar'))
          ],
        ),
      ),
    );
  }
}


