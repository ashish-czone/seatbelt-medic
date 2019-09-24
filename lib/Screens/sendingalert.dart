import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'dart:async';
import 'alertsent.dart';
import 'alertcancelled.dart';
import 'package:alert_app/resources/UserProvider.dart';

enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}

class SendingAlert extends StatefulWidget {
  @override
  _SendingAlertState createState() => _SendingAlertState();
}

class _SendingAlertState extends State<SendingAlert> with TickerProviderStateMixin{

  int counter = 5;

  Timer timer;

  AnimationController _controller;
  RequestState _requestState;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _controller.forward();
    _controller.addStatusListener((status){
      if(status == AnimationStatus.completed){
        _controller.repeat();
      }
    });
    timer = Timer.periodic(Duration(seconds: 1), (timer){
      if(counter <= 1){
        timer.cancel();
        Navigator.push(context, MaterialPageRoute(builder: (context) => AlertSent()));
      }else{
        setState(() {
          counter--;
        });
      }


    });
  }

  @override
  void dispose() {
    // TODO: implement dispose

    _controller.dispose();
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffd82b2b),
      body: SafeArea(
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Stack(
                children: <Widget>[
                   Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      bottom: 50.0,
                      child: RotationTransition(
                        turns: Tween(begin: 0.0, end: 1.0).animate(_controller),
                        child: Container(
                          width: 100.0,
                          height: 100.0,
                          child: Image.asset("assets/new_loader.png", fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  Container(
                    margin: EdgeInsets.only(bottom: 60.0),
                    padding: EdgeInsets.all(40.0),
                    child: Center(
                      child: Text(counter.toString(), style: TextStyle(fontSize: 100.0, color: Colors.white),),
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                margin: EdgeInsets.only(bottom: 40.0),
                child: Column(
                  children: <Widget>[
                    Text(
                      "Are you Safe?",
                      style: TextStyle(fontSize: 40.0, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.0),
                    ),
                    Text(
                      "An alert has been triggered and is about to be sent to 3 contacts.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16.0, color: Colors.white),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.0),
                    ),
                    Text(
                      "If this was done in error you can cancel this by pressing the cancel below.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16.0, color: Colors.white),
                    ),
                  ],
                ),
              ),
              Container(
                child: RawMaterialButton(
//                  onPressed: () {
//                    timer.cancel();
//                    Navigator.push(context, MaterialPageRoute(builder: (context) => AlertCancelled()));
//                  },

                    onPressed: ()async{
                      timer.cancel();
                      this.setState((){
                        _requestState = RequestState.WAITING;
                      });
                      var response = await UserProvider.cancelNotification();
                      if (response["error"] == null) {
                        this.setState(() {
                          _requestState = RequestState.SUCCESS;
                        });
                        Navigator.push(context, MaterialPageRoute(builder: (context) => AlertCancelled()));
                      }
                      else {
                        this.setState(() {
                          _requestState = RequestState.ERROR;
                        });
                        Fluttertoast.showToast(msg: response["error"]);
                      }

                    },

                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.0),
                      color: Colors.white,
                    ),
                    padding:EdgeInsets.symmetric(vertical: 15.0, horizontal: 30.0),
                    child: Text(
                      "Cancel",
                      style:
                      TextStyle(color: Color(0xffD82B2B), fontSize: 20.0),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
