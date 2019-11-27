import 'dart:isolate';

import 'package:flutter/material.dart';
import 'package:alert_app/Screens/signin.dart';
import 'package:flutter/services.dart';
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
import 'dart:math' show cos, sqrt, asin;
import 'package:fluttertoast/fluttertoast.dart';
//import 'package:android_alarm_manager/android_alarm_manager.dart';
import 'package:backgroundlocation/backgroundlocation.dart';
//import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'dart:io' show Platform;

void printHello() {
  final DateTime now = DateTime.now();
  final int isolateId = Isolate.current.hashCode;
  print("[$now] Hello, world! isolate=${isolateId} function='$printHello'");
}

main() async {
  await FlutterDownloader.initialize();
  final int helloAlarmID = 0;
  //await AndroidAlarmManager.initialize();
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyApp(),
  ),);
  //var isolateSetup = await AndroidAlarmManager.periodic(const Duration(minutes: 1), helloAlarmID, printHello);
  //var isolateSetup1 = await AndroidAlarmManager.locationRequest(helloAlarmID, printHello);
  //print(isolateSetup);
}

final Map<String, Item> _items = <String, Item>{};
Item _itemForMessage(Map<String, dynamic> message) {
  final dynamic data = message['data'] ?? message;
  final String itemId = data['id'];
  final Item item = _items.putIfAbsent(itemId, () => Item(itemId: itemId, message: data['message'], alert: data['alert']))
    ..status = data['status'];
  return item;
}

//class LocationLog{
//  DateTime date;
//  bg.Location location;
//  double speed;
//
//  LocationLog({this.date, this.location, this.speed});
//}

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
    var alertObj = Alert.fromJson(alertMap);
    print(alertObj);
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

  Location _locationService  = new Location();

  CustomerAccessToken token;

  bool loading = true;

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging();

  //List<LocationLog> locations = List();

  static void backgroundCallback(List<LocationData> locations) async {
    print('Sample app received data location: $locations');

//    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = new FlutterLocalNotificationsPlugin();
//    var initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
//    var initializationSettingsIOS = IOSInitializationSettings();
//    var initializationSettings = InitializationSettings(initializationSettingsAndroid, initializationSettingsIOS);
//    flutterLocalNotificationsPlugin.initialize(initializationSettings);
//
//    var androidPlatformChannelSpecifics = new AndroidNotificationDetails(
//        'location_update', 'Location Updates', 'You will receive location updates here',
//        importance: Importance.Max, priority: Priority.High);
//    var iOSPlatformChannelSpecifics = new IOSNotificationDetails();
//    var platformChannelSpecifics = new NotificationDetails(
//        androidPlatformChannelSpecifics, iOSPlatformChannelSpecifics);
//    await flutterLocalNotificationsPlugin.show(
//        0, 'New Location Received !', "${locations[0].latitude}, ${locations[0].longitude}, ${locations[0].speed}", platformChannelSpecifics);

  }

  static void backgroundCallback1(List<dynamic> sensors) async {
    print('Sample app received data sensor'+ sensors[0]["x"].toString()+":"+sensors[0]["y"].toString()+":"+sensors[0]["z"].toString()
        +":speed "+sensors[0]["speed"].toString());

//    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = new FlutterLocalNotificationsPlugin();
//    var initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
//    var initializationSettingsIOS = IOSInitializationSettings();
//    var initializationSettings = InitializationSettings(initializationSettingsAndroid, initializationSettingsIOS);
//    flutterLocalNotificationsPlugin.initialize(initializationSettings);
//
//    var androidPlatformChannelSpecifics = new AndroidNotificationDetails(
//        'location_update', 'Location Updates', 'You will receive location updates here',
//        importance: Importance.Max, priority: Priority.High);
//    var iOSPlatformChannelSpecifics = new IOSNotificationDetails();
//    var platformChannelSpecifics = new NotificationDetails(
//        androidPlatformChannelSpecifics, iOSPlatformChannelSpecifics);
//    double x = sensors[0]["x"] as double;
//    double y = sensors[0]["y"] as double;
//    double z = sensors[0]["z"] as double;
//    double s = sensors[0]["speed"] as double;
//
//    if(
//    //(x.abs() > 15 || y.abs() > 15 || z.abs() > 15) &&
//    s > 5){
//      await flutterLocalNotificationsPlugin.show(
//          0, 'Speed greater than 5km/hr !', x.toStringAsFixed(3)+":"+y.toStringAsFixed(3)+":"
//          +z.toStringAsFixed(3)
//          +":speed "+s.toString(),
//          platformChannelSpecifics);
//    }
//
//    if(
//    (x.abs() > 25 || y.abs() > 25 || z.abs() > 25) &&
//        s > 25){
//      await flutterLocalNotificationsPlugin.show(
//          0, 'Accident Detected !', x.toStringAsFixed(3)+":"+y.toStringAsFixed(3)+":"
//          +z.toStringAsFixed(3)
//          +":speed "+s.toString(),
//          platformChannelSpecifics);
//    }

  }

  void _registerListener() async {
    bool _permission = await _locationService.requestPermission();
    print("Permission: $_permission");
    if (_permission) {
      bool statusBackgroundLocation = await _locationService.registerBackgroundLocation(backgroundCallback);
      bool statusBackgroundLocation1 = await _locationService.registerBackgroundSensor(backgroundCallback1);
      print("statusBackgroundLocation: $statusBackgroundLocation : $statusBackgroundLocation1");
    } else {
      print("Permission denied");
    }

  }

  void _removeListener() async {
    await _locationService.removeBackgroundLocation();
  }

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
    if (Platform.isAndroid) {
      // Android-specific code
      _registerListener();
    } else if (Platform.isIOS) {
      // iOS-specific code
    }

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
//    bg.BackgroundGeolocation.onLocation((bg.Location location) {
//      print('[location] - $location');
//      double distance = calculateDistance(
//          location.coords.latitude,
//          location.coords.longitude,
//          locations.last.location.coords.latitude,
//          locations.last.location.coords.longitude
//      );
//      Duration time = DateTime.now().difference(locations.last.date);
//      double speed = distance/(time.inMinutes/60);
//      locations.add(LocationLog(date: DateTime.now(), location: location, speed: speed));
//      Fluttertoast.showToast(msg: "speed ${speed.toString()} time ${time.toString()} location ${location.coords.toString()}");
//
//    });

    // Fired whenever the plugin changes motion-state (stationary->moving and vice-versa)
