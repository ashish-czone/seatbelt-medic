import 'package:alert_app/Screens/startpage.dart';
import 'package:alert_app/Screens/termsandconditions.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'package:flutter/material.dart';
import 'importantnotice.dart';
import 'onboarding.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen > {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    startTimer();
  }

  void startTimer() async{

    if(!authBloc.hasSplashRun){
      authBloc.hasSplashRun = true;
      await Future.delayed(Duration(seconds: 2));
      if(authBloc.user.termsAccepted == null){
        Navigator.push(context, MaterialPageRoute(builder: (context) => ImportantNotice()));
      }else if(authBloc.onboarded){
        Navigator.push(context, MaterialPageRoute(builder: (thcontext) => StartPage()));
      }else{
        Navigator.push(context, MaterialPageRoute(builder: (context) => Onboarding()));

      }
      //Navigator.push(context, MaterialPageRoute(builder: (context) => ImportantNotice()));
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomPadding: false,
      body: SafeArea(
          child: Container(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Stack(
                  overflow: Overflow.visible,
                  children: <Widget>[
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border(bottom: BorderSide(color: Colors.black, width:
                            3.0))
                        ),
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Container(
                            padding: EdgeInsets.all(20.0),
                            decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(color: Color(0xffD82B2B), width: 3.0),
                                  left: BorderSide(color: Color(0xffD82B2B), width: 0.5),
                                  right: BorderSide(color: Color(0xffD82B2B), width: 0.5),
                                )
                            ),
                            child: Text("Prevention",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xffd82b2b),
                                fontSize: 30.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        ],

                      ),
                    ),
                  ],
                ),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 10.0),
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: Color(0xff55B2BF), width: 10.0))
                  ),
                  child: Column(
                      children: <Widget>[
                        Text("SEATBELT MEDIC",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 30.0,
                            fontWeight: FontWeight.bold
                        ),),
                        Padding(padding: EdgeInsets.symmetric(vertical: 5.0)),
                        Text("LIFE-SAVING MEDICAL INFO",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Color(0xff231f20),
                              fontSize: 15.0
                          ),
                        )
                      ],
                    ),
                ),
                Stack(
                  overflow: Overflow.visible,
                  children: <Widget>[
                    Container(
                      width: double.infinity,
                      height: MediaQuery.of(context).size.height*0.55,
                      child: Image.asset("assets/splash_image.png",
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: -1*MediaQuery.of(context).size.height*0.12,
                      child: Container(
                        child: Column(
                          children: <Widget>[
                       //     Image.asset("assets/briefcase.png", fit: BoxFit.contain,),
                            Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                            Text("From the Experts in Health and Welllness",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.black54,
                              fontSize: 20.0,
                              fontStyle: FontStyle.italic
                            ),)
                          ],
                        ),
                      )
                    )
                  ],
                ),
              ],
            ),
          )
      ),
    );
  }
}
