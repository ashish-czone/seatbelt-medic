import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/cupertino.dart';

import 'privacypolicy.dart';
import 'termsnconditions.dart';
import 'aboutseatbeltmedic.dart';

class Settings extends StatefulWidget {
  @override
  _SettingsState createState() => _SettingsState();
}

class _SettingsState extends State<Settings > {

  bool _lights = true;
  String dropdownValue = '5 Seconds';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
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
                            child: Text("SETTINGS", style: TextStyle(fontSize: 22.0, color: Colors.white),),
                          )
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
                        child: Text("Push Notifications", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0),),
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
                            Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(right: 20.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Recieving Alerts",
                                        style: TextStyle(fontSize: 16.0, color: Color(0xff949494)),),
                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                      Text("Recieve push notifcations when an Alert is sent by an emergency contact.",
                                        style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                                    ],
                                  ),
                                )
                            ),
                            Container(
                              child: CupertinoSwitch(
                                activeColor: Color(0xffD80000),
                                value: _lights,
                                onChanged: (bool value) {
                                  setState(() { _lights = value; });
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(25.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(right: 20.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Sending Alerts",
                                        style: TextStyle(fontSize: 16.0, color: Color(0xff949494)),),
                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                      Text("Enable push notifcations when an Alert has been sent or cancelled.",
                                        style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                                    ],
                                  ),
                                )
                            ),
                            Container(
                              child: CupertinoSwitch(
                                activeColor: Color(0xffD80000),
                                value: _lights,
                                onChanged: (bool value) {
                                  setState(() { _lights = value; });
                                },
                              ),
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
                        child: Text("Alerts", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0),),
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
                            Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(right: 20.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Impact Detection",
                                        style: TextStyle(fontSize: 16.0, color: Color(0xff949494)),),
                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                      Text("Send out an alert automatically to your emergency contacts"
                                          " when the app detects an impact while driving",
                                        style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                                    ],
                                  ),
                                )
                            ),
                            Container(
                              child: CupertinoSwitch(
                                activeColor: Color(0xffD80000),
                                value: _lights,
                                onChanged: (bool value) {
                                  setState(() { _lights = value; });
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(25.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text("Alert Timer",
                              style: TextStyle(fontSize: 16.0, color: Color(0xff949494)),),
                            Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                            Text("How long the timer will be once the Alert has been activated.",
                              style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                            Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                            Container(
                              width: double.infinity,
                              margin: EdgeInsets.only(top: 10.0),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 15.0),
                              decoration: BoxDecoration(
                                borderRadius:
                                BorderRadius.circular(4.0),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  stops: [0.0, 1.0],
                                  colors: [
                                    Color(0xffffffff),
                                    Color(0xffc9c9c9),
                                  ],
                                ),
                              ),
                              child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    hint: Text('DropdownButton Hint'),
                                    isExpanded: false,
                                    value: dropdownValue,
                                    onChanged: (String newValue) {
                                      setState(() {
                                        dropdownValue = newValue;
                                      });
                                    },
                                    items: <String>['5 Seconds', '10 Seconds']
                                        .map<DropdownMenuItem<String>>(
                                            (String value) {
                                          return DropdownMenuItem<String>(
                                            value: value,
                                            child: Text(value),
                                          );
                                        }).toList(),
                                  )),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  child: Column(
                    children: <Widget>[
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      Container(
                        padding: EdgeInsets.all(25.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(right: 20.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Vibration",
                                        style: TextStyle(fontSize: 16.0, color: Color(0xff949494)),),
                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                      Text("Vibrate when an alert has been sent or recieved",
                                        style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                                    ],
                                  ),
                                )
                            ),
                            Container(
                              child: CupertinoSwitch(
                                activeColor: Color(0xffD80000),
                                value: _lights,
                                onChanged: (bool value) {
                                  setState(() { _lights = value; });
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
                  child: Column(
                    children: <Widget>[
                      Container(
                        child: RawMaterialButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => PrivacyPolicy()));
                          },
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                                color: Colors.white,
                                border: Border.all(color: Color(0xb3000000))
                            ),
                            padding: EdgeInsets.symmetric(
                                vertical: 15.0),
                            child: Text(
                              "Privacy Policy",
                              textAlign: TextAlign.center,
                              style:
                              TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 20.0),
                        child: RawMaterialButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => TermsNConditions()));
                          },
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                                color: Colors.white,
                                border: Border.all(color: Color(0xb3000000))
                            ),
                            padding: EdgeInsets.symmetric(
                                vertical: 15.0),
                            child: Text(
                              "Terms & Conditions",
                              textAlign: TextAlign.center,
                              style:
                              TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 20.0),
                        child: RawMaterialButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => AboutSeatbeltMedic()));
                          },
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                                color: Colors.white,
                                border: Border.all(color: Color(0xb3000000))
                            ),
                            padding: EdgeInsets.symmetric(
                                vertical: 15.0),
                            child: Text(
                              "About Prevention Seatbelt Medic",
                              textAlign: TextAlign.center,
                              style:
                              TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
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
