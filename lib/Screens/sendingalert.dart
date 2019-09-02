import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

import 'alertsent.dart';

class SendingAlert extends StatefulWidget {
  @override
  _SendingAlertState createState() => _SendingAlertState();
}

class _SendingAlertState extends State<SendingAlert> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffd82b2b),
      body: SafeArea(
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                margin: EdgeInsets.only(bottom: 80.0),
                padding: EdgeInsets.all(40.0),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: ExactAssetImage('assets/loader.png'),
                    fit: BoxFit.contain,
                  ),
                ),
                child: Center(
                  child: Text("5", style: TextStyle(fontSize: 100.0, color: Colors.white),),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 70.0),
                margin: EdgeInsets.only(bottom: 80.0),
                child: Column(
                  children: <Widget>[
                    Text(
                      "Are you Safe?",
                      style: TextStyle(fontSize: 40.0, color: Colors.white),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.0),
                    ),
                    Text(
                      "An alert has been triggered and is about to be sent to 3 contacts.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16.0, color: Colors.white),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.0),
                    ),
                    Text(
                      "If this was done in error you can cancel this by pressing the cancel below.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16.0, color: Colors.white),
                    ),
                  ],
                ),
              ),
              Container(
                child: RawMaterialButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => AlertSent()));
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.0),
                      color: Colors.white,
                    ),
                    padding:
                    EdgeInsets.symmetric(vertical: 15.0, horizontal: 30.0),
                    child: Text(
                      "Cancel",
                      style:
                      TextStyle(color: Color(0xffD82B2B), fontSize: 20.0),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
