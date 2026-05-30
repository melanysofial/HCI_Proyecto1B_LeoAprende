import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/user_progress.dart';

class AiService {
  // Detect confused letters and recommend repeats
  List<String> analyzeMistakes(UserProgress p) {
    final sorted = p.mistakes.entries.toList();
    sorted.sort((a, b) => b.value.compareTo(a.value));
    return sorted.map((e) => e.key).take(3).toList();
  }

  // Suggest difficulty level based on mistakes
  int suggestDifficulty(UserProgress p) {
    final totalMistakes = p.mistakes.values.fold<int>(0, (s, e) => s + e);
    if (totalMistakes >= 10) return 1; // easy
    if (totalMistakes >= 4) return 2; // medium
    return 3; // normal
  }
}

final aiServiceProvider = Provider((ref) => AiService());

