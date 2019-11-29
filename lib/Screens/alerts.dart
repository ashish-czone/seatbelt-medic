import 'package:alert_app/resources/ContactProvider.dart';
import 'package:flutter/material.dart';
import '../config.dart';
import 'home.dart';
import 'package:alert_app/models/Alert.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:alert_app/resources/AlertProvider.dart';
import 'package:intl/intl.dart';
import 'package:alert_app/Screens/alertsent.dart';
import 'alertshare.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'package:alert_app/utils/utils.dart';


class Alerts extends StatefulWidget {
  @override
  _AlertsState createState() => _AlertsState();
}

class _AlertsState extends State<Alerts > {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            child: Column(
              children: <Widget>[
                Container(
                  height: 100.0,
                  color: Colors.red,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      authBloc.user.limitedAccess? Container(): GestureDetector(
                        onTap: (){
                          //Navigator.push(context, MaterialPageRoute(builder: (context) => Home()));
                          Utils.gotoHome(context);
                        },
                        child: Container(
                            width: 75.0,
                            color: Color(0xff55B2BF),
                            child: Center(
                              child: SvgPicture.asset("assets/back_icon.svg"),
                            )
                        ),
                      ),
                      Expanded(
                          child: Container(
                            padding: EdgeInsets.all(10.0),
                            child: Text("ALERTS", style: TextStyle(fontSize: 22.0, color: Colors.white, fontWeight: FontWeight.bold),),
                          )
                      ),
                    ],
                  ),
                ),
                authBloc.user.limitedAccess? Container(): Container(
                  margin: EdgeInsets.only(bottom: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.fromLTRB(25.0, 25.0, 25.0, 20.0),
                        child: Text("Active Alerts", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0, fontWeight: FontWeight.bold),),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      Container(
                          padding: EdgeInsets.only(left: 25.0, right: 25.0, top: 25.0),
                          child:  FutureBuilder<Map<String, dynamic>>(
                              future: AlertProvider.getAlerts(),
                              builder: (BuildContext context,
                                  AsyncSnapshot<Map<String, dynamic>> snapshot) {
                                switch (snapshot.connectionState) {
                                  case ConnectionState.none:
                                    return new Text('Input a URL to start');
                                  case ConnectionState.waiting:
                                    return new Center(child: new CircularProgressIndicator());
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
                                        if(snapshot.data["data"] == null){
                                          return Container();
                                        }
                                        List<Alert> alertsReceived = (snapshot.data["data"] as List).map((item){
                                          return Alert.fromJson(item);
                                        }).toList();
                                        return Column(
                                          children: alertsReceived.map((Alert alert) {
                                            return GestureDetector(
                                              onTap: (){
                                                Config.navigatorKey.currentState.push(MaterialPageRoute(builder: (context) => AlertSent(alert: alert)));
                                                //Navigator.push(context, MaterialPageRoute(builder: (context) => AlertSent(alert: alert, viaScreen: "alerts")));
                                              },
                                              child: Container(
                                                margin: EdgeInsets.only(bottom: 20.0),
                                                child: Row(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      width: 75.0,
                                                      height: 75.0,
                                                      padding: EdgeInsets.all(15.0),
                                                      decoration: BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          color: Color(0xffF14545)
                                                      ),
                                                      child: SvgPicture.asset("assets/alert.svg", fit: BoxFit.cover,),
                                                    ),
                                                    Expanded(
                                                        child: Container(
                                                          padding: EdgeInsets.only(left: 20.0),
                                                          child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: <Widget>[
                                                              Text("Activated "+DateFormat.yMEd().add_jms().format(alert.createdAt.toLocal()),
                                                                style: TextStyle(fontSize: 18.0, color: Color(0xffd82b2b), fontWeight: FontWeight.bold),),
                                                              Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),

//                                                      25 Daisy Avenue, Parktown North, Johannesburg, South Africa

                                                              Text("location lat: "+alert.location['lat']+" and long: "+alert.location["long"],
                                                                style: TextStyle(fontSize: 16.0, color: Color(0x99000000)),),
                                                              Padding(padding: EdgeInsets.symmetric(vertical: 3.0),),
                                                              Text(alert.contacts.length.toString()+" Friends Alerted", style: TextStyle(fontSize: 16.0, color: Color(0xfff14545)),),
                                                            ],
                                                          ),
                                                        )
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          }).toList(),);
                                      }

                                    }
                                }
                                return Container();
                              })

                      ),
                    ],
                  ),
                ),
                authBloc.user.limitedAccess? Container(): Container(
                  margin: EdgeInsets.only(bottom: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.only(left: 25.0, right: 25.0, bottom: 20.0),
                        child: Text("Your Alert History",
                          style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0, fontWeight: FontWeight.bold),),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      Container(
                          padding: EdgeInsets.only(left: 25.0, right: 25.0, top: 25.0),
                          child:  FutureBuilder<Map<String, dynamic>>(
                              future: AlertProvider.getAlertsHistory(),
                              builder: (BuildContext context,
                                  AsyncSnapshot<Map<String, dynamic>> snapshot) {
                                switch (snapshot.connectionState) {
                                  case ConnectionState.none:
                                    return new Text('Input a URL to start');
                                  case ConnectionState.waiting:
                                    return new Center(child: new CircularProgressIndicator());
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
                                        if(snapshot.data["data"] == null){
                                          return Container();
                                        }
                                        List<Alert> alertsReceived = (snapshot.data["data"] as List).map((item){
                                          return Alert.fromJson(item);
                                        }).toList();
                                        return Column(
                                          children: alertsReceived.map((Alert alert) {
                                            return GestureDetector(
                                              onTap: (){
//                                                Navigator.push(context, MaterialPageRoute(builder: (context) => AlertSent(alert: alert,)));
                                              },
                                              child: Container(
                                                margin: EdgeInsets.only(bottom: 20.0),
                                                child: Row(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      width: 75.0,
                                                      height: 75.0,
                                                      padding: EdgeInsets.all(15.0),
                                                      decoration: BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          color: Colors.black
                                                      ),
                                                      child: SvgPicture.asset("assets/alert.svg", fit: BoxFit.cover,),
                                                    ),
                                                    Expanded(
                                                        child: Container(
                                                          padding: EdgeInsets.only(left: 20.0),
                                                          child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: <Widget>[
                                                          Text("Activated "+DateFormat.yMEd().add_jms().format(alert.createdAt.toLocal()),
                                                                style: TextStyle(fontSize: 18.0, color: Color(0xff848484), fontWeight: FontWeight.bold),),
                                                              Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                                              Text("Latitude: "+alert.location['lat']+" and Longitude: "+alert.location["long"],
                                                                style: TextStyle(fontSize: 16.0, color: Color(0xff848484)),),
                                                              Padding(padding: EdgeInsets.symmetric(vertical: 3.0),),
                                                              Text(alert.contacts.length.toString()+" Friends Alerted", style: TextStyle(fontSize: 16.0, color: Color(0xfff14545)),),
                                                            ],
                                                          ),
                                                        )
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          }).toList(),);
                                      }

                                    }
                                }
                                return Container();
                              })

                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(bottom: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      authBloc.user.limitedAccess? Container(): Container(
                        padding: EdgeInsets.only(left: 25.0, right: 25.0, bottom: 20.0),
                        child: Text("Notifications",
                          style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0, fontWeight: FontWeight.bold),),
                      ),
                      authBloc.user.limitedAccess? Container(): Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      Container(
                          padding: EdgeInsets.all(25.0),
                          child: Container(
                            child: Column(
                              children: <Widget>[
                                (authBloc.contactsCount == 0 && authBloc.user.limitedAccess == false) ? Container(
                                  child: Row(
                                    children: <Widget>[
                                      Container(
                                        width: 75.0,
                                        height: 75.0,
                                        padding: EdgeInsets.all(15.0),
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.black
                                        ),
                                        child: SvgPicture.asset("assets/exclamation_icon.svg", fit: BoxFit.contain,),
                                      ),
                                      Expanded(
                                        child: Container(
                                          padding: EdgeInsets.only(left: 20.0),
                                          child: Text("You have no emergency contacts added",
                                            style: TextStyle(fontSize: 18.0, color: Color(0xff848484),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ): Container(),
                                (!authBloc.user.isImpactDetectionEnabled && authBloc.user.limitedAccess == false)? Container(
                                  margin: EdgeInsets.only(top: 20.0),
                                  child: Row(
                                    children: <Widget>[
                                      Container(
                                        width: 75.0,
                                        height: 75.0,
                                        padding: EdgeInsets.all(15.0),
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.black
                                        ),
                                        child: SvgPicture.asset("assets/exclamation_icon.svg", fit: BoxFit.contain,),
                                      ),
                                      Expanded(
                                        child: Container(
                                          padding: EdgeInsets.only(left: 20.0),
                                          child: Text("Your impact detection is not enabled",
                                            style: TextStyle(fontSize: 18.0, color: Color(0xff848484),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ): Container(),
                                Container(
                                    child:  FutureBuilder<Map<String, dynamic>>(
                                        future: ContactProvider.incomingAlerts(),
                                        builder: (BuildContext context,
                                            AsyncSnapshot<Map<String, dynamic>> snapshot) {
                                          switch (snapshot.connectionState) {
                                            case ConnectionState.none:
                                              return new Text('Input a URL to start');
                                            case ConnectionState.waiting:
                                              return new Center(child: new CircularProgressIndicator());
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
                                                  if(snapshot.data["data"] == null){
                                                    return Container();
                                                  }
                                                  List<Alert> alertsReceived = (snapshot.data["data"] as List).map((item){
                                                    return Alert.fromJson(item);
                                                  }).toList();
                                                  return Container(
                                                    margin: EdgeInsets.only(top: 20.0),
                                                    child: Column(
                                                      children: alertsReceived.map((Alert alert) {
                                                        return GestureDetector(
                                                          onTap: (){
                                                            Config.navigatorKey.currentState.push(MaterialPageRoute(builder: (context) => AlertShare(alert: alert)));
                                                            //Navigator.push(context, MaterialPageRoute(builder: (context) => AlertSent(alert: alert, viaScreen: "alerts",)));
                                                          },
                                                          child: Container(
                                                              margin: EdgeInsets.only(bottom: 20.0),
                                                              child: Row(
                                                                children: <Widget>[
                                                                  Container(
                                                                    width: 75.0,
                                                                    height: 75.0,
                                                                    padding: EdgeInsets.all(15.0),
                                                                    decoration: BoxDecoration(
                                                                        shape: BoxShape.circle,
                                                                        color: Colors.red
                                                                    ),
                                                                    child: SvgPicture.asset("assets/exclamation_icon.svg", fit: BoxFit.contain,),
                                                                  ),
                                                                  Expanded(
                                                                    child: Container(
                                                                      padding: EdgeInsets.only(left: 20.0),
                                                                      child: Column(
                                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                                        children: <Widget>[
                                                                          Wrap(
                                                                            children: <Widget>[
                                                                              Text((alert.user == null? "": alert.user.firstName)+" "+
                                                                                  (alert.user == null ?"": (alert.user.surName??"")),
                                                                                style: TextStyle(fontSize: 18.0, color: Color(0xff848484), fontWeight: FontWeight.bold,
                                                                                ),
                                                                              ),
                                                                              Text(" ${alert.type == 'cancelled'?'cancelled':'sent an'} alert",
                                                                                style: TextStyle(fontSize: 18.0, color: Color(0xff848484),
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                          Text(DateFormat.yMEd().add_jms().format(alert.createdAt.toLocal()),
                                                                            style: TextStyle(fontSize: 18.0, color: Color(0xff848484),
                                                                            ),
                                                                          ),
                                                                          Text("Latitude: "+alert.location['lat']+" and Longitude: "+alert.location["long"],
                                                                            maxLines: 1,
                                                                            overflow: TextOverflow.ellipsis,
                                                                            style: TextStyle(fontSize: 18.0, color: Color(0xff848484),
                                                                            ),
                                                                          )
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              )
                                                          ),
                                                        );
                                                      }).toList(),),
                                                  );
                                                }

                                              }
                                          }
                                          return Container();
                                        })

                                ),
                              ],
                            ),
                          )
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
      ),
    );
  }
}
