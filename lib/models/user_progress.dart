import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserProgress {
  final int level;
  final int xp;
  final int coins;
  final Map<String, int> mistakes; // letter -> count

  UserProgress({
    this.level = 1,
    this.xp = 0,
    this.coins = 0,
    Map<String, int>? mistakes,
  }) : mistakes = mistakes ?? {};

  UserProgress copyWith({int? level, int? xp, int? coins, Map<String, int>? mistakes}) {
    return UserProgress(
      level: level ?? this.level,
      xp: xp ?? this.xp,
      coins: coins ?? this.coins,
      mistakes: mistakes ?? Map.from(this.mistakes),
    );
  }
}

class UserProgressNotifier extends StateNotifier<UserProgress> {
  UserProgressNotifier() : super(UserProgress());

  void addXp(int amount) {
    final newXp = state.xp + amount;
    var newLevel = state.level;
    if (newXp >= newLevel * 100) {
      newLevel += 1;
    }
    state = state.copyWith(level: newLevel, xp: newXp);
  }

  void addCoins(int amount) {
    state = state.copyWith(coins: state.coins + amount);
  }

  void addMistake(String key) {
    final m = Map<String, int>.from(state.mistakes);
    m[key] = (m[key] ?? 0) + 1;
    state = state.copyWith(mistakes: m);
  }
}



