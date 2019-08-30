import 'package:flutter/material.dart';
import 'package:alert_app/Screens/signin.dart';
import 'package:alert_app/Screens/createprofile.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Alert App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Createprofile(),
    );
  }
}
