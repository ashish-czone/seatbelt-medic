import 'package:alert_app/resources/ContactProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'alertcancelled.dart';
import 'startpage.dart';
import 'package:alert_app/resources/UserProvider.dart';
import 'package:alert_app/models/Invite.dart';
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

  AlertSent({this.alert, this.alertId });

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
                            "Alert Sent!",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 40.0, color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 5.0),
                          ),
                          Text(
                            "Your alert has been sent to:",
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

//                              child: this.alertId = widget.alertId,
                              child: Column(
                                children: widget.alert.contacts.map((contact){
                                  return Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: <Widget>[
                                      Avatar(url: contact['avatar'],),
                                      Container(
                                        width:MediaQuery.of(context).size.width*0.5 ,
                                        padding: EdgeInsets.only(left: 20.0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Text(contact['firstName']+' '+contact['surName'],
                                              style: TextStyle(fontSize: 17.0, color: Colors.white, fontWeight: FontWeight.bold),),
                                            Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                            Text(contact['mobileNumber'],
                                              style: TextStyle(fontSize: 14.0, color: Colors.white),),
                                            Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                            Text(contact['email'],
                                              style: TextStyle(fontSize: 14.0, color: Colors.white),),
                                          ],
                                        ),
                                      ),
                                    ],
                                  );
                                }).toList(),
                              )

//                              child:  FutureBuilder<Map>(
//                                  future: future,
//                                  builder: (BuildContext context,
//                                      AsyncSnapshot<Map> snapshot) {
//                                    switch (snapshot.connectionState) {
//                                      case ConnectionState.none:
//                                        return new Text('Input a URL to start');
//                                      case ConnectionState.waiting:
//                                        return new Center(child: new CircularProgressIndicator());
//                                      case ConnectionState.active:
//                                        return new Text('');
//                                      case ConnectionState.done:
//                                        if (snapshot.hasError) {
//                                          return new Text(
//                                            '${snapshot.error}',
//                                            style: TextStyle(color: Colors.red),
//                                          );
//                                        } else {
//                                          if(snapshot.hasData){
//                                            if(snapshot.data["error"] != null){
//                                              Fluttertoast.showToast(msg: "Sending failed");
//                                              return Container();
//                                            }
//                                            this.alertId = snapshot.data["alert"]["_id"];
//                                            List<Invite> invitesReceived = (snapshot.data["invites"] as List).map((item){
//                                              return Invite.fromJson(item);
//                                            }).toList();
//                                            return Column(
//                                              children: invitesReceived.map((Invite invite) {
//                                                return Row(
//                                                  mainAxisAlignment: MainAxisAlignment.center,
//                                                  children: <Widget>[
//                                                    Avatar(url: invite.contact?.avatar,),
//                                                    Container(
//                                                      width:MediaQuery.of(context).size.width*0.5 ,
//                                                      padding: EdgeInsets.only(left: 20.0),
//                                                      child: Column(
//                                                        crossAxisAlignment: CrossAxisAlignment.start,
//                                                        children: <Widget>[
//                                                          Text(invite.firstName+' '+invite.surName,
//                                                            style: TextStyle(fontSize: 17.0, color: Colors.white, fontWeight: FontWeight.bold),),
//                                                          Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
//                                                          Text(invite.mobileNumber,
//                                                            style: TextStyle(fontSize: 14.0, color: Colors.white),),
//                                                          Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
//                                                          Text(invite.email,
//                                                            style: TextStyle(fontSize: 14.0, color: Colors.white),),
//                                                        ],
//                                                      ),
//                                                    ),
//                                                  ],
//                                                );
//                                              }).toList(),);
//                                          }
//                                        }
//                                    }
//                                    return Container();
//                                  })


                          ),
                        ],
                      ),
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
                                Navigator.push(context, MaterialPageRoute(builder: (context) => StartPage()));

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
