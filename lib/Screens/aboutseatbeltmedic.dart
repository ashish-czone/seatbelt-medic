import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

import 'enterotp.dart';

class AboutSeatbeltMedic extends StatefulWidget {
  @override
  _AboutSeatbeltMedicState createState() => _AboutSeatbeltMedicState();
}

class _AboutSeatbeltMedicState extends State<AboutSeatbeltMedic > {

  bool _value1 = true;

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
                            child: Text("ABOUT", style: TextStyle(fontSize: 22.0, color: Colors.white),),
                          )
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text("What is Prevention Seatbelt Medic?", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 5.0),),
                      Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt"
                          " ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation"
                          " ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in "
                          "reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. "
                          "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt"
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt"
                          " ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation"
                          " ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in "
                          " ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation"
                          " ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in "
                          "reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. "
                          "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt"
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt"
                          " ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation"
                          " ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in "
                          "reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. "
                          "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt"
                          " mollit anim id est laborum.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 15.0),),
                      Container(
                        child: RawMaterialButton(
                          onPressed: () { },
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
                              "Follow on Facebook",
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

