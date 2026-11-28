import 'dart:async';

import 'package:flutter/material.dart';

class TapTimer extends StatefulWidget {
  const TapTimer({super.key});

  @override
  State<TapTimer> createState() => TapTimerState();
}

class TapTimerState extends State<TapTimer> {
  int hrs = 0;
  int min = 0;
  int sec = 0;

  Timer? timer;
  bool isRunning = false;

  void startTimer() {
    if (isRunning) return;

    isRunning = true;

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        sec++;

        if (sec == 60) {
          sec = 0;
          min++;
        }

        if (min == 60) {
          min = 0;
          hrs++;
        }
      });
    });
  }

  void stopTimer() {
    timer?.cancel();
    isRunning = false;
  }

  void resetTimer() {
    timer?.cancel();
    isRunning = false;

    setState(() {
      hrs = 0;
      min = 0;
      sec = 0;
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  String format(int value) {
    return value.toString().padLeft(2, '0');
  }

  // Timer? timer;
  // bool isRunning = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      // body: Center(
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     children: [
      //       const Text(
      //         "Tap Timer",
      //         style: TextStyle(
      //           fontSize: 45,
      //           fontWeight: FontWeight.bold,
      //         ),
      //       ),

      //       const SizedBox(height: 30),

      //       Text(
      //         "${format(hrs)}:${format(min)}:${format(sec)}",
      //         style: const TextStyle(
      //           fontSize: 55,
      //           fontWeight: FontWeight.w300,
      //         ),
      //       ),

      //       const SizedBox(height: 40),

      //       Row(
      //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //         children: [
      //           ElevatedButton(
      //             onPressed: startTimer,
      //             child: const Text(
      //               "Start",
      //               style: TextStyle(color: Colors.black),
      //             ),
      //           ),

      //           ElevatedButton(
      //             onPressed: stopTimer,
      //             child: const Text(
      //               "Stop",
      //               style: TextStyle(color: Colors.red),
      //             ),
      //           ),

      //           ElevatedButton(
      //             onPressed: resetTimer,
      //             child: const Text(
      //               "Restart",
      //               style: TextStyle(color: Colors.blue),
      //             ),
      //           ),
      //         ],
      //       ),
      //     ]
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Text(
                "Tap Timer",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 50.0),
              ),
              Text(
                "$hrs:$min:$sec".toString(),
                style: TextStyle(fontWeight: FontWeight.w300, fontSize: 50.0),
              ),
              Row(
                children: [
                  Padding(padding: EdgeInsets.all(30.0)),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        sec++;
                        if (sec == 60) {
                          sec = 0;
                          min++;
                        }

                        if (min == 60) {
                          min = 0;
                          hrs++;
                        }
                      });
                    },
                    child: Text(
                      "Start",
                      style: TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: 20.0,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        timer?.cancel();
                      });
                    },
                    child: Text(
                      "Stop",
                      style: TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: 20.0,
                        color: Colors.red,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        hrs = 00;
                        min = 00;
                        sec = 00;
                      });
                    },
                    child: Text(
                      "Restart",
                      style: TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: 20.0,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
