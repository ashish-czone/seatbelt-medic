import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'startpage.dart';

class AlertCancelled extends StatefulWidget {
  @override
  _AlertCancelledState createState() => _AlertCancelledState();
}

class _AlertCancelledState extends State<AlertCancelled > {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffd82b2b),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                width: 150.0,
                height: 150.0,
                margin: EdgeInsets.only(bottom: 20.0),
                padding: EdgeInsets.all(25.0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 5.0)
                ),
                child: SvgPicture.asset("assets/alert.svg", fit: BoxFit.cover,)
              ),
              Container(
                margin: EdgeInsets.only(bottom: 60.0),
                child: Column(
                  children: <Widget>[
                    Text(
                      "Alert Cancelled!",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 40.0, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 5.0),
                    ),
                    Text(
                      "Your alert has been cancelled",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16.0, color: Colors.white),
                    ),
                  ],
                ),
              ),
              Container(
                child: RawMaterialButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => StartPage()));
                  },
                  child: Container(
                    width: 120.0,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.0),
                      color: Colors.white,
                    ),
                    padding:
                    EdgeInsets.symmetric(vertical: 15.0, horizontal: 30.0),
                    child: Text(
                      "Back",
                      textAlign: TextAlign.center,
                      style:TextStyle(color: Color(0xffD82B2B), fontSize: 20.0),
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
