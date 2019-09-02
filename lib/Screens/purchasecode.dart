import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

import 'selectcountry.dart';

class PurchaseCode extends StatefulWidget {
  @override
  _PurchaseCodeState createState() => _PurchaseCodeState();
}

class _PurchaseCodeState extends State<PurchaseCode> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              padding: EdgeInsets.symmetric(horizontal: 45.0),
              margin: EdgeInsets.only(bottom: 40.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    margin: EdgeInsets.only(bottom: 25.0),
                    child: Text(
                      "Enter Purchase Code",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 40.0, color: Color(0x70000000)),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(bottom: 45.0),
                    child: Text(
                      "To activate this application enter the code found on the leaflet inside your Seatbelt Medic packaging.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18.0, color: Color(0x70000000)),
                    ),
                  ),
                  Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Container(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                width: 40.0,
                                padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                                margin: EdgeInsets.only(right: 10.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.0),
                                  color: Color(0x10000000),
                                ),
                                child: TextFormField(
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.all(10.0),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                              Container(
                                width: 40.0,
                                padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                                margin: EdgeInsets.only(right: 10.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.0),
                                  color: Color(0x10000000),
                                ),
                                child: TextFormField(
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.all(10.0),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                              Container(
                                width: 40.0,
                                padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                                margin: EdgeInsets.only(right: 10.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.0),
                                  color: Color(0x10000000),
                                ),
                                child: TextFormField(
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.all(10.0),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: <Widget>[
                              Container(
                                width: 40.0,
                                padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                                margin: EdgeInsets.only(left: 10.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.0),
                                  color: Color(0x10000000),
                                ),
                                child: TextFormField(
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.all(10.0),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                              Container(
                                width: 40.0,
                                padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                                margin: EdgeInsets.only(left: 10.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.0),
                                  color: Color(0x10000000),
                                ),
                                child: TextFormField(
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.all(10.0),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                              Container(
                                width: 40.0,
                                padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                                margin: EdgeInsets.only(left: 10.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.0),
                                  color: Color(0x10000000),
                                ),
                                child: TextFormField(
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.all(10.0),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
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
                children: <Widget>[
                  RawMaterialButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => SelectCountry()));
                    },
                    child: Container(
                      width: 150.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.0),
                        color: Color(0xffEB3939),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 15.0,),
                      child: Text(
                        "Submit",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: 20.0),
                      ),
                    ),
                  ),
                  Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                  RawMaterialButton(
                    onPressed: () {

                    },
                    child: Container(
                      width: 150.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.0),
                        color: Color(0xffEB3939),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 15.0,),
                      child: Text(
                        "Where to Buy",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: 20.0),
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
