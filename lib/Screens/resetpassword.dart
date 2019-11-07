import 'package:flutter/material.dart';
import 'signinemail.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../resources/UserProvider.dart';

enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}

class ResetPassword extends StatefulWidget {

  String email;
  String otp;

  ResetPassword({this.email, this.otp});

  @override
  _ResetPasswordState createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {


  TextEditingController _passwordController = TextEditingController();
  TextEditingController _confirmPasswordController = TextEditingController();

  RequestState _requestState;
  GlobalKey<FormState> _formKey = GlobalKey();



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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              width:double.infinity,
                              margin: EdgeInsets.only(bottom: 25.0),
                              child: Text(
                                "Reset Password",
                                textAlign: TextAlign.center,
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
                              margin: EdgeInsets.only(bottom: 20.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                              ),
                              child: TextFormField(
                                controller: _passwordController,
                                obscureText: true,
                                decoration: InputDecoration(
                                  errorStyle: TextStyle(color: Colors.white),
                                  filled: true,
                                  fillColor: Colors.white,
                                  contentPadding: EdgeInsets.all(15.0),
                                  hintText: 'Enter New Password',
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
                              margin: EdgeInsets.only(bottom: 40.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                              ),
                              child: TextFormField(
                                validator: (value){
                                  if(value != _passwordController.text){
                                    return "Passwords do not match";
                                  }
                                  return null;
                                },
                                controller: _confirmPasswordController,
                                obscureText: true,
                                decoration: InputDecoration(
                                  errorStyle: TextStyle(color: Colors.white),
                                  filled: true,
                                  fillColor: Colors.white,
                                  contentPadding: EdgeInsets.all(15.0),
                                  hintText: 'Confirm New Password',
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
                              child: RawMaterialButton(
                                onPressed: ()async {
                                  if(_formKey.currentState.validate()) {
                                    this.setState(() {
                                      _requestState = RequestState.WAITING;
                                    });

                                    var response = await UserProvider.postAccountPassword(
                                        _passwordController.text,
                                        widget.email,
                                      widget.otp

                                    );
                                    if (response["error"] == null) {
                                      this.setState(() {
                                        _requestState = RequestState.SUCCESS;
                                      });
                                      Navigator.push(context, MaterialPageRoute(
                                          builder: (context) => SignInEmail()));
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
                                      _requestState == RequestState.WAITING?
                                      Container(
                                        width: 15.0,
                                        height: 15.0,
                                        child: CircularProgressIndicator(
                                          backgroundColor: Colors.red,
                                          strokeWidth: 2.0,
                                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                        ),
                                      ): Container()
                                    ],
                                  ),
                                ),
                              ),
                            )
                          ],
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
