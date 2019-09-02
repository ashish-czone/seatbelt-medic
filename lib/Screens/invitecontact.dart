import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/cupertino.dart';

import 'privacypolicy.dart';
import 'termsnconditions.dart';
import 'aboutseatbeltmedic.dart';

class InviteContact extends StatefulWidget {
  @override
  _InviteContactState createState() => _InviteContactState();
}

class _InviteContactState extends State<InviteContact > {
  
  String dropdownValue = 'Select Option';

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
                            child: Text("INVITE CONTACT", style: TextStyle(fontSize: 22.0, color: Colors.white),),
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
                        padding:
                        EdgeInsets.only(top: 30.0, left: 25.0, bottom: 15.0),
                        child: Text(
                          "Invite Emergency Contact",
                          style: TextStyle(
                            fontSize: 20.0,
                            color: Color(0xffD30000),
                          ),
                        ),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                      ),
                      Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              padding: EdgeInsets.all(25.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Container(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                          padding: EdgeInsets.only(bottom: 10.0),
                                          child: Text(
                                            "First Name",
                                            style: TextStyle(
                                                color: Color(0xb3373a3c),
                                                fontSize: 16.0),
                                          ),
                                        ),
                                        Container(
                                          margin: EdgeInsets.only(bottom: 10.0),
                                          padding: EdgeInsets.all(5.0),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(4.0),
                                            color: Color(0xfff6f6f6),
                                          ),
                                          child: TextFormField(
                                            decoration: InputDecoration(
                                              contentPadding:
                                              EdgeInsets.all(10.0),
                                              hintText: 'Enter Firstname',
                                              hintStyle: TextStyle(
                                                color: Color(0xff999999),
                                              ),
                                              border: InputBorder.none,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                          padding: EdgeInsets.only(bottom: 10.0),
                                          child: Text(
                                            "Surname",
                                            style: TextStyle(
                                                color: Color(0xb3373a3c),
                                                fontSize: 16.0),
                                          ),
                                        ),
                                        Container(
                                          margin: EdgeInsets.only(bottom: 10.0),
                                          padding: EdgeInsets.all(5.0),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(4.0),
                                            color: Color(0xfff6f6f6),
                                          ),
                                          child: TextFormField(
                                            decoration: InputDecoration(
                                              contentPadding:
                                              EdgeInsets.all(10.0),
                                              hintText: 'Enter Surname',
                                              hintStyle: TextStyle(
                                                color: Color(0xff999999),
                                              ),
                                              border: InputBorder.none,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                          padding: EdgeInsets.only(bottom: 10.0),
                                          child: Text(
                                            "Email Address",
                                            style: TextStyle(
                                                color: Color(0xb3373a3c),
                                                fontSize: 16.0),
                                          ),
                                        ),
                                        Container(
                                          margin: EdgeInsets.only(bottom: 10.0),
                                          padding: EdgeInsets.all(5.0),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(4.0),
                                            color: Color(0xfff6f6f6),
                                          ),
                                          child: TextFormField(
                                            decoration: InputDecoration(
                                              contentPadding:
                                              EdgeInsets.all(10.0),
                                              hintText: 'Enter Email Address',
                                              hintStyle: TextStyle(
                                                color: Color(0xff999999),
                                              ),
                                              border: InputBorder.none,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                          padding: EdgeInsets.only(bottom: 10.0),
                                          child: Text(
                                            "Mobile Number",
                                            style: TextStyle(
                                                color: Color(0xb3373a3c),
                                                fontSize: 16.0),
                                          ),
                                        ),
                                        Container(
                                          margin: EdgeInsets.only(bottom: 10.0),
                                          padding: EdgeInsets.all(5.0),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(4.0),
                                            color: Color(0xfff6f6f6),
                                          ),
                                          child: TextFormField(
                                            decoration: InputDecoration(
                                              contentPadding:
                                              EdgeInsets.all(10.0),
                                              hintText: 'Enter Mobile Number',
                                              hintStyle: TextStyle(
                                                color: Color(0xff999999),
                                              ),
                                              border: InputBorder.none,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                          padding: EdgeInsets.only(bottom: 10.0),
                                          child: Text(
                                            "Relationship",
                                            style: TextStyle(
                                                color: Color(0xb3373a3c),
                                                fontSize: 16.0),
                                          ),
                                        ),
                                        Container(
                                          width: double.infinity,
                                          margin: EdgeInsets.only(bottom: 10.0),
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
                                                items: <String>['Select Option', 'Female']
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
                                  Container(
                                    padding: EdgeInsets.only(top: 20.0),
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
                                              vertical: 15.0,),
                                          child: Text(
                                            "Send Invite",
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
