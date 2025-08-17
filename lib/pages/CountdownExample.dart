import 'dart:async';
import 'package:flutter/material.dart';

class CountdownExample extends StatefulWidget {
  @override
  _CountdownExampleState createState() => _CountdownExampleState();
}

class _CountdownExampleState extends State<CountdownExample> {
  int _countdown = 0; // initial countdown value
  Timer? _timer;

  void _startCountdown(int seconds) {
    setState(() {
      _countdown = seconds;
    });

    _timer?.cancel(); // stop any previous timer
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_countdown > 0) {
        setState(() {
          _countdown--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // cleanup
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Countdown Example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _countdown > 0 ? '$_countdown seconds left' : 'Done!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () =>
                  _startCountdown(10), // start countdown from 10 sec
              child: Text("Start Countdown"),
            ),
          ],
        ),
      ),
    );
  }
}
