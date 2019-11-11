import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'signinemail.dart';
import 'package:alert_app/models/User.dart';
import 'package:alert_app/resources/UserProvider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'purchasecode.dart';
import 'package:flutter_facebook_login/flutter_facebook_login.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_twitter/flutter_twitter.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'selectcountry.dart';
import 'splashscreen.dart';

enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}

class SignIn extends StatefulWidget {
  @override
  _SignInState createState() => _SignInState();
}

class _SignInState extends State<SignIn> with TickerProviderStateMixin {

  RequestState _requestState;

  User user = User();
  GlobalKey<FormState> _formKey = GlobalKey();

  TextEditingController _emailAddressController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();

  Widget getNextScreen() {

    if(authBloc.user.purchaseCodeValidated == null){
      return PurchaseCode();
    }else if(authBloc.user.country == null) {
      return SelectCountry();
    }else{
      return SplashScreen();
    }
  }

  void fbLogin() async{
    final facebookLogin = FacebookLogin();
    facebookLogin.loginBehavior = FacebookLoginBehavior.webViewOnly;
    final result = await facebookLogin.logInWithReadPermissions(['email']);

    switch (result.status) {
      case FacebookLoginStatus.loggedIn:
        final token = result.accessToken.token;
        final graphResponse = await http.get(
            'https://graph.facebook.com/v2.12/me?fields=first_name,last_name,email&access_token=$token');
        final profile = jsonDecode(graphResponse.body);

        user.firstName = profile["first_name"];
        user.surName = profile["last_name"];
        user.email = profile["email"];
        user.socialAccount = SocialAccount(accountId: profile["id"], token: token, expiry: result.accessToken.expires, type: 'facebook');
        var response = await UserProvider.socialSignUp(user);
        if(response["error"] == null){
          Fluttertoast.showToast(msg: "You have signed in via Facebook");
          Navigator.push(context, MaterialPageRoute(builder: (context) => getNextScreen()));
        }else{
          Fluttertoast.showToast(msg: response["error"]);
        }

        break;
      case FacebookLoginStatus.cancelledByUser:
        Fluttertoast.showToast(msg: "You have cancelled Facebook signup");
        break;
      case FacebookLoginStatus.error:
        Fluttertoast.showToast(msg: result.errorMessage);
        break;
    }
  }

  void twitterLogin() async{
    var twitterLogin = new TwitterLogin(
      consumerKey: 'voJNb0K87cyzwJ419t8roU8D9',
      consumerSecret: 'JrAgyLOCtnCRgb0z2yrar2mrrciNXhjHWd9cCIvy4PCD9B6TLY',
    );

    final TwitterLoginResult result = await twitterLogin.authorize();

    switch (result.status) {
      case TwitterLoginStatus.loggedIn:
        var session = result.session;
        //_sendTokenAndSecretToServer(session.token, session.secret);

        user.socialAccount = SocialAccount(accountId: session.userId, token: session.token, secret: session.secret, type: 'twitter');
        var response = await UserProvider.socialSignUp(user);
        if(response["error"] == null){
          Fluttertoast.showToast(msg: "You have signed in via Twitter");
          Navigator.push(context, MaterialPageRoute(builder: (context) => getNextScreen()));
        }else{
          Fluttertoast.showToast(msg: response["error"]);
        }
        break;
      case TwitterLoginStatus.cancelledByUser:
        Fluttertoast.showToast(msg: "You have cancelled Twitter signup");
        break;
      case TwitterLoginStatus.error:
        Fluttertoast.showToast(msg: result.errorMessage);
        break;
    }
  }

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
                                "Sign Up",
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
                        child: Text(
                          "OR",
                          style: TextStyle(fontSize: 30.0, color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(bottom: 25.0),
                        child: Column(
                          children: <Widget>[
                            RawMaterialButton(
                              onPressed: (){
                                this.fbLogin();
                              },
                              child: Container(
                                  width: 250.0,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4.0),
                                    color: Color(0xff3b5998),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    vertical: 15.0,),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: <Widget>[
                                      Icon(FontAwesomeIcons.facebookF, color: Colors.white, size: 16.0,),
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 5.0),
                                      ),
                                      Text(
                                        "Sign up with Facebook",
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 13.0),
                                      ),
                                    ],
                                  )),
                            ),
                            Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                            RawMaterialButton(
                              onPressed: (){
                                this.twitterLogin();
                              },
                              child: Container(
                                  width: 250.0,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4.0),
                                    color: Color(0xff1DADEB),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    vertical: 15.0,),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: <Widget>[
                                      Icon(FontAwesomeIcons.twitter, color: Colors.white, size: 16.0,),
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 5.0),
                                      ),
                                      Text(
                                        "Sign up with Twitter",
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 13.0),
                                      ),
                                    ],
                                  )),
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
                                  text: 'Already have an account?',
                                  style: TextStyle(color: Colors.white, fontFamily: "Helvetica")),
                              TextSpan(
                                  text: ' Sign In.',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      fontFamily: "Helvetica"
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () => Navigator.push(context, MaterialPageRoute(builder: (context) => SignInEmail()))
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                          child: RawMaterialButton(
                            onPressed: _requestState == RequestState.WAITING? null : () async {
                              if(_formKey.currentState.validate()){
                                user.email = _emailAddressController.text;
                                user.password = _passwordController.text;
                                this.setState((){
                                  _requestState = RequestState.WAITING;
                                });
                                Map response = await UserProvider.register(user);

                                if(response != null){
                                  if(response["error"] == null){
                                    //success
                                    Fluttertoast.showToast(
                                        msg: "Successfully registered",
                                        toastLength: Toast.LENGTH_SHORT,
                                        gravity: ToastGravity.CENTER,
                                        timeInSecForIos: 1,
                                        backgroundColor: Colors.green,
                                        textColor: Colors.white,
                                        fontSize: 16.0
                                    );
                                    this.setState((){
                                      _requestState  = RequestState.SUCCESS;
                                    });
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => getNextScreen()));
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
                                }else{
                                  this.setState((){
                                    _requestState = RequestState.ERROR;
                                  });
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
                                    "Submit",
                                    style: TextStyle(color: Color(0xffEB3939), fontSize: 20.0),
                                  ),
                                  _requestState == RequestState.WAITING ?
                                  Container(
                                    width: 15.0,
                                    height: 15.0,
                                    margin: EdgeInsets.only(left: 5.0),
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
                          )
                      ),
                    ],
                  ),
                ),
              ),
            ),
            )
      ),
    );
  }
}
