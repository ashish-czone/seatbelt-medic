import 'package:alert_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'viewcontact.dart';
import 'home.dart';
import 'package:alert_app/resources/ContactProvider.dart';
import 'package:alert_app/models/Invite.dart';
import 'package:alert_app/Screens/invitecontact.dart';
import 'package:alert_app/models/User.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'package:alert_app/ui/Avatar.dart';


enum RequestState { WAITING, SUCCESS, ERROR }

class EmergencyContact extends StatefulWidget {
  @override
  _EmergencyContactState createState() => _EmergencyContactState();
}

class _EmergencyContactState extends State<EmergencyContact > {

  User user;
  RequestState _requestState;

  Future<Map<String, dynamic>> future;


  List<String> invite2Buttons = [];

  List<String> invite3Buttons = [];



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    user = authBloc.user;
    future = ContactProvider.getInviteContact();
    future.then((Map<String, dynamic> response){
      if(response != null && response['error'] == null){
        List list = response['invites1'] as List;
        authBloc.setContactsCount(list.length);
      }

    });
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
                            child: Text("EMERGENCY CONTACTS", style: TextStyle(fontSize: 22.0, color: Colors.white, fontWeight: FontWeight.bold),),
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
                        child: Text("Current", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0, fontWeight: FontWeight.bold),),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      Container(
                          padding: EdgeInsets.only(top: 25.0, left: 25.0, right: 25.0),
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
                                          if(snapshot.data["invites1"] == null){
                                            return Container();
                                          }
                                      List<Invite> acceptedInvites = (snapshot.data["invites1"] as List).map((item){
                                        return Invite.fromJson(item);
                                      }).toList();
                                          return Column(
                                            children: acceptedInvites.map((Invite invite) {
                                                return MediaQuery.of(context).size.width < 365
                                                    ? Container(
                                                  margin: EdgeInsets.only(bottom: 20.0),
                                                  child: Row(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Container(
                                                        decoration: BoxDecoration(
                                                            color: Colors.red,
                                                            shape: BoxShape.circle
                                                        ),
                                                        child: Avatar(url: invite.contact?.avatar,),
                                                      ),
                                                      Expanded(
                                                          child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: <Widget>[
                                                              Container(
                                                                padding: EdgeInsets.only(left: 10.0, right: 10.0),
                                                                child: Column(
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: <Widget>[
                                                                    Text(invite.firstName+' '+(invite.surName??""),
                                                                      style: TextStyle(fontSize: 18.0, color: Color(0xb3000000), fontWeight: FontWeight.bold),),
                                                                    Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                                                    Text((invite.mobileNumber??""),
                                                                      style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                                                                    Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                                                    Text(invite.email,
                                                                      style: TextStyle(fontSize: 14.0, color: Color(0xffd80000), fontWeight: FontWeight.bold),),
                                                                  ],
                                                                ),
                                                              ),
                                                              Container(
                                                                margin: EdgeInsets.only(top: 10.0),
                                                                child: RawMaterialButton(
                                                                  onPressed: () {
                                                                    Navigator.push(context, MaterialPageRoute(builder: (context) => ViewContact(user: invite.contact, invite: invite,)));
                                                                  },
                                                                  child: Container(
                                                                    decoration: BoxDecoration(
                                                                        borderRadius: BorderRadius.circular(4.0),
                                                                        color: Colors.white,
                                                                        border: Border.all(color: Color(0xb3000000))
                                                                    ),
                                                                    padding: EdgeInsets.all(15.0),
                                                                    child: Text(
                                                                      "View",
                                                                      textAlign: TextAlign.center,
                                                                      style:
                                                                      TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          )
                                                      ),
                                                    ],
                                                  ),
                                                )
                                                    : Container(
                                                  margin: EdgeInsets.only(bottom: 20.0),
                                                  child: Row(
                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                    children: <Widget>[
                                                      Container(
                                                        decoration: BoxDecoration(
                                                          color: Colors.red,
                                                          shape: BoxShape.circle
                                                        ),
                                                        child: Avatar(url: invite.contact?.avatar,),
                                                      ),
                                                      Expanded(
                                                          child: Container(
                                                            padding: EdgeInsets.only(left: 10.0),
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: <Widget>[
                                                                Text(invite.firstName+' '+(invite.surName??""),
                                                                  style: TextStyle(fontSize: 18.0, color: Color(0xb3000000), fontWeight: FontWeight.bold),),
                                                                Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                                                Text((invite.mobileNumber??""),
                                                                  style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                                                                Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                                                Text(invite.email,
                                                                  style: TextStyle(fontSize: 14.0, color: Color(0xffd80000), fontWeight: FontWeight.bold),),
                                                              ],
                                                            ),
                                                          ),
                                                      ),
                                                      Container(
                                                        child: RawMaterialButton(
                                                          onPressed: () {
                                                            Navigator.push(context, MaterialPageRoute(builder: (context) => ViewContact(user: invite.contact, invite: invite,)));
                                                          },
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                                borderRadius: BorderRadius.circular(4.0),
                                                                color: Colors.white,
                                                                border: Border.all(color: Color(0xb3000000))
                                                            ),
                                                            padding: EdgeInsets.all(15.0),
                                                            child: Text(
                                                              "View",
                                                              textAlign: TextAlign.center,
                                                              style:
                                                              TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                            }).toList(),);
                                      } else {
                                        return Container(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.fromLTRB(25.0, 25.0, 25.0, 20.0),
                                                child: Text("You have no emergency contacts", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0, fontWeight: FontWeight.bold),),
                                              ),
                                              Divider(
                                                color: Color(0xffdadada),
                                                height: 1.0,
                                              ),
                                              Container(
                                                padding: EdgeInsets.symmetric(vertical: 20.0),
                                                child: Center(
                                                  child: SvgPicture.asset("assets/sad_smiley.svg", fit: BoxFit.cover,),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      }
                                    }
                                }
                                return Container();
                              })

                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      authBloc.user.limitedAccess ? Container() : Container(
                        margin: EdgeInsets.symmetric(horizontal: 25.0, vertical: 20.0),
                        child: RawMaterialButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => InviteContact()));
                          },
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                                color: Colors.white,
                                border: Border.all(color: Color(0xb3000000))
                            ),
                            padding: EdgeInsets.symmetric(
                                vertical: 15.0, horizontal: 5.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Icon(Icons.add, color: Colors.black, size: 25.0,),
                                Container(
                                  padding: EdgeInsets.only(left: 10.0),
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(maxWidth: 250.0),
                                    child: Text(
                                      "Invite Emergency Contact",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style:
                                      TextStyle(color: Colors.black, fontSize: 20.0),
                                    ),)
                                )
                              ],
                            )
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                authBloc.user.limitedAccess ? Container() : Container(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.fromLTRB(25.0, 20.0, 25.0, 20.0),
                        child: Text("Pending", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0, fontWeight: FontWeight.bold),),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
                      ),
                      Container(
                          padding: EdgeInsets.fromLTRB(25.0, 0.0, 25.0, 20.0),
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
                                      if(snapshot.data["invites2"] == null){
                                        return Container();
                                      }
                                        List<Invite> pendingInvites = (snapshot.data["invites2"] as List).map((item) {
                                          return Invite.fromJson(item);
                                        }).toList();
                                        return Column(
                                          children: pendingInvites.map((Invite invite) {
                                            return Container(
                                              margin: EdgeInsets.only(top: 20.0),
                                              child: Row(
                                                children: <Widget>[
                                                  GestureDetector(
                                                    onTap: (){
//                                                      invite.contact != null ?
//                                                      Navigator.push(context, MaterialPageRoute(builder: (context) => ViewContact(user: invite.contact, invite: invite,)))
//                                                          :
//                                                      Fluttertoast.showToast(
//                                                          msg: "User is not Registered",
//                                                          toastLength: Toast.LENGTH_SHORT,
//                                                          gravity: ToastGravity.CENTER,
//                                                          timeInSecForIos: 1,
//                                                          backgroundColor: Colors.red,
//                                                          textColor: Colors.white,
//                                                          fontSize: 16.0
//                                                      );
                                                    },
                                                    child: Avatar(url: invite.contact?.avatar,),
                                                  ),
                                                  Expanded(
                                                      child: GestureDetector(
                                                        onTap: (){
//                                                          invite.contact != null ?
//                                                          Navigator.push(context, MaterialPageRoute(builder: (context) => ViewContact(user: invite.contact, invite: invite,)))
//                                                              :
//                                                          Fluttertoast.showToast(
//                                                              msg: "User is not Registered",
//                                                              toastLength: Toast.LENGTH_SHORT,
//                                                              gravity: ToastGravity.CENTER,
//                                                              timeInSecForIos: 1,
//                                                              backgroundColor: Colors.red,
//                                                              textColor: Colors.white,
//                                                              fontSize: 16.0
//                                                          );
                                                        },
                                                        child: Container(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                              horizontal: 20.0),
                                                          child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment
                                                                .start,
                                                            children: <Widget>[
                                                              Text(
                                                                invite.firstName,
                                                                style: TextStyle(
                                                                    fontSize: 18.0,
                                                                    fontWeight: FontWeight.bold,
                                                                    color: Color(
                                                                        0xb3000000)),),
//                                                              Padding(
//                                                                padding: EdgeInsets
//                                                                    .symmetric(
//                                                                    vertical: 2.0),),
//                                                              Text(invite.mobileNumber,
//                                                                style: TextStyle(
//                                                                    fontSize: 14.0,
//                                                                    color: Color(
//                                                                        0xff9c9c9c)),),
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                    vertical: 2.0),),
                                                              Text(invite.email,
                                                                style: TextStyle(
                                                                    fontSize: 14.0,
                                                                    color: Color(
                                                                        0xffd80000)),),
                                                            ],
                                                          ),
                                                        ),
                                                      )
                                                  ),
                                                  Container(
                                                      child:
                                                      invite2Buttons.indexOf(invite.id) == -1
                                                          ? RawMaterialButton(
                                                        onPressed:  _requestState == RequestState.WAITING? null: () async {
                                                          this.setState((){
                                                            _requestState = RequestState.WAITING;
                                                          });
                                                          Map response = await ContactProvider.rejectInviteContact(invite.id);

                                                          if(response != null){
                                                            if(response["error"] == null){
                                                              //success
                                                              Fluttertoast.showToast(
                                                                  msg: "Invite Cancelled",
                                                                  toastLength: Toast.LENGTH_SHORT,
                                                                  gravity: ToastGravity.CENTER,
                                                                  timeInSecForIos: 1,
                                                                  backgroundColor: Colors.green,
                                                                  textColor: Colors.white,
                                                                  fontSize: 16.0
                                                              );
                                                              this.setState((){
                                                                _requestState = RequestState.SUCCESS;
                                                              });
                                                              this.setState((){
                                                                this.invite2Buttons.add(invite.id);
                                                              });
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


                                                        },
                                                        child: Container(
                                                          decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(4.0),
                                                              color: Colors.white,
                                                              border: Border.all(color: Color(0xb3000000))),
                                                          padding: EdgeInsets.all(15.0),
                                                          child: Text("Cancel",
                                                            textAlign: TextAlign.center,
                                                            style:TextStyle(color: Color(0xb3373a3c),fontSize: 20.0),
                                                          ),
                                                        ),
                                                      )
                                                          : Container()

                                                  ),
                                                ],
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.fromLTRB(25.0, 25.0, 25.0, 20.0),
                        child: Text("Invites", style: TextStyle(color: Color(0xffD70D0D), fontSize: 20.0, fontWeight: FontWeight.bold),),
                      ),
                      Divider(
                        color: Color(0xffdadada),
                        height: 1.0,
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
                                        if(snapshot.data["invites3"] == null){
                                          return Container();
                                        }
                                      List<Invite> invitesReceived = (snapshot.data["invites3"] as List).map((item){
                                        return Invite.fromJson(item);
                                      }).toList();
                                          return Column(
                                            children: invitesReceived.map((Invite invite) {
                                                return GestureDetector(
                                                  onTap: (){

                                                    Navigator.push(context, MaterialPageRoute(builder: (context) => ViewContact(user: invite.user, invite: invite,)));
                                                  },
                                                  child: Row(
                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                    children: <Widget>[

                                                      Avatar(url: invite.user?.avatar,),
                                                      Expanded(
                                                            child: Container(
                                                              padding: EdgeInsets.symmetric(horizontal: 20.0),
                                                              child: Column(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: <Widget>[
                                                                  Text(invite.user.firstName+' '+(invite.user.surName??""),
                                                                    style: TextStyle(fontSize: 18.0, color: Color(0xb3000000), fontWeight: FontWeight.bold),),
                                                                  Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                                                  Text((invite.user.mobileNumber??""),
                                                                    style: TextStyle(fontSize: 14.0, color: Color(0xff9c9c9c)),),
                                                                  Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                                                                  Text(invite.user.email,
                                                                    style: TextStyle(fontSize: 14.0, color: Color(0xffd80000), fontWeight: FontWeight.bold),),
                                                                ],
                                                              ),
                                                            )
                                                        ),


                                                      invite3Buttons.indexOf(invite.id) == -1?
                                                      Container(
                                                        child: Row(
                                                          children: <Widget>[
                                                            IconButton(
                                                              onPressed:  _requestState == RequestState.WAITING? null: () async {
                                                                this.setState((){
                                                                  _requestState = RequestState.WAITING;
                                                                });
                                                                Map response = await ContactProvider.rejectInviteContact(invite.id);

                                                                if(response != null){
                                                                  if(response["error"] == null){
                                                                    //success
                                                                    Fluttertoast.showToast(
                                                                        msg: "invite cancelled",
                                                                        toastLength: Toast.LENGTH_SHORT,
                                                                        gravity: ToastGravity.CENTER,
                                                                        timeInSecForIos: 1,
                                                                        backgroundColor: Colors.green,
                                                                        textColor: Colors.white,
                                                                        fontSize: 16.0
                                                                    );
                                                                    this.setState((){
                                                                      _requestState = RequestState.SUCCESS;
                                                                    });
                                                                    this.setState((){
                                                                      this.invite3Buttons.add(invite.id);
                                                                    });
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

                                                              },

                                                              icon: Icon(Icons.clear),
                                                              color: Color(0xffD80303),
                                                              iconSize: 40.0,)
                                                                ,
                                                            IconButton(
                                                                  onPressed: _requestState == RequestState.WAITING? null: () async {
                                                                    this.setState((){
                                                                      _requestState = RequestState.WAITING;
                                                                    });
                                                                    Map response = await ContactProvider.acceptInviteContact(invite.id);

                                                                    if(response != null){
                                                                      if(response["error"] == null){
                                                                        //success
                                                                        Fluttertoast.showToast(
                                                                            msg: "Successfully saved",
                                                                            toastLength: Toast.LENGTH_SHORT,
                                                                            gravity: ToastGravity.CENTER,
                                                                            timeInSecForIos: 1,
                                                                            backgroundColor: Colors.green,
                                                                            textColor: Colors.white,
                                                                            fontSize: 16.0
                                                                        );
                                                                        this.setState((){
                                                                          _requestState = RequestState.SUCCESS;
                                                                        });
                                                                        this.setState((){
                                                                          this.invite3Buttons.add(invite.id);
                                                                        });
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

                                                                  },
                                                                  icon: Icon(Icons.check),
                                                                  color: Color(0xff6DD400),
                                                                  iconSize: 40.0,)
                                                                ,
                                                          ],
                                                        ),
                                                      ): Container(),
                                                    ],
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

              ],
            ),
          ),
        ),
      ),
    );
  }
}
