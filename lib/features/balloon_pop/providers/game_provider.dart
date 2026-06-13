import 'package:flutter_riverpod/flutter_riverpod.dart';

class GameNotifier extends StateNotifier<int> {
  GameNotifier() : super(0);

  void popBalloon() {
    state++;
  }

  void reset() {
    state = 0;
  }
}

final scoreProvider = StateNotifierProvider<GameNotifier, int>(
  (ref) => GameNotifier(),
);
