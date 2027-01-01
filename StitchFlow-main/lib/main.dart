import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:stitchflow/app.dart';
import 'package:stitchflow/injection.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  DI.init();

  runApp(const StitchFlowApp());
}