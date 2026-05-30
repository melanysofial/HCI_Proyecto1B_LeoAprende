import 'package:flutter/material.dart';
import '../../models/letter.dart';

class LettersScreen extends StatelessWidget {
  const LettersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Letras'), backgroundColor: const Color(0xFF3A7BD5)),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        childAspectRatio: 1.1,
        children: lettersSample.map((l) {
          return GestureDetector(
            onTap: () => Navigator.of(context).pushNamed('/letters/${l.id}'),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              elevation: 6,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(l.char, style: const TextStyle(fontSize: 72, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 36,
                    child: Text(l.examples.join(' • '), textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, color: Colors.black54)),
                  )
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

