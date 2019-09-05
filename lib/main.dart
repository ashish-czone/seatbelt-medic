import 'package:flutter/material.dart';
import 'package:alert_app/Screens/signin.dart';
import 'config.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: Config.navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'Alert App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
          fontFamily: 'Helvetica'
      ),
      home: SignIn(),
    );
  }
}
