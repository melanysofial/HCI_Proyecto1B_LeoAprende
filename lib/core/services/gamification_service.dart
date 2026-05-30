import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/user_progress.dart';

class GamificationService {
  void rewardSuccess(UserProgressNotifier notifier) {
    notifier.addXp(20);
    notifier.addCoins(5);
  }

  void rewardCompletion(UserProgressNotifier notifier) {
    notifier.addXp(100);
    notifier.addCoins(50);
  }
}

final gamificationServiceProvider = Provider((ref) => GamificationService());

