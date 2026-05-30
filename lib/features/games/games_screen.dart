import 'package:flutter/material.dart';
import '../../models/word.dart';

class GamesScreen extends StatefulWidget {
  const GamesScreen({Key? key}) : super(key: key);

  @override
  State<GamesScreen> createState() => _GamesScreenState();
}

class _GamesScreenState extends State<GamesScreen> {
  List<WordModel> items = wordsSample;
  List<int> selected = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Juegos'), backgroundColor: const Color(0xFF3A7BD5)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Memoria visual', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, childAspectRatio: 1),
                itemCount: items.length,
                itemBuilder: (c, i) {
                  final it = items[i];
                  final sel = selected.contains(i);
                  return GestureDetector(
                    onTap: () => setState(() => sel ? selected.remove(i) : selected.add(i)),
                    child: Card(
                      color: sel ? Colors.orangeAccent : Colors.white,
                      child: Center(child: Text(it.text, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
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

