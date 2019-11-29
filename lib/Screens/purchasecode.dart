import 'package:alert_app/Screens/settings.dart';
import 'package:alert_app/Screens/startpage.dart';
import 'package:alert_app/resources/UserProvider.dart';
import 'package:alert_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config.dart';
import '../models/User.dart';
import 'alerts.dart';
import 'selectcountry.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'home.dart';

enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}

const int MODE_ACTIVATION = 1;

class PurchaseCode extends StatefulWidget {

  final int mode;

  PurchaseCode({this.mode});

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


  TextEditingController _textEditingController1 = TextEditingController();
  TextEditingController _textEditingController2 = TextEditingController();
  TextEditingController _textEditingController3 = TextEditingController();
  TextEditingController _textEditingController4 = TextEditingController();
  TextEditingController _textEditingController5 = TextEditingController();
  TextEditingController _textEditingController6 = TextEditingController();
  RequestState _requestState;
  RequestState _requestState1;
  GlobalKey<FormState> _formKey = GlobalKey();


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
        resizeToAvoidBottomPadding: false,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            child: Center(
              child: Form(
                key: _formKey,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      (widget.mode != MODE_ACTIVATION)? Container(): Container(
                        height: 100.0,
                        color: Colors.red,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: <Widget>[
                            GestureDetector(
                              onTap: (){
                                //Navigator.push(context, MaterialPageRoute(builder: (context) => Home()));
                                //Utils.gotoHome(context);
                                Config.navigatorKey.currentState.push(MaterialPageRoute(builder: (context) => Settings()));
                              },
                              child: Container(
                                  width: 75.0,
                                  color: Color(0xff55B2BF),
                                  child: Center(
                                    child: SvgPicture.asset("assets/back_icon.svg"),
                                  )
                              ),
                            ),
                            Expanded(
                                child: Container(
                                  padding: EdgeInsets.all(10.0),
                                  child: Text("ACTIVATE",
                                    style: TextStyle(fontSize: 22.0, color: Colors.white, fontWeight: FontWeight.bold),),
                                )
                            ),
                          ],
                        ),
                      ),
                      (widget.mode != MODE_ACTIVATION)? Container(): Padding(
                        padding: EdgeInsets.symmetric(vertical: 15.0),
                      ),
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
                                            autofocus: true,
                                            textInputAction: TextInputAction.next,
                                            controller: _textEditingController1,
                                            textAlign: TextAlign.center,
                                            inputFormatters: [
                                              LengthLimitingTextInputFormatter(1),
                                            ],
                                            focusNode: focusNode1,
                                            keyboardType: TextInputType.numberWithOptions(),
                                            decoration: InputDecoration(
                                              contentPadding: EdgeInsets.all(10.0),
                                              border: InputBorder.none,
                                            ),
                                            onChanged: (String str) {
                                              if(str.isEmpty){
                                                FocusScope.of(context).requestFocus(focusNode1);
                                              }else{
                                                FocusScope.of(context).requestFocus(focusNode2);
                                              }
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
                                            textInputAction: TextInputAction.next,
                                            controller: _textEditingController2,
                                            textAlign: TextAlign.center,
                                            inputFormatters: [
                                              LengthLimitingTextInputFormatter(1)
                                            ],
                                            focusNode: focusNode2,
                                            keyboardType: TextInputType.numberWithOptions(),
                                            decoration: InputDecoration(
                                              contentPadding: EdgeInsets.all(10.0),
                                              border: InputBorder.none,
                                            ),
                                            onChanged: (String str) {
                                              if(str.isEmpty){
                                                FocusScope.of(context).requestFocus(focusNode1);
                                              }else{
                                                FocusScope.of(context).requestFocus(focusNode3);
                                              }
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
                                            textInputAction: TextInputAction.next,
                                            controller: _textEditingController3,
                                            textAlign: TextAlign.center,
                                            inputFormatters: [
                                              LengthLimitingTextInputFormatter(1)
                                            ],
                                            focusNode: focusNode3,
                                            keyboardType: TextInputType.numberWithOptions(),
                                            decoration: InputDecoration(
                                              contentPadding: EdgeInsets.all(10.0),
                                              border: InputBorder.none,
                                            ),
                                            onChanged: (String str) {
                                              if(str.isEmpty){
                                                FocusScope.of(context).requestFocus(focusNode2);
                                              }else{
                                                FocusScope.of(context).requestFocus(focusNode4);
                                              }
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
                                            textInputAction: TextInputAction.next,
                                            controller: _textEditingController4,
                                            textAlign: TextAlign.center,
                                            inputFormatters: [
                                              LengthLimitingTextInputFormatter(1)
                                            ],
                                            focusNode: focusNode4,
                                            keyboardType: TextInputType.numberWithOptions(),
                                            decoration: InputDecoration(
                                              contentPadding: EdgeInsets.all(10.0),
                                              border: InputBorder.none,
                                            ),
                                            onChanged: (String str) {
                                              if(str.isEmpty){
                                                FocusScope.of(context).requestFocus(focusNode3);
                                              }else{
                                                FocusScope.of(context).requestFocus(focusNode5);
                                              }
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
                                            textInputAction: TextInputAction.next,
                                            controller: _textEditingController5,
                                            textAlign: TextAlign.center,
                                            inputFormatters: [
                                              LengthLimitingTextInputFormatter(1)
                                            ],
                                            focusNode: focusNode5,
                                            keyboardType: TextInputType.numberWithOptions(),
                                            decoration: InputDecoration(
                                              contentPadding: EdgeInsets.all(10.0),
                                              border: InputBorder.none,
                                            ),
                                            onChanged: (String str) {
                                              if(str.isEmpty){
                                                FocusScope.of(context).requestFocus(focusNode4);
                                              }else{
                                                FocusScope.of(context).requestFocus(focusNode6);
                                              }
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
                                            textInputAction: TextInputAction.done,
                                            controller: _textEditingController6,
                                            textAlign: TextAlign.center,
                                            inputFormatters: [
                                              LengthLimitingTextInputFormatter(1)
                                            ],
                                            focusNode: focusNode6,
                                            keyboardType: TextInputType.numberWithOptions(),
                                            decoration: InputDecoration(
                                              contentPadding: EdgeInsets.all(10.0),
                                              border: InputBorder.none,
                                            ),
                                            onChanged: (String str) {
                                              if(str.isEmpty){
                                                FocusScope.of(context).requestFocus(focusNode5);
                                              }
                                            },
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
                              onPressed: () async{
                                if(_formKey.currentState.validate()) {
                                  this.setState(() {
                                    _requestState = RequestState.WAITING;
                                  });
                                  var response = await UserProvider.validatePurchaseCode(
                                            _textEditingController1.text
                                          + _textEditingController2.text
                                          + _textEditingController3.text
                                          + _textEditingController4.text
                                          + _textEditingController5.text
                                          + _textEditingController6.text);

                                  if(response != null){
                                    if (response["error"] == null) {
                                      this.setState(() {
                                        _requestState = RequestState.SUCCESS;
                                      });
                                      if(widget.mode == MODE_ACTIVATION){
                                        authBloc.user = User.fromJson(response["user"]);
                                        authBloc.accessStreamController.sink.add(authBloc.user.limitedAccess);
                                        Config.navigatorKey.currentState.push(MaterialPageRoute(builder: (context) => StartPage()));
                                      }else{
                                        Navigator.push(context, MaterialPageRoute(builder: (context) => SelectCountry()));
                                      }


                                    }
                                    else {
                                      this.setState(() {
                                        _requestState = RequestState.ERROR;
                                      });
                                      Fluttertoast.showToast(msg: response["error"]);
                                    }
                                  }else{
                                    Fluttertoast.showToast(msg: "Unknown error occurred");
                                  }

                                }
                              },
                              child: Container(
                                width: 150.0,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4.0),
                                  color: Color(0xffEB3939),
                                ),
                                padding: EdgeInsets.symmetric(vertical: 15.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    Text(
                                      "Submit",
                                      style: TextStyle(color: Colors.white, fontSize: 20.0),
                                    ),
                                    Padding(padding: EdgeInsets.symmetric(horizontal: 5.0),),
                                    _requestState == RequestState.WAITING ?
                                    Container(
                                      width: 15.0,
                                      height: 15.0,
                                      child: CircularProgressIndicator(
                                        backgroundColor: Colors.red,
                                        strokeWidth: 2.0,
                                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                      ),
                                    ) :
                                    Container()
                                  ],
                                ),
                              ),
                            ),

                            (widget.mode == MODE_ACTIVATION)? Container(): Container(
                              padding: EdgeInsets.symmetric(horizontal: 20.0),
                              margin: EdgeInsets.symmetric(vertical: 30.0),
                              child: Text(
                                "-- OR --",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 18.0, color: Color(0x70000000)),
                              ),
                            ),
                            (widget.mode == MODE_ACTIVATION)? Container(): RawMaterialButton(
                              onPressed: () async{
                                this.setState(() {
                                  _requestState1 = RequestState.WAITING;
                                });
                                Map<String, dynamic> formData = {
                                  "limitedAccess": true
                                };
                                var response = await UserProvider.updateProfile(formData);

                                if (response["error"] == null) {
                                  this.setState(() {
                                    _requestState1 = RequestState.SUCCESS;
                                  });
                                  authBloc.user.limitedAccess = true;
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => SelectCountry()));
                                }
                                else {
                                  this.setState(() {
                                    _requestState1 = RequestState.ERROR;
                                  });
                                  Fluttertoast.showToast(msg: response["error"]);
                                }

                              },
                              child: Container(
                                //width: 250.0,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4.0),
                                  color: Color(0xffEB3939),
                                ),
                                padding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 15.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    Text(
                                      "Sign in as Contact Only",
                                      style: TextStyle(color: Colors.white, fontSize: 20.0),
                                    ),
                                    Padding(padding: EdgeInsets.symmetric(horizontal: 5.0),),
                                    _requestState1 == RequestState.WAITING ?
                                    Container(
                                      width: 15.0,
                                      height: 15.0,
                                      child: CircularProgressIndicator(
                                        backgroundColor: Colors.red,
                                        strokeWidth: 2.0,
                                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                      ),
                                    ) :
                                    Container()
                                  ],
                                ),
                              ),
                            ),
                            (widget.mode == MODE_ACTIVATION)? Container(): Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                            (widget.mode == MODE_ACTIVATION)? Container(): RawMaterialButton(
                              onPressed: () => launch('https://seatbeltmedic.com/#wheretobuy'),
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
              ),
            ),
          ),
        )
      )
    );
  }
}
