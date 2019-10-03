import 'package:flutter/material.dart';
import 'package:alert_app/Screens/signin.dart';
import 'Screens/selectcountry.dart';
import 'Screens/splashscreen.dart';
import 'config.dart';
import 'Screens/purchasecode.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'dart:async';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'Screens/alertshare.dart';
import 'models/Alert.dart';
import 'dart:convert';
import 'package:flutter_background_geolocation/flutter_background_geolocation.dart' as bg;


void main() => runApp(MaterialApp(
  home: MyApp(),
),);

final Map<String, Item> _items = <String, Item>{};
Item _itemForMessage(Map<String, dynamic> message) {
  final dynamic data = message['data'] ?? message;
  final String itemId = data['id'];
  final Item item = _items.putIfAbsent(itemId, () => Item(itemId: itemId, message: data['message'], alert: data['alert']))
    ..status = data['status'];
  return item;
}

class Item {
  Item({this.itemId, this.message, this.alert});
  final String itemId;
  final String message;
  final String alert;

  StreamController<Item> _controller = StreamController<Item>.broadcast();
  Stream<Item> get onChanged => _controller.stream;

  String _status;
  String get status{
    return _status;
  }
  set status(String value) {
    _status = value;
    _controller.add(this);
  }

  static final Map<String, Route<void>> routes = <String, Route<void>>{};
  Route<void> get route {
    final String routeName = '/alert/$itemId';
    Map<String, dynamic> alertMap = jsonDecode(alert);
    return routes.putIfAbsent(
      routeName,
          () => MaterialPageRoute<void>(
        settings: RouteSettings(name: routeName),
        builder: (BuildContext context) => AlertShare(alert: Alert.fromJson(alertMap),),
      ),
    );
  }
}

class MyApp extends StatefulWidget {


  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  CustomerAccessToken token;

  bool loading = true;

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging();

  Widget _buildDialog(BuildContext context, Item item) {
    return AlertDialog(
      content: Text(item.message),
      actions: <Widget>[
        FlatButton(
          child: const Text('CLOSE'),
          onPressed: () {
            Navigator.pop(context, false);
          },
        ),
        FlatButton(
          child: const Text('SHOW'),
          onPressed: () {
            Navigator.pop(context, true);
          },
        ),
      ],
    );
  }

  Future<bool> _showItemDialog(Map<String, dynamic> message) async {
    Item _item = _itemForMessage(message);
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context){
        return _buildDialog(context, _item);
      },
    );
  }

  void _navigateToItemDetail(Map<String, dynamic> message) {
    final Item item = _itemForMessage(message);
    // Clear away dialogs
    Navigator.popUntil(context, (Route<dynamic> route) => route is PageRoute);
    if (!item.route.isCurrent) {
      Navigator.push(context, item.route);
    }
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _firebaseMessaging.configure(
      onMessage: (Map<String, dynamic> message) async {
        print("onMessage: $message");
        bool shouldNavigate = await _showItemDialog(message);
        if (shouldNavigate == true) {
          _navigateToItemDetail(message);
        }
      },
      onLaunch: (Map<String, dynamic> message) async {
        print("onLaunch: $message");
        _navigateToItemDetail(message);
      },
      onResume: (Map<String, dynamic> message) async {
        print("onResume: $message");
        _navigateToItemDetail(message);
      },
    );
    _firebaseMessaging.requestNotificationPermissions(
        const IosNotificationSettings(sound: true, badge: true, alert: true));
    _firebaseMessaging.onIosSettingsRegistered
        .listen((IosNotificationSettings settings) {
      print("Settings registered: $settings");
    });
    checkToken();

////
    // 1.  Listen to events (See docs for all 12 available events).
    //

    // Fired whenever a location is recorded
    bg.BackgroundGeolocation.onLocation((bg.Location location) {
      print('[location] - $location');
    });

    // Fired whenever the plugin changes motion-state (stationary->moving and vice-versa)
    bg.BackgroundGeolocation.onMotionChange((bg.Location location) {
      print('[motionchange] - $location');
    });

    // Fired whenever the state of location-services changes.  Always fired at boot
    bg.BackgroundGeolocation.onProviderChange((bg.ProviderChangeEvent event) {
      print('[providerchange] - $event');
    });

    ////
    // 2.  Configure the plugin
    //
    bg.BackgroundGeolocation.ready(bg.Config(
        desiredAccuracy: bg.Config.DESIRED_ACCURACY_HIGH,
        distanceFilter: 10.0,
        stopOnTerminate: false,
        startOnBoot: true,
        debug: true,
        logLevel: bg.Config.LOG_LEVEL_VERBOSE
    )).then((bg.State state) {
      if (!state.enabled) {
        ////
        // 3.  Start the plugin.
        //
        bg.BackgroundGeolocation.start();
      }
    });

  }

  void checkToken() async{
    await authBloc.loadState();
    setState(() {

      loading = false;
    });
  }


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: Config.navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'Alert App',
      theme: ThemeData(
        primarySwatch: Colors.red,
          fontFamily: 'Helvetica'
      ),
      home: loading? CircularProgressIndicator(): authBloc.user == null ? SignIn() : getNextScreen(),
    );
  }

  Widget getNextScreen() {

    if(authBloc.user != null && authBloc.user.purchaseCodeValidated == null){
      return PurchaseCode();
    }else if(authBloc.user != null && authBloc.user.country == null) {
      return SelectCountry();
    }else{
      return SplashScreen();
    }
  }
}
