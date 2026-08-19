import 'dart:async';

import 'package:bloodapp/newhomepage.dart';
import 'package:flutter/material.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 3), _onDoneLoading);
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _onDoneLoading() {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const Newhomepage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              'Save',
              style: TextStyle(
                color: Colors.redAccent,
                fontSize: 35,
                fontWeight: FontWeight.w300,
              ),
            ),
            Text(
              'Life',
              style: TextStyle(
                color: Colors.redAccent,
                fontSize: 35,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
