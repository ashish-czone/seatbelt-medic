import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/cupertino.dart';

import 'privacypolicy.dart';
import 'termsnconditions.dart';
import 'invitecontact.dart';

class EmergencyContact extends StatefulWidget {
  @override
  _EmergencyContactState createState() => _EmergencyContactState();
}

class _EmergencyContactState extends State<EmergencyContact > {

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
                            child: Text("EMERGENCY CONTACTS", style: TextStyle(fontSize: 22.0, color: Colors.white),),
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
                        child: Text("Current", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0),),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      Container(
                        padding: EdgeInsets.all(25.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            Container(
                                width: 80.0,
                                height: 80.0,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: AssetImage("assets/sally.png"),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                child: null
                            ),
                            Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Sally Weirdo",
                                        style: TextStyle(fontSize: 18.0, color: Color(0xb3000000)),),
                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                      Text("083-451-6574",
                                        style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                      Text("heremail@address.com",
                                        style: TextStyle(fontSize: 14.0, color: Color(0xffd80000)),),
                                    ],
                                  ),
                                )
                            ),
                            Container(
                              child: RawMaterialButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => PrivacyPolicy()));
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4.0),
                                      color: Colors.white,
                                      border: Border.all(color: Color(0xb3000000))
                                  ),
                                  padding: EdgeInsets.all(15.0),
                                  child: Text(
                                    "View",
                                    textAlign: TextAlign.center,
                                    style:
                                    TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      Container(
                        padding: EdgeInsets.all(25.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            Container(
                                width: 80.0,
                                height: 80.0,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: AssetImage("assets/mom.png"),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                child: null
                            ),
                            Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Mom",
                                        style: TextStyle(fontSize: 18.0, color: Color(0xb3000000)),),
                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                      Text("083-451-6574",
                                        style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                      Text("heremail@address.com",
                                        style: TextStyle(fontSize: 14.0, color: Color(0xffd80000)),),
                                    ],
                                  ),
                                )
                            ),
                            Container(
                              child: RawMaterialButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => PrivacyPolicy()));
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4.0),
                                      color: Colors.white,
                                      border: Border.all(color: Color(0xb3000000))
                                  ),
                                  padding: EdgeInsets.all(15.0),
                                  child: Text(
                                    "View",
                                    textAlign: TextAlign.center,
                                    style:
                                    TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 25.0, vertical: 20.0),
                        child: RawMaterialButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => InviteContact()));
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
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Icon(Icons.add, color: Colors.black, size: 25.0,),
                                Padding(padding: EdgeInsets.symmetric(horizontal: 10.0),),
                                Text(
                                  "Invite Emergency Contact",
                                  textAlign: TextAlign.center,
                                  style:
                                  TextStyle(color: Colors.black, fontSize: 20.0),
                                ),
                              ],
                            )
                          ),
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
                        child: Text("Pending", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0),),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      Container(
                        padding: EdgeInsets.all(25.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            Container(
                                width: 80.0,
                                height: 80.0,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: AssetImage("assets/sally.png"),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                child: null
                            ),
                            Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Tammy Weiss",
                                        style: TextStyle(fontSize: 18.0, color: Color(0xb3000000)),),
                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                      Text("083-451-6574",
                                        style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                      Text("heremail@address.com",
                                        style: TextStyle(fontSize: 14.0, color: Color(0xffd80000)),),
                                    ],
                                  ),
                                )
                            ),
                            Container(
                              child: RawMaterialButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => PrivacyPolicy()));
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4.0),
                                      color: Colors.white,
                                      border: Border.all(color: Color(0xb3000000))
                                  ),
                                  padding: EdgeInsets.all(15.0),
                                  child: Text(
                                    "Cancel",
                                    textAlign: TextAlign.center,
                                    style:
                                    TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                                  ),
                                ),
                              ),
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
                        child: Text("Invites", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0),),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      Container(
                        padding: EdgeInsets.all(25.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            Container(
                                width: 80.0,
                                height: 80.0,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: AssetImage("assets/sally.png"),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                child: null
                            ),
                            Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Another Person",
                                        style: TextStyle(fontSize: 18.0, color: Color(0xb3000000)),),
                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                      Text("083-451-6574",
                                        style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                      Text("heremail@address.com",
                                        style: TextStyle(fontSize: 14.0, color: Color(0xffd80000)),),
                                    ],
                                  ),
                                )
                            ),
                            Container(
                              child: Row(
                                children: <Widget>[
                                  IconButton(
                                    onPressed: (){},
                                    icon: Icon(Icons.clear),
                                    color: Color(0xffD80303),
                                    iconSize: 40.0,),
                                  IconButton(
                                    onPressed: (){},
                                    icon: Icon(Icons.check),
                                    color: Color(0xff6DD400),
                                    iconSize: 40.0,),
                                ],
                              ),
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
                        child: Text("You have no emergency contacts", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0),),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 20.0),
                        child: Center(
                          child: Image.asset("assets/sad_smiley.png", fit: BoxFit.cover,),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 25.0, vertical: 20.0),
                        child: RawMaterialButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => InviteContact()));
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
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: <Widget>[
                                  Icon(Icons.add, color: Colors.black, size: 25.0,),
                                  Padding(padding: EdgeInsets.symmetric(horizontal: 10.0),),
                                  Text(
                                    "Invite Emergency Contact",
                                    textAlign: TextAlign.center,
                                    style:
                                    TextStyle(color: Colors.black, fontSize: 20.0),
                                  ),
                                ],
                              )
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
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
