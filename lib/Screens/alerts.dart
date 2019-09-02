import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

import 'alerts.dart';

class Alerts extends StatefulWidget {
  @override
  _AlertsState createState() => _AlertsState();
}

class _AlertsState extends State<Alerts > {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          child: Column(
            children: <Widget>[
              Container(
                height: 100.0,
                color: Colors.red,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[
                    Container(
                      width: 75.0,
                      color: Color(0xff55B2BF),
                      child: Center(
                        child: Image.asset("assets/back_icon.png"),
                      )
                    ),
                    Expanded(
                        child: Container(
                          padding: EdgeInsets.all(10.0),
                          child: Text("ALERTS", style: TextStyle(fontSize: 22.0, color: Colors.white),),
                        )
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 30.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.fromLTRB(25.0, 25.0, 25.0, 20.0),
                      child: Text("Active Alerts", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0),),
                    ),
                    Divider(
                      color: Color(0xffdadada),
                      height: 1.0,
                    ),
                    Container(
                      padding: EdgeInsets.all(25.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            width: 75.0,
                            height: 75.0,
                            padding: EdgeInsets.all(15.0),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xffF14545)
                            ),
                            child: Image.asset("assets/alert.png", fit: BoxFit.cover,),
                          ),
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.only(left: 20.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text("Activated Friday 20 June 2019 at 20:30",
                                    style: TextStyle(fontSize: 18.0, color: Color(0xffd82b2b)),),
                                  Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                  Text("25 Daisy Avenue, Parktown North, Johannesburg, South Africa",
                                    style: TextStyle(fontSize: 16.0, color: Color(0x99000000)),),
                                  Padding(padding: EdgeInsets.symmetric(vertical: 3.0),),
                                  Text("3 Friends Alerted", style: TextStyle(fontSize: 16.0, color: Color(0xfff14545)),),
                                ],
                              ),
                            )
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 30.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.fromLTRB(25.0, 25.0, 25.0, 20.0),
                      child: Text("Your Alert History", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0),),
                    ),
                    Divider(
                      color: Color(0xffdadada),
                      height: 1.0,
                    ),
                    Container(
                      padding: EdgeInsets.all(25.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            width: 75.0,
                            height: 75.0,
                            padding: EdgeInsets.all(15.0),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black
                            ),
                            child: Image.asset("assets/alert.png", fit: BoxFit.cover,),
                          ),
                          Expanded(
                              child: Container(
                                padding: EdgeInsets.only(left: 20.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text("Activated Wednesday 15 June 2019 at 23:52",
                                      style: TextStyle(fontSize: 18.0, color: Color(0xff848484)),),
                                    Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                    Text("25 Main Road, Pauls Pub, Johannesburg, South Africa",
                                      style: TextStyle(fontSize: 16.0, color: Color(0xff848484)),),
                                    Padding(padding: EdgeInsets.symmetric(vertical: 3.0),),
                                    Text("3 Friends Alerted", style: TextStyle(fontSize: 16.0, color: Color(0xfff14545)),),
                                  ],
                                ),
                              )
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.fromLTRB(25.0, 25.0, 25.0, 20.0),
                      child: Text("Notifications", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0),),
                    ),
                    Divider(
                      color: Color(0xffdadada),
                      height: 1.0,
                    ),
                    Container(
                      padding: EdgeInsets.all(25.0),
                      child: Container(
                        child: Column(
                          children: <Widget>[
                            Container(
                              child: Row(
                                children: <Widget>[
                                  Container(
                                    width: 75.0,
                                    height: 75.0,
                                    padding: EdgeInsets.all(15.0),
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.black
                                    ),
                                    child: Image.asset("assets/exclamation_icon.png", fit: BoxFit.contain,),
                                  ),
                                  Expanded(
                                    child: Container(
                                      padding: EdgeInsets.only(left: 20.0),
                                      child: Text("You have no emergency contacts added",
                                        style: TextStyle(fontSize: 18.0, color: Color(0xff848484),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(top: 20.0),
                              child: Row(
                                children: <Widget>[
                                  Container(
                                    width: 75.0,
                                    height: 75.0,
                                    padding: EdgeInsets.all(15.0),
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.black
                                    ),
                                    child: Image.asset("assets/exclamation_icon.png", fit: BoxFit.contain,),
                                  ),
                                  Expanded(
                                    child: Container(
                                      padding: EdgeInsets.only(left: 20.0),
                                      child: Text("Your impact detection is not enabled",
                                        style: TextStyle(fontSize: 18.0, color: Color(0xff848484),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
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
        selectedItemColor: Colors.black,
      ),
    );
  }
}
