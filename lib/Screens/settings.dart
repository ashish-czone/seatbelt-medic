import 'package:alert_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../config.dart';
import 'privacypolicy.dart';
import 'signin.dart';
import 'termsnconditions.dart';
import 'aboutseatbeltmedic.dart';
import 'home.dart';
import 'package:alert_app/resources/UserProvider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'package:alert_app/models/User.dart';
import 'purchasecode.dart';

enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}

class Settings extends StatefulWidget {
  @override
  _SettingsState createState() => _SettingsState();
}

class _SettingsState extends State<Settings > {

  RequestState _requestState;


  bool receivingAlerts = true;
  bool sendingAlerts = true;
  bool impactDetection = true;
  bool vibration = true;
  int alertTimer;

  Map<String, int> alertOptions =
    {
      "5 seconds": 5,
      "10 seconds": 10,
      "15 seconds": 15,
      "20 seconds": 20
    }
  ;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //this.user = authBloc.user;
    receivingAlerts = authBloc.user.isReceivingAlertEnabled == null ? receivingAlerts : authBloc.user.isReceivingAlertEnabled;
//    sendingAlerts = authBloc.user.isSendingAlertEnabled == null ? sendingAlerts : authBloc.user.isSendingAlertEnabled;
    vibration = authBloc.user.isVibrationEnabled == null ? vibration : authBloc.user.isVibrationEnabled;
    impactDetection = authBloc.user.isImpactDetectionEnabled == null ? impactDetection : authBloc.user.isImpactDetectionEnabled;
    alertTimer = authBloc.user.alertTimer == null ? alertTimer : authBloc.user.alertTimer;
  }

  void changeSetting(String key, dynamic value) async{
    //user.settings[key] = value;
    Map response = await UserProvider.updateProfile({
      key: value
    });
    if(response != null){
      if(response["error"] == null){
        //success

        if(key == 'isImpactDetectionEnabled' && value){
          Fluttertoast.showToast(
              msg: "Still in development, may not function as intended.",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.CENTER,
              timeInSecForIos: 1,
              backgroundColor: Colors.green,
              textColor: Colors.white,
              fontSize: 16.0
          );
        }else{
          Fluttertoast.showToast(
              msg: "Setting saved",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.CENTER,
              timeInSecForIos: 1,
              backgroundColor: Colors.green,
              textColor: Colors.white,
              fontSize: 16.0
          );
        }

        this.setState((){
          _requestState = RequestState.SUCCESS;
        });
        authBloc.user = User.fromJson(response["user"]);
        if(key == 'isImpactDetectionEnabled'){
          authBloc.updateNotificationsCount();
        }
        //authBloc.user = value;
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
                      GestureDetector(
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
                            child: Text("SETTINGS",
                              style: TextStyle(fontSize: 22.0, color: Colors.white, fontWeight: FontWeight.bold),),
                          )
                      ),
                    ],
                  ),
                ),
                Container(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.fromLTRB(25.0, 25.0, 25.0, 20.0),
                        child: Text("Push Notifications", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0, fontWeight: FontWeight.bold),),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      Container(
                        padding: EdgeInsets.all(25.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(right: 20.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Receiving Alerts",
                                        style: TextStyle(fontSize: 16.0, color: Color(0xff949494), fontWeight: FontWeight.bold),),
                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                      Text("Receive push Notifications when an Alert is sent by an emergency contact.",
                                        style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                                    ],
                                  ),
                                )
                            ),
                            Container(
                              child: CupertinoSwitch(
                                activeColor: Color(0xffD80000),
                                value: receivingAlerts,
                                onChanged: _requestState == RequestState.WAITING ? null : (value) async {
                                  this.setState((){
                                    receivingAlerts = value;
                                  });
                                  changeSetting('isReceivingAlertEnabled', value);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
//                      Container(
//                        padding: EdgeInsets.all(25.0),
//                        child: Row(
//                          crossAxisAlignment: CrossAxisAlignment.start,
//                          children: <Widget>[
//                            Expanded(
//                                child: Container(
//                                  padding: EdgeInsets.only(right: 20.0),
//                                  child: Column(
//                                    crossAxisAlignment: CrossAxisAlignment.start,
//                                    children: <Widget>[
//                                      Text("Sending Alerts",
//                                        style: TextStyle(fontSize: 16.0, color: Color(0xff949494), fontWeight: FontWeight.bold),),
//                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
//                                      Text("Enable push Notifications when an Alert has been sent or cancelled.",
//                                        style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
//                                    ],
//                                  ),
//                                )
//                            ),
//                            Container(
//                              child: CupertinoSwitch(
//                                activeColor: Color(0xffD80000),
//                                value: sendingAlerts,
//                                onChanged: _requestState == RequestState.WAITING ? null : (value) async {
//                                  this.setState((){
//                                    sendingAlerts = value;
//                                  });
//                                  changeSetting('isSendingAlertEnabled', value);
//                                },
//                              ),
//                            ),
//                          ],
//                        ),
//                      ),
                    ],
                  ),
                ),
                authBloc.user.limitedAccess ? Container() : Container(
                  margin: EdgeInsets.only(bottom: 30.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.fromLTRB(25.0, 25.0, 25.0, 20.0),
                        child: Text("Alerts", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0, fontWeight: FontWeight.bold),),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      Container(
                        padding: EdgeInsets.all(25.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(right: 20.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Impact Detection (Beta)",
                                        style: TextStyle(fontSize: 16.0, color: Color(0xff949494), fontWeight: FontWeight.bold),),
                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                      Text("Send out an alert automatically to your emergency contacts"
                                          " when the app detects an impact whilst driving",
                                        style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                                    ],
                                  ),
                                )
                            ),
                            Container(
                              child: CupertinoSwitch(
                                activeColor: Color(0xffD80000),
                                value: impactDetection,
                                onChanged: _requestState == RequestState.WAITING ? null : (value) async {
                                  this.setState((){
                                    impactDetection = value;
                                  });
                                  changeSetting('isImpactDetectionEnabled', value);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(25.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text("Alert Timer",
                              style: TextStyle(fontSize: 16.0, color: Color(0xff949494), fontWeight: FontWeight.bold),),
                            Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                            Text("Countdown timer once an alert has been activated.",
                              style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                            Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                            Container(
                              width: double.infinity,
                              margin: EdgeInsets.only(top: 10.0),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 15.0),
                              decoration: BoxDecoration(
                                borderRadius:
                                BorderRadius.circular(4.0),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  stops: [0.0, 1.0],
                                  colors: [
                                    Color(0xffffffff),
                                    Color(0xffc9c9c9),
                                  ],
                                ),
                              ),
                              child: DropdownButtonHideUnderline(
                                  child: DropdownButton<int>(
                                    isExpanded: false,
                                    value: alertTimer,

                                    onChanged: _requestState == RequestState.WAITING ? null : (int value) async {
                                      this.setState((){

                                        alertTimer = value;
                                      });
                                      changeSetting('alertTimer', alertTimer);
                                    },
                                    items: alertOptions.keys.map((String value) {
                                          return DropdownMenuItem<int>(
                                            value: alertOptions[value],
                                            child: Text(value),
                                          );
                                        }).toList(),
                                  )),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                authBloc.user.limitedAccess ? Container() : Container(
                  child: Column(
                    children: <Widget>[
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      Container(
                        padding: EdgeInsets.all(25.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(right: 20.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Vibration",
                                        style: TextStyle(fontSize: 16.0, color: Color(0xff949494), fontWeight: FontWeight.bold),),
                                      Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                      Text("Vibrate when an alert has been sent or Received",
                                        style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                                    ],
                                  ),
                                )
                            ),
                            Container(
                              child: CupertinoSwitch(
                                activeColor: Color(0xffD80000),
                                value: vibration,
                                onChanged: _requestState == RequestState.WAITING ? null : (value) async {
                                  this.setState((){
                                    vibration = value;
                                  });
                                  changeSetting('isVibrationEnabled', value);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
                  child: Column(
                    children: <Widget>[
//                      Container(
//                        margin: EdgeInsets.only(top: 20.0),
//                        child: RawMaterialButton(
//                          onPressed: () {
//                            Navigator.push(context, MaterialPageRoute(builder: (context) => PrivacyPolicy()));
//                          },
//                          child: Container(
//                            width: double.infinity,
//                            decoration: BoxDecoration(
//                                borderRadius: BorderRadius.circular(4.0),
//                                color: Colors.white,
//                                border: Border.all(color: Color(0xb3000000))
//                            ),
//                            padding: EdgeInsets.symmetric(
//                                vertical: 15.0),
//                            child: Text(
//                              "Privacy Policy",
//                              textAlign: TextAlign.center,
//                              style:
//                              TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
//                            ),
//                          ),
//                        ),
//                      ),
                      Container(
                        margin: EdgeInsets.only(top: 20.0),
                        child: RawMaterialButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => TermsNConditions()));
                          },
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                                color: Colors.white,
                                border: Border.all(color: Color(0xb3000000))
                            ),
                            padding: EdgeInsets.symmetric(
                                vertical: 15.0),
                            child: Text(
                              "Terms & Conditions",
                              textAlign: TextAlign.center,
                              style:
                              TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 20.0),
                        child: RawMaterialButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => AboutSeatbeltMedic()));
                          },
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                                color: Colors.white,
                                border: Border.all(color: Color(0xb3000000))
                            ),
                            padding: EdgeInsets.symmetric(
                                vertical: 15.0,horizontal: 20.0),
                            child: Text(
                              "About Prevention Seatbelt Medic",
                              textAlign: TextAlign.center,
                              style:
                              TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                            ),
                          ),
                        ),
                      ),
                      authBloc.user.limitedAccess == true? Container(
                        margin: EdgeInsets.only(top: 20.0),
                        child: RawMaterialButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => PurchaseCode(mode: 1,)));
                          },
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                                color: Colors.white,
                                border: Border.all(color: Color(0xb3000000))
                            ),
                            padding: EdgeInsets.symmetric(
                                vertical: 15.0,horizontal: 20.0),
                            child: Text(
                              "Upgrade to Full Version",
                              textAlign: TextAlign.center,
                              style:
                              TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                            ),
                          ),
                        ),
                      ): Container(),
                      Container(
                        margin: EdgeInsets.only(top: 20.0),
                        child: RawMaterialButton(
                          onPressed: () async{
                              await authBloc.logout();
                              Config.navigatorKey.currentState.push(MaterialPageRoute(builder: (context) => SignIn()));
                          },
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                                color: Colors.white,
                                border: Border.all(color: Color(0xb3000000))
                            ),
                            padding: EdgeInsets.symmetric(
                                vertical: 15.0,horizontal: 20.0),
                            child: Text(
                              "Logout",
                              textAlign: TextAlign.center,
                              style:
                              TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
