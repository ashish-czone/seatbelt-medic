import 'package:alert_app/bloc/AuthBloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'alertcancelled.dart';
import 'home.dart';
import 'startpage.dart';
import 'package:alert_app/resources/UserProvider.dart';
import 'package:location/location.dart';
import 'package:alert_app/ui/Avatar.dart';
import 'package:alert_app/models/Alert.dart';


var location = new Location();

enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}

class AlertSent extends StatefulWidget {

  final Alert alert;
  final alertId;
  final viaScreen;

  AlertSent({this.alert, this.alertId, this.viaScreen });

  @override
  _AlertSentState createState() => _AlertSentState();
}

class _AlertSentState extends State<AlertSent > {

  Future<Map> future;

  RequestState _requestState;

  String alertId;



//  Future<Map> sendNotification() async {
//
//    this.setState((){
//      _requestState = RequestState.WAITING;
//    });
//
//    var currentLocation = await location.getLocation();
//    return UserProvider.sendNotification({
//      "latitude": currentLocation.latitude,
//      "longitude": currentLocation.longitude
//    });
//  }
//
//  @override
//  void initState() {
//    super.initState();
//    future = this.sendNotification();
//  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffd82b2b),
      body: SafeArea(
          child: Center(
        child: SingleChildScrollView(
          child: Container(
            child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                        width: 150.0,
                        height: 150.0,
                        margin: EdgeInsets.only(bottom: 20.0),
                        padding: EdgeInsets.all(25.0),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 5.0)
                        ),
                        child: SvgPicture.asset("assets/alert.svg", fit: BoxFit.cover,)
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom: 40.0),
                      child: Column(
                        children: <Widget>[
                          Text(
                            widget.viaScreen == "alerts"? "Alert Received": "Alert Sent!",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 40.0, color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 5.0),
                          ),
                          Text(
                            widget.viaScreen == "alerts"? "Alert has been received from:": "Your alert has been sent to:",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 16.0, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 30.0, right: 30.0, bottom: 40.0),
                      child: Column(
                        children: widget.alert.contacts.map((contact){
                          return Container(
                            margin: EdgeInsets.only(top: 20.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Avatar(url:contact['avatar'],),
                                ConstrainedBox(
                                    constraints: BoxConstraints(
                                        maxWidth: 200
                                    ),
                                    child:  Container(
                                      padding: EdgeInsets.only(left: 20.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Text(contact['firstName']+' '+(contact['surName']??""),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(fontSize: 17.0, color: Colors.white, fontWeight: FontWeight.bold),),
                                          contact['mobileNumber'] != null
                                              ? Container(
                                            padding: EdgeInsets.only(top: 4.0),
                                            child: Text(contact['mobileNumber'],
                                              style: TextStyle(fontSize: 14.0, color: Colors.white),),
                                          )
                                              : Container(),
                                          Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                          Text(contact['email'],
                                            style: TextStyle(fontSize: 14.0, color: Colors.white),),
                                        ],
                                      ),

                                    ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      )
                    ),
                    Container(
                      child: Column(
                        children: <Widget>[
                          Container(
                            child: RawMaterialButton(
                              onPressed: () async{

                                this.setState((){
                                  _requestState = RequestState.WAITING;
                                });
                                var response = await UserProvider.cancelNotification(widget.alert.id);
                                if (response["error"] == null) {
                                  this.setState(() {
                                    _requestState = RequestState.SUCCESS;
                                  });
                                  Navigator.push(context, MaterialPageRoute(
                                      builder: (context) => AlertCancelled()));
                                } else {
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
                                padding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 30.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    Text(
                                      "Cancel",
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
                          Container(
                            margin: EdgeInsets.only(top: 20.0),
                            child: RawMaterialButton(
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => (widget.viaScreen == "alerts" && authBloc.user.limitedAccess == false)? Home(): StartPage()));

                              },
                              child: Container(
                                width: 140.0,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4.0),
                                  color: Colors.white,
                                ),
                                padding:
                                EdgeInsets.symmetric(vertical: 15.0, horizontal: 30.0),
                                child: Text(
                                  "Back",
                                  textAlign: TextAlign.center,
                                  style:TextStyle(color: Color(0xffD82B2B), fontSize: 20.0),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
            ),
          ),
        ),
      )
      ),
    );
  }
}
