import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

import 'enterotp.dart';

class Createprofile extends StatefulWidget {
  @override
  _CreateprofileState createState() => _CreateprofileState();
}

class _CreateprofileState extends State<Createprofile> {

  String dropdownValue = 'Male';


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: SingleChildScrollView(
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.only(top: 50.0, bottom: 10.0, left: 10.0),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        stops: [0.31, 0.67],
                        colors: [
                          Color(0xffdb2d2d),
                          Color(0xfff04444),
                        ],
                      ),
                    ),
                    child: Text("CREATE PROFILE",
                    style: TextStyle(color: Colors.white, fontSize: 22.0),
                    ),
                  ),
                  Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          padding: EdgeInsets.only(top: 30.0, left: 25.0, bottom: 15.0),
                          child: Text("Your Details",
                            style: TextStyle(fontSize: 24.0, color: Color(0xb3373a3c),),),
                        ),
                        Divider(color: Color(0xffdadada),),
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
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                            padding: EdgeInsets.only(bottom: 10.0),
                                            child: Text("First Name * (max 35 chars)",
                                              style: TextStyle(color: Color(0xb3373a3c), fontSize: 16.0),),
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(bottom: 10.0),
                                            padding: EdgeInsets.all(5.0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4.0),
                                              color: Color(0xfff6f6f6),
                                            ),
                                            child: TextFormField(
                                              decoration: InputDecoration(
                                                contentPadding: EdgeInsets.all(10.0),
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
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                            padding: EdgeInsets.only(bottom: 10.0),
                                            child: Text("Surname * (max 35 chars)",
                                              style: TextStyle(color: Color(0xb3373a3c), fontSize: 16.0),),
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(bottom: 10.0),
                                            padding: EdgeInsets.all(5.0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4.0),
                                              color: Color(0xfff6f6f6),
                                            ),
                                            child: TextFormField(
                                              decoration: InputDecoration(
                                                contentPadding: EdgeInsets.all(10.0),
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
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                            padding: EdgeInsets.only(bottom: 10.0),
                                            child: Text("Email Address *",
                                              style: TextStyle(color: Color(0xb3373a3c), fontSize: 16.0),),
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(bottom: 10.0),
                                            padding: EdgeInsets.all(5.0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4.0),
                                              color: Color(0xfff6f6f6),
                                            ),
                                            child: TextFormField(
                                              decoration: InputDecoration(
                                                contentPadding: EdgeInsets.all(10.0),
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
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                            padding: EdgeInsets.only(bottom: 10.0),
                                            child: Text("Mobile Number *",
                                              style: TextStyle(color: Color(0xb3373a3c), fontSize: 16.0),),
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(bottom: 10.0),
                                            padding: EdgeInsets.all(5.0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4.0),
                                              color: Color(0xfff6f6f6),
                                            ),
                                            child: TextFormField(
                                              decoration: InputDecoration(
                                                contentPadding: EdgeInsets.all(10.0),
                                                hintText: 'Mobile Number',
                                                hintStyle: TextStyle(
                                                  color: Color(0xff999999),
                                                ),
                                                border: InputBorder.none,
                                              ),
                                            ),
                                          ),
                                          Container(
                                            padding: EdgeInsets.only(bottom: 10.0),
                                            child: Text("Shared only with your emergency contacts",
                                              style: TextStyle(color: Color(0xff818A91), fontSize: 14.0),),
                                          ),
                                        ],
                                      ),
                                    )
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
                          padding: EdgeInsets.only(top: 30.0, left: 25.0, bottom: 15.0),
                          child: Text("Your Profile Image",
                            style: TextStyle(fontSize: 24.0, color: Color(0xb3373a3c),),),
                        ),
                        Divider(color: Color(0xffdadada),),
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 25.0),
                          child: Row(
                            children: <Widget>[
                              Container(
                                width: MediaQuery.of(context).size.width/2,
                                child: Center(
                                  child: Container(
                                    width: 150.0,
                                    height: 150.0,
                                    decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          stops: [0.41, 0.98],
                                          colors: [
                                            Color(0xffe60000),
                                            Color(0xffae2525),
                                          ],
                                        ),
                                        shape: BoxShape.circle
                                    ),
                                    child: Center(
                                      child: Text("Add Image", style: TextStyle(color: Colors.white, fontSize: 18.0),),
                                    )
                                  ),

                                ),
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width/2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Container(
                                      padding: EdgeInsets.only(bottom: 10.0),
                                      child: RawMaterialButton(
                                        onPressed: () {
                                        },
                                        child: Container(
                                          width: 120.0,
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4.0),
                                              color: Colors.white,
                                              border: Border.all(color: Color(0x70373a3c))
                                          ),
                                          padding: EdgeInsets.symmetric(vertical: 15.0),
                                          child: Text(
                                            "Upload",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(color: Color(0x70373a3c), fontSize: 20.0),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: EdgeInsets.only(bottom: 10.0),
                                      child: RawMaterialButton(
                                        onPressed: () {
                                        },
                                        child: Container(
                                          width: 120.0,
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4.0),
                                              color: Colors.white,
                                              border: Border.all(color: Color(0x70373a3c))
                                          ),
                                          padding: EdgeInsets.symmetric(vertical: 15.0),
                                          child: Text(
                                            "Clear",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(color: Color(0x70373a3c), fontSize: 20.0),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      child: Text("Please note we encourage you to use a real image of yourself",
                                      style: TextStyle(color: Color(0xff818A91), fontSize: 14.0),),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          padding: EdgeInsets.only(top: 30.0, left: 25.0, bottom: 15.0),
                          child: Text("Your Details",
                            style: TextStyle(fontSize: 24.0, color: Color(0xb3373a3c),),),
                        ),
                        Divider(color: Color(0xffdadada),),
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
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                            padding: EdgeInsets.only(bottom: 10.0),
                                            child: Text("Date of Birth *",
                                              style: TextStyle(color: Color(0xb3373a3c), fontSize: 16.0),),
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(bottom: 10.0),
                                            padding: EdgeInsets.all(5.0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4.0),
                                              color: Color(0xfff6f6f6),
                                            ),
                                            child: TextFormField(
                                              decoration: InputDecoration(
                                                contentPadding: EdgeInsets.all(10.0),
                                                hintText: 'Enter Date of Birth',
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
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                            padding: EdgeInsets.only(bottom: 10.0),
                                            child: Text("Social Security/Passport Number *",
                                              style: TextStyle(color: Color(0xb3373a3c), fontSize: 16.0),),
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(bottom: 10.0),
                                            padding: EdgeInsets.all(5.0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4.0),
                                              color: Color(0xfff6f6f6),
                                            ),
                                            child: TextFormField(
                                              decoration: InputDecoration(
                                                contentPadding: EdgeInsets.all(10.0),
                                                hintText: 'Enter Identity Number',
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
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                            padding: EdgeInsets.only(bottom: 10.0),
                                            child: Text("Gender *",
                                              style: TextStyle(color: Color(0xb3373a3c), fontSize: 16.0),),
                                          ),
                                          Container(
                                            width: double.infinity,
                                            margin: EdgeInsets.only(bottom: 10.0),
                                            padding: EdgeInsets.symmetric(horizontal: 15.0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4.0),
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
                                                  items: <String>['Male', 'Female']
                                                      .map<DropdownMenuItem<String>>((String value) {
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
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                            padding: EdgeInsets.only(bottom: 10.0),
                                            child: Text("Height (cm/ft)",
                                              style: TextStyle(color: Color(0xb3373a3c), fontSize: 16.0),),
                                          ),
                                          Container(
                                            width: double.infinity,
                                            margin: EdgeInsets.only(bottom: 10.0),
                                            padding: EdgeInsets.symmetric(horizontal: 15.0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4.0),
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
                                                  items: <String>['Male', 'Female']
                                                      .map<DropdownMenuItem<String>>((String value) {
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
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                            padding: EdgeInsets.only(bottom: 10.0),
                                            child: Text("Weight (kg/lb)",
                                              style: TextStyle(color: Color(0xb3373a3c), fontSize: 16.0),),
                                          ),
                                          Container(
                                            width: double.infinity,
                                            margin: EdgeInsets.only(bottom: 10.0),
                                            padding: EdgeInsets.symmetric(horizontal: 15.0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4.0),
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
                                                  items: <String>['Male', 'Female']
                                                      .map<DropdownMenuItem<String>>((String value) {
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
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                            padding: EdgeInsets.only(bottom: 10.0),
                                            child: Text("Blood Type",
                                              style: TextStyle(color: Color(0xb3373a3c), fontSize: 16.0),),
                                          ),
                                          Container(
                                            width: double.infinity,
                                            margin: EdgeInsets.only(bottom: 10.0),
                                            padding: EdgeInsets.symmetric(horizontal: 15.0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4.0),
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
                                                  items: <String>['Male', 'Female']
                                                      .map<DropdownMenuItem<String>>((String value) {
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
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                            padding: EdgeInsets.only(bottom: 10.0),
                                            child: Row(
                                              children: <Widget>[
                                                Icon(Icons.favorite),
                                                Padding(padding: EdgeInsets.symmetric(horizontal: 5.0)),
                                                Text("Are you an Organ Donor?",
                                                  style: TextStyle(color: Color(0xb3373a3c), fontSize: 16.0),),
                                              ],
                                            )
                                          ),
                                          Container(
                                            width: double.infinity,
                                            margin: EdgeInsets.only(bottom: 10.0),
                                            padding: EdgeInsets.symmetric(horizontal: 15.0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4.0),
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
                                                  items: <String>['Male', 'Female']
                                                      .map<DropdownMenuItem<String>>((String value) {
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
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                            padding: EdgeInsets.only(bottom: 10.0),
                                            child: Text("Religion (Optional)",
                                              style: TextStyle(color: Color(0xb3373a3c), fontSize: 16.0),),
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(bottom: 10.0),
                                            padding: EdgeInsets.all(5.0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4.0),
                                              color: Color(0xfff6f6f6),
                                            ),
                                            child: TextFormField(
                                              decoration: InputDecoration(
                                                contentPadding: EdgeInsets.all(10.0),
                                                hintText: 'Enter Religion',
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
      )),
    );
  }
}
