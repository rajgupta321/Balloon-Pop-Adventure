import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'routes/app_router.dart';

void main() {
  runApp(const ProviderScope(child: BalloonPopApp()));
}

class BalloonPopApp extends StatelessWidget {
  const BalloonPopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      title: 'Balloon Pop Adventure',
      routerConfig: appRouter,
    );
  }
}
