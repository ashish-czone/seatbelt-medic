import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../resources/UserProvider.dart';
import 'enterotp.dart';

enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}

class EnterEmail extends StatefulWidget {
  @override
  _EnterEmailState createState() => _EnterEmailState();
}

class _EnterEmailState extends State<EnterEmail> {

  TextEditingController _emailAddressController = TextEditingController();
  RequestState _requestState;
  GlobalKey<FormState> _formKey = GlobalKey();

  String validateEmail(String value) {
    if(value == ""){
      return 'Please enter Email Address';
    }
    Pattern pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    RegExp regex = RegExp(pattern);
    if (!regex.hasMatch(value))
      return 'Enter valid Email Address';
    else
      return null;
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
                        padding: EdgeInsets.symmetric(horizontal: 50.0),
                        child: Column(
                          children: <Widget>[
                            Container(
                              margin: EdgeInsets.only(bottom: 25.0),
                              child: Text(
                                "Enter Email Address",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 40.0, color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(bottom: 80.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                              ),
                              child: TextFormField(
                                validator: validateEmail,
                                controller: _emailAddressController,
                                keyboardType: TextInputType.emailAddress,
                                decoration: InputDecoration(
                                  errorStyle: TextStyle(color: Colors.white),
                                  filled: true,
                                  fillColor: Colors.white,
                                  contentPadding: EdgeInsets.all(15.0),
                                  hintText: 'Email Address',
                                  hintStyle: TextStyle(
                                    color: Color(0xff9d9d9d),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(4.0),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      RawMaterialButton(
                        onPressed: () async{
                          if(_formKey.currentState.validate()){
                            this.setState((){
                              _requestState = RequestState.WAITING;
                            });
                            var response = await UserProvider.sendResetPasswordOTP(_emailAddressController.text);
                            if(response["error"] == null){
                              this.setState((){
                                _requestState = RequestState.SUCCESS;
                              });
                              Navigator.push(context, MaterialPageRoute(builder: (context) => EnterOTP(email: _emailAddressController.text)));
                            }else{
                              this.setState((){
                                _requestState = RequestState.ERROR;
                              });
                              Fluttertoast.showToast(msg: response["error"]);
                            }
                          }
                        },

                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4.0),
                            color: Colors.white,
                          ),
                          padding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 30.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Text(
                                "Send",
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
