import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'selectcountry.dart';

class PurchaseCode extends StatefulWidget {
  @override
  _PurchaseCodeState createState() => _PurchaseCodeState();
}

class _PurchaseCodeState extends State<PurchaseCode> {

  FocusNode focusNode1;
  FocusNode focusNode2;
  FocusNode focusNode3;
  FocusNode focusNode4;
  FocusNode focusNode5;
  FocusNode focusNode6;

  @override
  void initState() {
    super.initState();

    focusNode1 = FocusNode();
    focusNode2 = FocusNode();
    focusNode3 = FocusNode();
    focusNode4 = FocusNode();
    focusNode5 = FocusNode();
    focusNode6 = FocusNode();

  }

  @override
  void dispose() {
    // Clean up the focus node when the Form is disposed.
    focusNode1.dispose();
    focusNode2.dispose();
    focusNode3.dispose();
    focusNode4.dispose();
    focusNode5.dispose();
    focusNode6.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(bottom: 40.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    margin: EdgeInsets.only(bottom: 25.0),
                    child: Text(
                      "Enter Purchase Code",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 40.0, color: Color(0x70000000), fontWeight: FontWeight.bold),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    margin: EdgeInsets.only(bottom: 45.0),
                    child: Text(
                      "To activate this application enter the code found on the leaflet inside your Seatbelt Medic packaging.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18.0, color: Color(0x70000000)),
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width-50.0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: <Widget>[
                        Container(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                width: MediaQuery.of(context).size.width*0.11,
                                padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                                margin: EdgeInsets.only(right: 10.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.0),
                                  color: Color(0x10000000),
                                ),
                                child: TextField(
                                  textAlign: TextAlign.center,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(1)
                                  ],
                                  focusNode: focusNode1,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.all(10.0),
                                    border: InputBorder.none,
                                  ),
                                  onChanged: (String str) {
                                    FocusScope.of(context).requestFocus(focusNode2);
                                  },
                                ),
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width*0.11,
                                padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                                margin: EdgeInsets.only(right: 10.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.0),
                                  color: Color(0x10000000),
                                ),
                                child: TextField(
                                  textAlign: TextAlign.center,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(1)
                                  ],
                                  focusNode: focusNode2,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.all(10.0),
                                    border: InputBorder.none,
                                  ),
                                  onChanged: (String str) {
                                    FocusScope.of(context).requestFocus(focusNode3);
                                  },
                                ),
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width*0.11,
                                padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.0),
                                  color: Color(0x10000000),
                                ),
                                child: TextField(
                                  textAlign: TextAlign.center,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(1)
                                  ],
                                  focusNode: focusNode3,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.all(10.0),
                                    border: InputBorder.none,
                                  ),
                                  onChanged: (String str) {
                                    FocusScope.of(context).requestFocus(focusNode4);
                                  },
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
                                width: MediaQuery.of(context).size.width*0.11,
                                padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.0),
                                  color: Color(0x10000000),
                                ),
                                child: TextField(
                                  textAlign: TextAlign.center,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(1)
                                  ],
                                  focusNode: focusNode4,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.all(10.0),
                                    border: InputBorder.none,
                                  ),
                                  onChanged: (String str) {
                                    FocusScope.of(context).requestFocus(focusNode5);
                                  },
                                ),
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width*0.11,
                                padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                                margin: EdgeInsets.only(left: 10.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.0),
                                  color: Color(0x10000000),
                                ),
                                child: TextField(
                                  textAlign: TextAlign.center,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(1)
                                  ],
                                  focusNode: focusNode5,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.all(10.0),
                                    border: InputBorder.none,
                                  ),
                                  onChanged: (String str) {
                                    FocusScope.of(context).requestFocus(focusNode6);
                                  },
                                ),
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width*0.11,
                                padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                                margin: EdgeInsets.only(left: 10.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.0),
                                  color: Color(0x10000000),
                                ),
                                child: TextField(
                                  textAlign: TextAlign.center,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(1)
                                  ],
                                  focusNode: focusNode6,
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
