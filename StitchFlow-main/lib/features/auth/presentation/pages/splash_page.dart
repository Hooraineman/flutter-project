import 'package:flutter/material.dart';
import 'package:stitchflow/core/router/routes.dart';
import 'package:stitchflow/core/theme/app_theme.dart';
import 'package:stitchflow/core/widgets/logo.dart';

// ---------- 1. Splash ----------
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override
  State<SplashPage> createState() => _SplashState();
}

class _SplashState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) Navigator.pushReplacementNamed(context, Routes.login);
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color.fromRGBO(38, 9, 9, 1),
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
  width: 96,
  height: 96,
  decoration: BoxDecoration(
    color: C.iv,
    borderRadius: BorderRadius.circular(30),
  ),
  clipBehavior: Clip.antiAlias,
  child: Image.asset(
    'assets/images/splash_image.jpeg',
    fit: BoxFit.cover,
  ),
),
            gap(18),
            Text('StitchFlow', style: serif(26, c: Colors.white)),
            gap(6),
            Text('Measure. Stitch. Deliver.', style: sans(13, c: Colors.white70)),
            gap(24),
            Row(mainAxisSize: MainAxisSize.min, children: [
              for (var i = 0; i < 3; i++)
                Container(
                  width: 7,
                  height: 7,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                      shape: BoxShape.circle, color: Colors.white.withValues(alpha: i == 0 ? 1 : .4)),
                ),
            ]),
          ]),
        ),
      );
}

