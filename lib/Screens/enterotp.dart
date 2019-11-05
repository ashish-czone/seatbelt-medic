import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../resources/UserProvider.dart';
import 'resetpassword.dart';

enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}


class EnterOTP extends StatefulWidget {

  String email;

  EnterOTP({this.email});

  @override
  _EnterOTPState createState() => _EnterOTPState();
}

class _EnterOTPState extends State<EnterOTP> {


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
      backgroundColor: Color(0xffD82B2B),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            child: Center(
              child: Form(
                key: _formKey,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 20.0),
                        margin: EdgeInsets.only(bottom: 40.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Container(
                              margin: EdgeInsets.only(bottom: 25.0),
                              child: Text(
                                "Enter OTP",
                                style: TextStyle(fontSize: 40.0, color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                            ),
                            Container(
                                padding: EdgeInsets.symmetric(horizontal: 20.0),
                                margin: EdgeInsets.only(bottom: 45.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    Text(
                                      "Check your email!",
                                      style: TextStyle(fontSize: 18.0, color: Colors.white),
                                    ),
                                    Text(
                                      "We have sent you a one time pin to reset your password.",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(fontSize: 18.0, color: Colors.white,),
                                    ),
                                  ],
                                )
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
                                              color: Colors.white
                                          ),
                                          child: TextField(
                                            controller: _textEditingController1,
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
                                              color: Colors.white
                                          ),
                                          child: TextField(
                                            controller: _textEditingController2,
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
                                              color: Colors.white
                                          ),
                                          child: TextField(
                                            controller: _textEditingController3,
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
                                              color: Colors.white
                                          ),
                                          child: TextField(
                                            controller: _textEditingController4,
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
                                              color: Colors.white
                                          ),
                                          child: TextField(
                                            controller: _textEditingController5,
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
                                              color: Colors.white
                                          ),
                                          child: TextField(
                                            controller: _textEditingController6,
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
                        padding: EdgeInsets.symmetric(horizontal: 30.0),
                        child: RawMaterialButton(
                          onPressed: ()async {
                            // ignore: missing_identifier

                            if(_formKey.currentState.validate())
                            {
                              this.setState(() {
                                _requestState = RequestState.WAITING;
                              });

                              var response = await UserProvider.validatePasswordOTP(
                                  _textEditingController1.text
                                      + _textEditingController2.text
                                      + _textEditingController3.text
                                      + _textEditingController4.text
                                      + _textEditingController5.text
                                      + _textEditingController6.text);
                              if (response["error"] == null) {
                                this.setState(() {
                                  _requestState = RequestState.SUCCESS;
                                });
                                Navigator.push(context, MaterialPageRoute(
                                    builder: (context) => ResetPassword(
                                      email: widget.email,
                                      otp: _textEditingController1.text
                                          + _textEditingController2.text
                                          + _textEditingController3.text
                                          + _textEditingController4.text
                                          + _textEditingController5.text
                                          + _textEditingController6.text
                                    )));
                              }
                              else {
                                this.setState(() {
                                  _requestState = RequestState.ERROR;
                                });

                                Fluttertoast.showToast(msg: response["error"]);

                              }

                            }
                          },

                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4.0),
                              color: Colors.white,
                            ),
                            padding: EdgeInsets.symmetric(vertical: 15.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Text(
                                  "Submit",
                                  style: TextStyle(color: Color(0xffEB3939), fontSize: 20.0),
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
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      )
    );
  }
}
