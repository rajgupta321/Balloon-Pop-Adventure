import 'package:go_router/go_router.dart';

import '../features/balloon_pop/screens/home_screen.dart';
import '../features/balloon_pop/screens/start_screen.dart';
import '../features/balloon_pop/screens/win_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const StartScreen()),
    GoRoute(path: '/game', builder: (context, state) => const HomeScreen()),
    GoRoute(path: '/win', builder: (context, state) => const WinScreen()),
  ],
);