//    bg.BackgroundGeolocation.onMotionChange((bg.Location location) {
//      print('[motionchange] - $location');
//
//    });

    // Fired whenever the state of location-services changes.  Always fired at boot
//    bg.BackgroundGeolocation.onProviderChange((bg.ProviderChangeEvent event) {
//      print('[providerchange] - $event');
//    });

    ////
    // 2.  Configure the plugin
    //
//    bg.BackgroundGeolocation.ready(bg.Config(
//        desiredAccuracy: bg.Config.DESIRED_ACCURACY_HIGH,
//        distanceFilter: 10.0,
//        stopOnTerminate: false,
//        startOnBoot: true,
//        debug: true,
//        logLevel: bg.Config.LOG_LEVEL_VERBOSE
//    )).then((bg.State state) {
//      if (!state.enabled) {
//        ////
//        // 3.  Start the plugin.
//        //
//        bg.BackgroundGeolocation.start();
//      }
//    });

  }

  void checkToken() async{
    await authBloc.loadState();
    setState(() {

      loading = false;
    });
  }

  Future<bool> _willPopCallback() async {
    SystemChannels.platform.invokeMethod('SystemNavigator.pop');
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: _willPopCallback,
        child: MaterialApp(
        navigatorKey: Config.navigatorKey,
        debugShowCheckedModeBanner: false,
        title: 'Alert App',
        theme: ThemeData(
            primarySwatch: Colors.red,
            fontFamily: 'Helvetica'
        ),
        home: loading? CircularProgressIndicator(): authBloc.user == null ? SignIn() : getNextScreen(),
      ),
        );
  }

  Widget getNextScreen() {

    if(authBloc.user != null && (authBloc.user.purchaseCodeValidated == null && authBloc.user.limitedAccess == false)){
      return PurchaseCode();
    }else if(authBloc.user != null && authBloc.user.country == null) {
      return SelectCountry();
    }else{
      return SplashScreen();
    }
  }

  double calculateDistance(lat1, lon1, lat2, lon2){
    var p = 0.017453292519943295;
    var c = cos;
    var a = 0.5 - c((lat2 - lat1) * p)/2 +
        c(lat1 * p) * c(lat2 * p) *
            (1 - c((lon2 - lon1) * p))/2;
    return 12742 * asin(sqrt(a));
  }
}
