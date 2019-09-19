import 'package:flutter/material.dart';
import 'package:alert_app/Screens/signin.dart';
import 'config.dart';
import 'Screens/purchasecode.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'Screens/settings.dart';
import 'dart:async';
import 'package:firebase_messaging/firebase_messaging.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {


  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  CustomerAccessToken token;

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging();

//  Widget _buildDialog(BuildContext context, Item item) {
//    return AlertDialog(
//      content: Text("Item ${item.itemId} has been updated"),
//      actions: <Widget>[
//        FlatButton(
//          child: const Text('CLOSE'),
//          onPressed: () {
//            Navigator.pop(context, false);
//          },
//        ),
//        FlatButton(
//          child: const Text('SHOW'),
//          onPressed: () {
//            Navigator.pop(context, true);
//          },
//        ),
//      ],
//    );
//  }
//
//  void _showItemDialog(Map<String, dynamic> message) {
//    showDialog<bool>(
//      context: context,
//      builder: (_) => _buildDialog(context, _itemForMessage(message)),
//    ).then((bool shouldNavigate) {
//      if (shouldNavigate == true) {
//        //_navigateToItemDetail(message);
//      }
//    });
//  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _firebaseMessaging.configure(
      onMessage: (Map<String, dynamic> message) async {
        print("onMessage: $message");
        //_showItemDialog(message);
      },
      onLaunch: (Map<String, dynamic> message) async {
        print("onLaunch: $message");
        //_navigateToItemDetail(message);
      },
      onResume: (Map<String, dynamic> message) async {
        print("onResume: $message");
        //_navigateToItemDetail(message);
      },
    );
    _firebaseMessaging.requestNotificationPermissions(
        const IosNotificationSettings(sound: true, badge: true, alert: true));
    _firebaseMessaging.onIosSettingsRegistered
        .listen((IosNotificationSettings settings) {
      print("Settings registered: $settings");
    });
//    _firebaseMessaging.getToken().then((String token) {
//      assert(token != null);
//
//      //print(token);
//
//
//    });
    checkToken();

  }

  void checkToken() async{
    CustomerAccessToken accessToken = await authBloc.getToken();
    setState(() {
      //token = accessToken;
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
      home: token == null ? SignIn() : PurchaseCode(),
    );
  }
}
