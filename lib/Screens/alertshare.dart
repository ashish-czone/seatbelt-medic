import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AlertShare extends StatefulWidget {

  final String alertId;

  AlertShare({this.alertId});

  @override
  _AlertShareState createState() => _AlertShareState();
}

class _AlertShareState extends State<AlertShare> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
                      GestureDetector(
                        onTap: () { },
                        child: Container(
                            width: 75.0,
                            color: Color(0xff55B2BF),
                            child: Center(
                              child: SvgPicture.asset("assets/back_icon.svg"),
                            )),
                      ),
                      Expanded(
                          child: Container(
                        padding: EdgeInsets.all(10.0),
                        child: Text(
                          "CURRENT ALERT",
                          style: TextStyle(fontSize: 22.0, color: Colors.white),
                        ),
                      )),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.all(20.0),
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: <TextSpan>[
                        TextSpan(
                            text: 'Your friend ',
                            style: TextStyle(
                                color: Color(0xffF50E0E),
                                fontFamily: 'Helvetica')),
                        TextSpan(
                          text: 'Alice Johnston',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xffF50E0E),
                              fontFamily: 'Helvetica'),
                        ),
                        TextSpan(
                            text:
                                ' has activated an emergency alert and requires assistance!',
                            style: TextStyle(
                                color: Color(0xffF50E0E),
                                fontFamily: 'Helvetica')),
                      ],
                    ),
                  ),
                ),
                Stack(
                  overflow: Overflow.visible,
                  children: <Widget>[
                    Container(
                      width: double.infinity,
                      height: 200.0,
                      child: Image.asset(
                        'assets/map.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      child: Container(
                        margin: EdgeInsets.only(top: 50.0),
                        child: Center(
                          child: SvgPicture.asset('assets/location_pin.svg'),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 140.0,
                      left: 0.0,
                      right: 0.0,
                      child: Container(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: <Widget>[
                            Container(
                              height: 140.0,
                              width: 140.0,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.white, width: 5.0),
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: ExactAssetImage('assets/share.png'),
                                  fit: BoxFit.contain,
                                ),
                              ),
                              child: null,
                            ),
                            Container(
                              margin: EdgeInsets.only(left: 15.0),
                              child: Column(
                                children: <Widget>[
                                  Container(
                                    child: RawMaterialButton(
                                      onPressed: () {},
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(4.0),
                                          color: Color(0xffD82B2B),
                                          border: Border.all(),
                                        ),
                                        padding: EdgeInsets.symmetric(
                                            vertical: 15.0, horizontal: 30.0),
                                        child: Text(
                                          "Call Now",
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 24.0),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(vertical: 4.0),
                                  ),
                                  Container(
                                    child: Text(
                                      "082-555-5555",
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 18.0),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  margin: EdgeInsets.only(top: 70.0, left: 25.0, right: 25.0),
                  padding: EdgeInsets.symmetric(vertical: 20.0),
                  child: Column(
                    children: <Widget>[
                      Container(
                        margin: EdgeInsets.only(top: 18.0, bottom: 5.0),
                        child: Text(
                          "Alice Johnston",
                          style: TextStyle(fontSize: 29.0, color: Colors.black),
                        ),
                      ),
                      Container(
                        child: Text(
                          "Activated friday 20 June 2019 at 20:30",
                          style: TextStyle(fontSize: 18.0, color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.0),
                  padding:
                      EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
                  decoration: BoxDecoration(
                    color: Color(0xff55b2bf),
                    borderRadius: BorderRadius.all(Radius.circular(4.0)),
                  ),
                  child: Row(
                    children: <Widget>[
                      SvgPicture.asset('assets/location_icon.svg'),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.only(left: 20.0),
                          child: Text(
                            "25 Daisy Avenue, Parktown North Johanneshburg, South Africa",
                            style:
                                TextStyle(fontSize: 16.0, color: Colors.white),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.all(20.0),
                  child: RawMaterialButton(
                    onPressed: () {},
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(4.0)),
                        border: Border.all(color: Color(0xb3000000)),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: 15.0,
                      ),
                      child: Text(
                        "Read More",
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(color: Color(0xff373A3C), fontSize: 24.0),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
