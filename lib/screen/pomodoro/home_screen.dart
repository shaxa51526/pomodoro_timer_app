import 'dart:async';
import 'package:flutter/material.dart';
import '../../config/colors.dart';
import '../../config/enums.dart';
import '../../config/texts.dart';
import 'component/timer_widget.dart';

class PomodoroScreen extends StatefulWidget {
  const PomodoroScreen({super.key});

  @override
  State<PomodoroScreen> createState() => _PomodoroScreenState();
}

class _PomodoroScreenState extends State<PomodoroScreen> {
  Timer? timer;
  TimerStatus status = TimerStatus.working;
  int tick = 25 * 60;
  int countWork = 0;
  int countRest = 0;

  void run() {
    timer = Timer.periodic(const Duration(milliseconds: 1), (_) {
      setState(() {
        --tick;
        if (tick <= 0) {
          timer?.cancel();

          if (status == TimerStatus.working) {
            countRest++;
            if (countRest == 4) {
              status = TimerStatus.longResting;
              tick = 15 * 60;
              countRest = 0;
            } else {
              status = TimerStatus.resting;
              tick = 5 * 60;
            }
          } else if (status == TimerStatus.resting || status == TimerStatus.longResting) {
            countWork++;
            status = TimerStatus.working;
            tick = 25 * 60;
          }
        }
      });
    });
  }

  String intToTime(int tick) {
    String minute = "${tick ~/ 60}".padLeft(2, "0");
    String second = "${tick % 60}".padLeft(2, "0");
    return "$minute:$second";
  }

  Widget buildButton({void Function()? onPressed, required String title}) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 100),
        alignment: Alignment.center,
        backgroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 40),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: status == TimerStatus.working
              ? AppColors.red
              : AppColors.green,
          fontSize: 32,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: status == TimerStatus.working
          ? AppColors.red
          : AppColors.green,
      appBar: AppBar(
        backgroundColor: status == TimerStatus.working
            ? AppColors.red
            : AppColors.green,
        title: const Text(
          AppTexts.appName,
          style: TextStyle(color: Colors.white, fontSize: 48),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 60),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  status == TimerStatus.working
                      ? AppTexts.work
                      : status == TimerStatus.resting
                      ? AppTexts.breakTime
                      : AppTexts.longBreak,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TimerWidget(
                  time: intToTime(tick),
                  backgroundColor: status == TimerStatus.working
                      ? AppColors.pink
                      : AppColors.lightGreen,
                ),
                buildButton(
                  onPressed: run,
                  title: status == TimerStatus.working
                      ? AppTexts.startWork
                      : AppTexts.startBreakTime,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
