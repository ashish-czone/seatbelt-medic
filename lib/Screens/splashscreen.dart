import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

import 'enterotp.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen > {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Image.asset("assets/splash_screen.png", fit: BoxFit.contain,),
    );
  }
}
