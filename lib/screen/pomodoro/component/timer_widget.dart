import 'package:flutter/material.dart';
import '../../../config/colors.dart';

class TimerWidget extends StatelessWidget {
  final Color backgroundColor;
  final String time;
  const TimerWidget({required this.time, required this.backgroundColor, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 15),
      padding: const EdgeInsets.all(15),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
      ),
      child: Text(
        time,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 100,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}