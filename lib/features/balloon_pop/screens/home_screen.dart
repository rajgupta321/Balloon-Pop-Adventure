import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/game_provider.dart';
import '../widgets/balloon_widget.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final List<int> balloons = [];
  final AudioPlayer player = AudioPlayer();
  Timer? balloonTimer;
  Timer? countdownTimer;

  int timeLeft = 30;

  @override
  void initState() {
    super.initState();

    // Spawn Balloons
    balloonTimer = Timer.periodic(const Duration(milliseconds: 800), (_) {
      final id = DateTime.now().millisecondsSinceEpoch;

      setState(() {
        balloons.add(id);
      });

      // Auto remove balloon after 7 sec
      Future.delayed(const Duration(seconds: 7), () {
        if (mounted) {
          setState(() {
            balloons.remove(id);
          });
        }
      });
    });

    // Game Timer
    countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        setState(() {
          timeLeft--;
        });
      } else {
        timer.cancel();
        balloonTimer?.cancel();

        context.go('/win');
      }
    });
  }

  @override
  void dispose() {
    balloonTimer?.cancel();
    countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final score = ref.watch(scoreProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: const Text("Balloon Pop Adventure"),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF87CEEB), Color(0xFFE3F2FD)],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 20,
              left: 20,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  "⭐ Stars: $score",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            Positioned(
              top: 90,
              left: 20,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  "⏰ Time: $timeLeft",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            ...balloons.map(
              (id) => BalloonWidget(
                key: ValueKey(id),
                onTap: () async {
                  await player.play(AssetSource('sounds/pop_sound.mp3'));

                  setState(() {
                    balloons.remove(id);
                  });

                  ref.read(scoreProvider.notifier).popBalloon();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
