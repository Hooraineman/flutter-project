import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'theme.dart';

// Week 12 is UI only: no Firebase or API code is started here.
void main() => runApp(const StitchFlowApp());

class StitchFlowApp extends StatelessWidget {
  const StitchFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StitchFlow',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const SplashScreen(),
    );
  }
}
