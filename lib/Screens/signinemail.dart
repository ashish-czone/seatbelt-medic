import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

import 'enteremail.dart';
import 'package:alert_app/models/User.dart';
import 'package:alert_app/resources/UserProvider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'purchasecode.dart';
import 'selectcountry.dart';
import 'splashscreen.dart';
import 'package:alert_app/bloc/AuthBloc.dart';

enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}

class SignInEmail extends StatefulWidget {
  @override
  _SignInEmailState createState() => _SignInEmailState();
}

class _SignInEmailState extends State<SignInEmail> {

  RequestState _requestState;

  User user = User();
  GlobalKey<FormState> _formKey = GlobalKey();

  TextEditingController _emailAddressController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();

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

  Widget getNextScreen() {

    if(authBloc.user.purchaseCodeValidated == null && authBloc.user.limitedAccess == false){
      return PurchaseCode();
    }else if(authBloc.user.country == null) {
      return SelectCountry();
    }else{
      return SplashScreen();
    }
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
                              "Sign In",
                              style: TextStyle(fontSize: 40.0, color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(bottom: 20.0),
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
                                hintText: 'Enter Email Address',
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
                          Container(
                            margin: EdgeInsets.only(bottom: 25.0),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                            child: TextFormField(
                              validator: (value){
                                if(value == ""){
                                  return "Please enter Password";
                                }
                                return null;
                              },
                              controller: _passwordController,
                              obscureText: true,
                              decoration: InputDecoration(
                                errorStyle: TextStyle(color: Colors.white),
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: EdgeInsets.all(15.0),
                                hintText: 'Enter Password',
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
                    Container(
                      margin: EdgeInsets.only(bottom: 25.0),
                      child: RichText(
                        text: TextSpan(
                          children: <TextSpan>[
                            TextSpan(
                                text: 'Forgot your password?',
                                style: TextStyle(color: Colors.white, fontFamily: 'Helvetica')),
                            TextSpan(
                                text: ' Reset.',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, color: Colors.white, fontFamily: 'Helvetica'),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => Navigator.push(context, MaterialPageRoute(builder: (context) => EnterEmail()))
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      child: Column(
                        children: <Widget>[
                          RawMaterialButton(
                            onPressed: () async {
                              if(_formKey.currentState.validate()){
                                user.email = _emailAddressController.text;
                                user.password = _passwordController.text;
                                this.setState((){
                                  _requestState = RequestState.WAITING;
                                });
                                Map response = await UserProvider.login(user);

                                if(response["error"] == null){
                                  //success
                                  Fluttertoast.showToast(
                                      msg: 'Successfully logged in',
                                      toastLength: Toast.LENGTH_SHORT,
                                      gravity: ToastGravity.CENTER,
                                      timeInSecForIos: 1,
                                      backgroundColor: Colors.green,
                                      textColor: Colors.white,
                                      fontSize: 16.0
                                  );
                                  this.setState((){
                                    _requestState = RequestState.SUCCESS;
                                  });

                                  Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(builder: (context) => this.getNextScreen()),
                                          (Route route) => false
                                  );

//                                  Navigator.push(context, MaterialPageRoute(builder: (context) => this.getNextScreen()));
                                }else{
                                  Fluttertoast.showToast(
                                      msg: response["error"],
                                      toastLength: Toast.LENGTH_SHORT,
                                      gravity: ToastGravity.CENTER,
                                      timeInSecForIos: 1,
                                      backgroundColor: Colors.red,
                                      textColor: Colors.white,
                                      fontSize: 16.0
                                  );
                                  this.setState((){
                                    _requestState = RequestState.ERROR;
                                  });
                                }
                              }
                            },
                            child: Container(
                              width: 150.0,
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
                                "Back",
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
            ),
          )
        )
      ),
    );
  }
}
