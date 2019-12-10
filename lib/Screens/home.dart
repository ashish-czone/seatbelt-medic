import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'sendingalert.dart';
import 'package:alert_app/config.dart';
import 'package:alert_app/resources/ContactProvider.dart';
import 'package:location/location.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'alerts.dart';
import 'startpage.dart';
import 'package:alert_app/config.dart';

var location = new Location();

enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {

  int selectedIndex = 0;
  RequestState _requestState;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if(!authBloc.user.limitedAccess){
      checkPermission();
    }
    if(authBloc.user.limitedAccess){
      SchedulerBinding.instance.addPostFrameCallback((_) {
        Config.navigatorKey.currentState.push(MaterialPageRoute(builder: (context) => StartPage()));
      });

    }

  }

  void checkPermission() async{
    if(!await location.hasPermission()){
        location.requestPermission();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          child: Column(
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
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      GestureDetector(
                        onLongPress:()async{
                          checkPermission();

                          this.setState((){
                            _requestState = RequestState.WAITING;
                          });
                          var response = await ContactProvider.checkCurrentContact();
                          if (response["contacts"] >= 1) {
                            this.setState(() {
                              _requestState = RequestState.SUCCESS;
                            });
                            Config.navigatorKey.currentState.push(MaterialPageRoute(builder: (context) => SendingAlert()));
                          } else if (response["contacts"] < 1) {
                            Fluttertoast.showToast(msg: 'You have no emergency contacts');
                            this.setState(() {
                              _requestState = RequestState.ERROR;
                            });
                          } else {
                            this.setState(() {
                              _requestState = RequestState.ERROR;
                            });
                            Fluttertoast.showToast(msg: response["error"]);
                          }

                        },
                        child: Center(
                          child: Stack(
                            children: <Widget>[
                              Container(
                                width: 250.0,
                                height: 250.0,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    stops: [0.1, 0.9],
                                    colors: [
                                      Color(0xffeb3939),
                                      Color(0xffab0909)
                                    ],
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: null,
                              ),
                              Positioned(
                                top: 15.0,
                                left: 15.0,
                                child: Container(
                                  width: 220.0,
                                  height: 220.0,
                                  padding: EdgeInsets.all(50.0),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      stops: [0.05,0.21, 0.56],
                                      colors: [
                                        Color(0xffffc1c1),
                                        Color(0xffeb3939),
                                        Color(0xff6d0b0b)
                                      ],
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: SvgPicture.asset("assets/alert.svg", fit: BoxFit.contain,),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.0),
                      ),
                  _requestState == RequestState.WAITING ? Center(child: new CircularProgressIndicator(),) : Container(
                        padding: EdgeInsets.symmetric(horizontal: 20.0),
                        child: Text(
                          "PRESS AND HOLD BUTTON TO ACTIVATE EMERGENCY ALERT",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 20.0, color: Color(0xb3373a3c)),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        )
      ),
    );
  }
}
