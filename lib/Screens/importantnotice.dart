import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

import 'splashscreen.dart';
import 'enterotp.dart';
import 'termsandconditions.dart';

class ImportantNotice extends StatefulWidget {
  @override
  _ImportantNoticeState createState() => _ImportantNoticeState();
}

class _ImportantNoticeState extends State<ImportantNotice > {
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
              child: Image.asset("assets/badge_icon.png", fit: BoxFit.cover,)
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 50.0),
              margin: EdgeInsets.only(bottom: 25.0),
              child: Text(
                "IMPORTANT NOTICE",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 40.0, color: Colors.white),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 30.0),
              margin: EdgeInsets.only(bottom: 25.0),
              child: Column(
                children: <Widget>[
                  Text(
                    "Prevention Seatbelt Medic is a emergency alert system designed to help alert important contacts in the "
                        "case of a emergency. We can not be held laible for any deaths to occur.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18.0, color: Colors.white),
                  ),
                  Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                  Text(
                    "Please read our Terms and Conditions before use.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18.0, color: Colors.white),
                  ),
                ],
              ),
            ),
            RawMaterialButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => TermsAndConditions()));
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.0),
                  color: Colors.white,
                ),
                padding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 30.0),
                child: Text(
                  "I Understand",
                  style: TextStyle(color: Color(0xffEB3939), fontSize: 20.0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
