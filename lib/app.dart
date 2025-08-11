import 'package:flutter/material.dart';
import 'screen/pomodoro/home_screen.dart';

class PomodoroApp extends StatelessWidget {
  const PomodoroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const PomodoroScreen(),
    );
  }
}
