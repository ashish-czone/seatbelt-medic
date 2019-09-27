import 'package:alert_app/resources/ContactProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'alertcancelled.dart';
import 'startpage.dart';
import 'package:alert_app/resources/UserProvider.dart';
import 'package:alert_app/models/Alert.dart';
import 'package:location/location.dart';
import 'package:alert_app/ui/Avatar.dart';
import 'package:alert_app/Screens/alertsent.dart';

var location = new Location();

enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}

class AlertSending extends StatefulWidget {
  @override
  _AlertSendingState createState() => _AlertSendingState();
}

class _AlertSendingState extends State<AlertSending> {

  Future<Map> future;

  RequestState _requestState = RequestState.WAITING;

  String alertId;



  Future<Map> sendNotification() async {



    var currentLocation = await location.getLocation();
    return UserProvider.sendNotification({
      "latitude": currentLocation.latitude,
      "longitude": currentLocation.longitude
    });
  }

  @override
  void initState() {
    super.initState();

    future = this.sendNotification();
    future.then((value){
      if(value['alert'] != null){
        Alert alert = Alert.fromJson(value["alert"]);

        Navigator.push(context, MaterialPageRoute(builder: (context) => AlertSent(alert: alert,)));
      }
    }, onError: (error){

    });
  }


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
                                "Alert Sending",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 40.0, color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(vertical: 5.0),
                              ),
                              Text(
                                "Your alert is being sent to:",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 16.0, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(bottom: 40.0),
                          child: Column(
                            children: <Widget>[
                              Container(
                                  padding: EdgeInsets.all(25.0),
                                  child:  FutureBuilder<Map>(
                                      future: future,
                                      builder: (BuildContext context,
                                          AsyncSnapshot<Map> snapshot) {
                                        switch (snapshot.connectionState) {
                                          case ConnectionState.none:
                                            return new Text('Input a URL to start');
                                          case ConnectionState.waiting:
                                            return new Center(child: CircularProgressIndicator(
                                              backgroundColor: Colors.white,
                                              valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                                            ));
                                          case ConnectionState.active:
                                            return new Text('');
                                          case ConnectionState.done:
                                            if (snapshot.hasError) {
                                              return new Text(
                                                '${snapshot.error}',
                                                style: TextStyle(color: Colors.red),
                                              );
                                            } else {
                                              if(snapshot.hasData){
                                                if(snapshot.data["error"] != null){
                                                  Fluttertoast.showToast(msg: "Sending failed");
                                                  return Container();
                                                }

//                                                List<Invite> invitesReceived = (snapshot.data["invites"] as List).map((item){
//                                                  return Invite.fromJson(item);
//                                                }).toList();


                                              }
                                            }
                                        }
                                        return Container();
                                      })

                              ),
                            ],
                          ),
                        ),
//                        Container(
//                          child: Column(
//                            children: <Widget>[
//                              Container(
//                                child: RawMaterialButton(
//                                  onPressed: () async{
//
//                                    this.setState((){
//                                      _requestState = RequestState.WAITING;
//                                    });
//                                    var response = await UserProvider.cancelNotification(this.alertId);
//                                    if (response["error"] == null) {
//                                      this.setState(() {
//                                        _requestState = RequestState.SUCCESS;
//                                      });
//                                      Navigator.push(context, MaterialPageRoute(
//                                          builder: (context) => AlertCancelled()));
//                                    } else {
//                                      this.setState(() {
//                                        _requestState = RequestState.ERROR;
//                                      });
//                                      Fluttertoast.showToast(msg: response["error"]);
//                                    }
//
//                                  },
//                                  child: Container(
//                                    width: 140.0,
//                                    decoration: BoxDecoration(
//                                      borderRadius: BorderRadius.circular(4.0),
//                                      color: Colors.white,
//                                    ),
//                                    padding:
//                                    EdgeInsets.symmetric(vertical: 15.0, horizontal: 30.0),
//                                    child: Text(
//                                      "Cancel",
//                                      textAlign: TextAlign.center,
//                                      style:TextStyle(color: Color(0xffD82B2B), fontSize: 20.0),
//                                    ),
//                                  ),
//                                ),
//                              ),
//                              Container(
//                                margin: EdgeInsets.only(top: 20.0),
//                                child: RawMaterialButton(
//                                  onPressed: () {
//                                    Navigator.push(context, MaterialPageRoute(builder: (context) => StartPage()));
//
//                                  },
//                                  child: Container(
//                                    width: 140.0,
//                                    decoration: BoxDecoration(
//                                      borderRadius: BorderRadius.circular(4.0),
//                                      color: Colors.white,
//                                    ),
//                                    padding:
//                                    EdgeInsets.symmetric(vertical: 15.0, horizontal: 30.0),
//                                    child: Text(
//                                      "Back",
//                                      textAlign: TextAlign.center,
//                                      style:TextStyle(color: Color(0xffD82B2B), fontSize: 20.0),
//                                    ),
//                                  ),
//                                ),
//                              ),
//                            ],
//                          ),
//                        ),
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
