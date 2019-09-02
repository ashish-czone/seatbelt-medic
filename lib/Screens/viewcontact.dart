import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/cupertino.dart';

import 'privacypolicy.dart';
import 'termsnconditions.dart';
import 'aboutseatbeltmedic.dart';

class ViewContact extends StatefulWidget {
  @override
  _ViewContactState createState() => _ViewContactState();
}

class _ViewContactState extends State<ViewContact > {
  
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
                            child: Text("VIEW CONTACT", style: TextStyle(fontSize: 22.0, color: Colors.white),),
                          )
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 30.0),
                  child: Column(
                    children: <Widget>[
                      Container(
                          width: 120.0,
                          height: 120.0,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage("assets/sally.png"),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: null
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                      Text("Sally Wierdo", style: TextStyle(fontSize: 30.0, color: Color(0xb3000000)),)
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 30.0),
                  padding: EdgeInsets.symmetric(horizontal: 35.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text("Vital Medical Information", style: TextStyle(fontSize: 18.0, color: Color(0xffD82B2B)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 5.0),),
                      Container(
                        child: Row(
                          children: <Widget>[
                            Text("Name:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text("Alice", style: TextStyle(fontSize: 16.0, color: Colors.black),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Surname:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text("Johnston", style: TextStyle(fontSize: 16.0, color: Colors.black),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Age:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text("32", style: TextStyle(fontSize: 16.0, color: Colors.black),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Gender:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text("Female", style: TextStyle(fontSize: 16.0, color: Colors.black),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Height:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text("5/10,156cm", style: TextStyle(fontSize: 16.0, color: Colors.black),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Weight:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text("110lbs/65kg", style: TextStyle(fontSize: 16.0, color: Colors.black),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("ID No:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text("76876876876", style: TextStyle(fontSize: 16.0, color: Colors.black),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Medical Aid:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text("Discovery", style: TextStyle(fontSize: 16.0, color: Colors.black),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Med Aid No:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text("65656548568", style: TextStyle(fontSize: 16.0, color: Colors.black),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Allergies:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text("Nuts", style: TextStyle(fontSize: 16.0, color: Colors.black),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Medical Condition:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text("Epilepsy", style: TextStyle(fontSize: 16.0, color: Colors.black),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Medicine:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text("None", style: TextStyle(fontSize: 16.0, color: Colors.black),)
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(top: 20.0),
                        child: RawMaterialButton(
                          onPressed: () { },
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                                color: Colors.white,
                                border: Border.all(color: Color(0xb3000000))
                            ),
                            padding: EdgeInsets.symmetric(
                                vertical: 15.0, horizontal: 15.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Icon(Icons.content_copy),
                                Padding(padding: EdgeInsets.symmetric(horizontal: 4.0),),
                                Text(
                                  "Copy",
                                  textAlign: TextAlign.center,
                                  style:
                                  TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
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
