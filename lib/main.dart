import 'package:flutter/material.dart';
import 'package:alert_app/Screens/signin.dart';
import 'config.dart';
import 'Screens/purchasecode.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'Screens/splashscreen.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {


  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  CustomerAccessToken token;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkToken();

  }

  void checkToken() async{
    CustomerAccessToken accessToken = await authBloc.getToken();
    setState(() {
      token = accessToken;
    });
  }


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
      home: token == null ? SplashScreen() : SplashScreen(),
    );
  }
}
