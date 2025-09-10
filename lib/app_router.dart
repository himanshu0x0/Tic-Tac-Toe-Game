import 'package:go_router/go_router.dart';
import 'features/home/home_screen.dart';
import 'features/game/game_screen.dart';
import 'features/result/result_screen.dart';
import 'features/home/player_name_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(path: '/player-names', builder: (context, state) => const PlayerNameScreen()),
    GoRoute(
      path: '/game',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        return GameScreen(
          mode: extra['mode'] ?? 'local',
          passAndPlay: extra['passAndPlay'] ?? true,
        );
      },
    ),
    GoRoute(
      path: '/result',
      builder: (context, state) {
        final result = state.extra as String? ?? "";
        return ResultScreen(result: result);
      },
    ),
  ],
);
