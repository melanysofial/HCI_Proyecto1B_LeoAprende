import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/speech_service.dart';
import '../services/tts_service.dart';
import '../../models/user_progress.dart';

final speechServiceProvider = Provider<SpeechService>((ref) {
  return SpeechService();
});

final ttsServiceProvider = Provider<TtsService>((ref) {
  return TtsService();
});

final userProgressProvider = StateNotifierProvider<UserProgressNotifier, UserProgress>((ref) {
  return UserProgressNotifier();
});

