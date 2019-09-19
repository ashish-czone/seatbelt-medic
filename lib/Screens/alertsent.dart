import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';
import 'alertcancelled.dart';
import 'startpage.dart';
import 'package:alert_app/resources/ContactProvider.dart';
import 'package:alert_app/models/Invite.dart';


enum RequestState { WAITING, SUCCESS, ERROR }

class AlertSent extends StatefulWidget {
  @override
  _AlertSentState createState() => _AlertSentState();
}

class _AlertSentState extends State<AlertSent > {

  RequestState _requestState;
  Future<Map<String, dynamic>> future;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    future = ContactProvider.getInviteContact();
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
                  padding: EdgeInsets.all(25.0),
                  child:  FutureBuilder<Map<String, dynamic>>(
                      future: future,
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
                                if(snapshot.data["invites_received"] == null){
                                  return Container();
                                }
                                List<Invite> acceptedInvites = (snapshot.data["invites_received"] as List).map((item){
                                  return Invite.fromJson(item);
                                }).toList();
                                return Column(
                                  children: acceptedInvites.map((Invite invite) {
                                    return Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: <Widget>[
                                        Container(
                                            width: 80.0,
                                            height: 80.0,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(color: Colors.white, width: 2.0),
                                              image: DecorationImage(
                                                image: AssetImage("assets/sally.png"),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            child: null
                                        ),
                                        Container(
                                          padding: EdgeInsets.only(left: 20.0),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Text(invite.firstName+' '+invite.surName, style: TextStyle(fontSize: 17.0, color: Colors.white, fontWeight: FontWeight.bold),),
                                              Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                              Text(invite.mobileNumber, style: TextStyle(fontSize: 14.0, color: Colors.white),),
                                              Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                              Text(invite.email, style: TextStyle(fontSize: 14.0, color: Colors.white),),
                                            ],
                                          ),
                                        ),
                                      ],
                                    );
                                  }).toList(),);
                              } else {
                                return Container();
                              }
                            }
                        }
                        return Container();
                      })

              ),

//              Container(
//                margin: EdgeInsets.only(bottom: 40.0),
//                child: Column(
//                  children: <Widget>[
//                    Container(
//                      margin: EdgeInsets.only(top: 30.0),
//                      child: Row(
//                        mainAxisAlignment: MainAxisAlignment.center,
//                        children: <Widget>[
//                          Container(
//                              width: 80.0,
//                              height: 80.0,
//                              decoration: BoxDecoration(
//                                shape: BoxShape.circle,
//                                border: Border.all(color: Colors.white, width: 2.0),
//                                image: DecorationImage(
//                                  image: AssetImage("assets/mom.png"),
//                                  fit: BoxFit.cover,
//                                ),
//                              ),
//                              child: null
//                          ),
//                          Container(
//                            padding: EdgeInsets.only(left: 20.0),
//                            child: Column(
//                              crossAxisAlignment: CrossAxisAlignment.start,
//                              children: <Widget>[
//                                Text("Mom", style: TextStyle(fontSize: 17.0, color: Colors.white, fontWeight: FontWeight.bold),),
//                                Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
//                                Text("083-451-6574", style: TextStyle(fontSize: 14.0, color: Colors.white),),
//                                Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
//                                Text("hisemail@address.com", style: TextStyle(fontSize: 14.0, color: Colors.white),),
//                              ],
//                            ),
//                          ),
//                        ],
//                      ),
//                    ),
//                  ],
//                ),
//              ),


              Container(
                child: Column(
                  children: <Widget>[
                    Container(
                      child: RawMaterialButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => AlertCancelled()));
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
                            "Cancel",
                            textAlign: TextAlign.center,
                            style:TextStyle(color: Color(0xffD82B2B), fontSize: 20.0),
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
          ),
        ),
      ),
    );
  }
}
