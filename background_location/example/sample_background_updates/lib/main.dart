import 'dart:ffi';
import 'dart:core';
import 'package:flutter/material.dart';
import 'package:backgroundlocation/backgroundlocation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Background Location Notifier',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // Try running your application with "flutter run". You'll see the
        // application has a blue toolbar. Then, without quitting the app, try
        // changing the primarySwatch below to Colors.green and then invoke
        // "hot reload" (press "r" in the console where you ran "flutter run",
        // or simply save your changes to "hot reload" in a Flutter IDE).
        // Notice that the counter didn't reset back to zero; the application
        // is not restarted.
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(title: 'Background Location Notifier'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({Key key, this.title}) : super(key: key);

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Location _locationService  = new Location();


  @override
  void initState() {
    super.initState();


  }

  static void backgroundCallback(List<LocationData> locations) async {
    print('Sample app received data location: $locations');

    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = new FlutterLocalNotificationsPlugin();
    var initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
    var initializationSettingsIOS = IOSInitializationSettings();
    var initializationSettings = InitializationSettings(initializationSettingsAndroid, initializationSettingsIOS);
    flutterLocalNotificationsPlugin.initialize(initializationSettings);

    var androidPlatformChannelSpecifics = new AndroidNotificationDetails(
        'location_update', 'Location Updates', 'You will receive location updates here',
        importance: Importance.Max, priority: Priority.High);
    var iOSPlatformChannelSpecifics = new IOSNotificationDetails();
    var platformChannelSpecifics = new NotificationDetails(
        androidPlatformChannelSpecifics, iOSPlatformChannelSpecifics);
    //await flutterLocalNotificationsPlugin.show(
    //    0, 'New Location Received !', "${locations[0].latitude}, ${locations[0].longitude}, ${locations[0].speed}", platformChannelSpecifics);

  }

  static void backgroundCallback1(List<dynamic> sensors) async {
    print('Sample app received data sensor'+ sensors[0]["x"].toString()+":"+sensors[0]["y"].toString()+":"+sensors[0]["z"].toString()
    +":speed "+sensors[0]["speed"].toString());

    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = new FlutterLocalNotificationsPlugin();
    var initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
    var initializationSettingsIOS = IOSInitializationSettings();
    var initializationSettings = InitializationSettings(initializationSettingsAndroid, initializationSettingsIOS);
    flutterLocalNotificationsPlugin.initialize(initializationSettings);

    var androidPlatformChannelSpecifics = new AndroidNotificationDetails(
        'location_update', 'Location Updates', 'You will receive location updates here',
        importance: Importance.Max, priority: Priority.High);
    var iOSPlatformChannelSpecifics = new IOSNotificationDetails();
    var platformChannelSpecifics = new NotificationDetails(
        androidPlatformChannelSpecifics, iOSPlatformChannelSpecifics);
    double x = sensors[0]["x"] as double;
    double y = sensors[0]["y"] as double;
    double z = sensors[0]["z"] as double;
    double s = sensors[0]["speed"] as double;

    if(
    //(x.abs() > 15 || y.abs() > 15 || z.abs() > 15) &&
        s > 25){
      await flutterLocalNotificationsPlugin.show(
          0, 'New Location Received !', x.toStringAsFixed(3)+":"+y.toStringAsFixed(3)+":"
          +z.toStringAsFixed(3)
          +":speed "+s.toString(),
          platformChannelSpecifics);
    }

    if(
    (x.abs() > 25 || y.abs() > 25 || z.abs() > 25) &&
    s > 25){
      await flutterLocalNotificationsPlugin.show(
          0, 'Accident Detected !', x.toStringAsFixed(3)+":"+y.toStringAsFixed(3)+":"
          +z.toStringAsFixed(3)
          +":speed "+s.toString(),
          platformChannelSpecifics);
    }

  }

  void _registerListener() async {
    bool _permission = await _locationService.requestPermission();
    print("Permission: $_permission");
    if (_permission) {
      bool statusBackgroundLocation = await _locationService.registerBackgroundLocation(backgroundCallback);
      bool statusBackgroundLocation1 = await _locationService.registerBackgroundSensor(backgroundCallback1);
      //print("statusBackgroundLocation: $statusBackgroundLocation");
    } else {
      print("Permission denied");
    }
    
  }

  void _removeListener() async {
    await _locationService.removeBackgroundLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: <Widget>[
              RaisedButton(
                onPressed: () {_registerListener();},
                child: const Text('Register background service'),
              ),
              RaisedButton(
                onPressed: () {_removeListener();},
                child: const Text('Remove background service'),
              ),
            ],
          ),
        )
      ),
    );
  }
}
