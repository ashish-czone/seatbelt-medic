import 'package:flutter/material.dart';

import 'alerts.dart';
import 'editprofile.dart';
import 'settings.dart';
import 'emergencycontact.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {


  int selectedIndex = 0;

  final screens =[Alerts(), Editprofile(), Settings(), EmergencyContact()];

  final _navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Center(
                  child: Container(
                    width: 200.0,
                    height: 200.0,
                    padding: EdgeInsets.all(40.0),
                    decoration: BoxDecoration(
                      color: Color(0xffd80000),
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset("assets/alert.png", fit: BoxFit.contain,),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 5.0),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    "PRESS AND HOLD BUTTON TO ACTIVATE EMERGENCY ALERT",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20.0, color: Color(0xb3373a3c)),
                  ),
                )
              ],
            ),
          ),
        )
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
            this.selectedIndex = index;
          });
          _navigatorKey.currentState.maybePop();
        },
      ),
    );
  }
}
