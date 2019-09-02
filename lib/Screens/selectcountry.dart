import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

import 'importantnotice.dart';
import 'enterotp.dart';

class SelectCountry extends StatefulWidget {
  @override
  _SelectCountryState createState() => _SelectCountryState();
}

class _SelectCountryState extends State<SelectCountry > {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffD82B2B),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(bottom: 15.0),
              child: Image.asset("assets/location_icon.png", fit: BoxFit.cover,)
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 50.0),
              margin: EdgeInsets.only(bottom: 25.0),
              child: Text(
                "Select your Country",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 40.0, color: Colors.white),
              ),
            ),
            Container(
              child: Column(
                children: <Widget>[
                  RawMaterialButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ImportantNotice()));
                    },
                    child: Container(
                      width: 150.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.0),
                        color: Colors.white,
                      ),
                      padding: EdgeInsets.symmetric(vertical: 15.0,),
                      child: Text(
                        "North America",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Color(0xffEB3939), fontSize: 20.0),
                      ),
                    ),
                  ),
                  Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                  RawMaterialButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 150.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.0),
                        color: Colors.white,
                      ),
                      padding: EdgeInsets.symmetric(vertical: 15.0,),
                      child: Text(
                        "South Africa",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Color(0xffEB3939), fontSize: 20.0),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
