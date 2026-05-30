import 'package:go_router/go_router.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/letters/letters_screen.dart';
import '../../features/letters/letter_detail_screen.dart';
import '../../features/syllables/syllables_screen.dart';
import '../../features/words/words_screen.dart';
import '../../features/voice/voice_screen.dart';
import '../../features/games/games_screen.dart';
import '../../features/profile/profile_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (c, s) => const SplashScreen()),
      GoRoute(path: '/home', builder: (c, s) => const HomeScreen()),
      GoRoute(path: '/letters', builder: (c, s) => const LettersScreen()),
      GoRoute(path: '/letters/:id', builder: (c, s) {
        final id = s.pathParameters['id'] ?? 'A';
        return LetterDetailScreen(letterId: id);
      }),
      GoRoute(path: '/syllables', builder: (c, s) => const SyllablesScreen()),
      GoRoute(path: '/words', builder: (c, s) => const WordsScreen()),
      GoRoute(path: '/voice', builder: (c, s) => const VoiceScreen()),
      GoRoute(path: '/games', builder: (c, s) => const GamesScreen()),
      GoRoute(path: '/profile', builder: (c, s) => const ProfileScreen()),
    ],
  );
}


