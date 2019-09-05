import 'package:flutter/material.dart';

import 'alerts.dart';
import 'editprofile.dart';
import 'settings.dart';
import 'emergencycontact.dart';
import 'home.dart';

class StartPage extends StatefulWidget {
  @override
  _StartPageState createState() => _StartPageState();
}

class _StartPageState extends State<StartPage > {

  int selectedIndex = 0;

  final screens =[Home(), Alerts(), Editprofile(), Settings(), EmergencyContact()];

  final _navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: MaterialApp(
        debugShowCheckedModeBanner: false,
        navigatorKey: _navigatorKey,
        home: screens[selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(

        type: BottomNavigationBarType.fixed,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.add_alert, color: Colors.black,),
            title: Text('ALERTS', style: TextStyle(color: Colors.black),),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: Colors.black,),
            title: Text('PROFILE', style: TextStyle(color: Colors.black),),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings, color: Colors.black,),
            title: Text('SETTINGS', style: TextStyle(color: Colors.black),),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group, color: Colors.black,),
            title: Text('CONTACTS', style: TextStyle(color: Colors.black),),
          ),
        ],
        selectedItemColor: Colors.red,

        onTap: (int index){
          this.setState((){
            this.selectedIndex = index + 1;
          });
          _navigatorKey.currentState.maybePop();
        },
      ),
    );
  }
}
