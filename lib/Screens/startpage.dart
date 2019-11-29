import 'package:flutter/material.dart';

import 'alerts.dart';
import 'createprofile.dart';
import 'settings.dart';
import 'emergencycontact.dart';
import 'home.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:alert_app/bloc/AuthBloc.dart';

class StartPage extends StatefulWidget {
  @override
  _StartPageState createState() => _StartPageState();
}

class _StartPageState extends State<StartPage > {

  int selectedIndex = 0;
  final screens =[Home(), Alerts(), Createprofile(), Settings(), EmergencyContact()];

  final _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if(authBloc.user.limitedAccess){
      selectedIndex = 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
            primarySwatch: Colors.red,
            fontFamily: 'Helvetica'
        ),
        navigatorKey: _navigatorKey,
        home: screens[selectedIndex],
      ),
      bottomNavigationBar: Container(
          height: 75.0,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0.0, 0.45, 1.0],
              colors: [
                Colors.white,
                Color(0xffeeeeee),
                Color(0xffd8d8d8),
              ],
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              GestureDetector(
                onTap: (){
                  this.setState((){
                    selectedIndex = 1;
                  });
                  _navigatorKey.currentState.maybePop();
                },
                child: Container(
                  width: MediaQuery.of(context).size.width*0.23,
                  decoration: BoxDecoration(
                      color: selectedIndex == 1? Colors.white: Colors.transparent,
                    border: Border(
                        left: BorderSide(color: Colors.white, width: 4.0),
                        right: BorderSide(color: Colors.white, width: 2.0))),
                 child: Column(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: <Widget>[
                     StreamBuilder(
                         stream: authBloc.getNotificationsStream(),
                         builder: (context, snapshot){
                           return Stack(
                             children: <Widget>[
                               Container(
                                 child: SvgPicture.asset("assets/alert_icon.svg", fit: BoxFit.contain,),
                               ),
                               Positioned(
                                 top: 7.0,
                                 right: -1.0,
                                 child:
                                 (authBloc.user.limitedAccess == false && authBloc.getNotificationsCount() > 0)
                                     ? Container(
                                   width: 15.0,
                                   height: 15.0,
                                   decoration: BoxDecoration(
                                       shape: BoxShape.circle,
                                       color: Colors.red,
                                       border: Border.all(color: Colors.white, width: 1.5)
                                   ),
                                 )
                                     : Container(),
                               )
                             ],
                           );
                         }),
                     Text("ALERTS", style: TextStyle(color: Colors.black, fontSize: 11.0, fontWeight: FontWeight.w700),)
                   ],
                 ),
                ),
              ),
              StreamBuilder<bool>(
                stream: authBloc.accessStreamController.stream,
                builder: (context, snapshot) {
                  return GestureDetector(
                    onTap: (){
                      if(authBloc.user.limitedAccess){
                        return null;
                      }
                      this.setState((){
                        selectedIndex = 2;
                      });
                      _navigatorKey.currentState.maybePop();
                    },
                    child: Opacity(
                      opacity: authBloc.user.limitedAccess? 0.3 : 1.0,
                      child: Container(
                        width: MediaQuery.of(context).size.width*0.23,
                        decoration: BoxDecoration(

                          color: selectedIndex == 2? Colors.white: Colors.transparent,
                            border: Border(
                                left: BorderSide(color: Colors.white, width: 2.0),
                                right: BorderSide(color: Colors.white, width: 2.0))),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Container(
                              child: SvgPicture.asset("assets/profile_icon.svg", fit: BoxFit.contain,),
                            ),
                            Text("PROFILE", style: TextStyle(color: Colors.black, fontSize: 11.0, fontWeight: FontWeight.w700),)
                          ],
                        ),
                      ),
                    ),
                  );
                }
              ),
              GestureDetector(
                onTap: (){
                  this.setState((){
                    selectedIndex = 3;
                  });
                  _navigatorKey.currentState.maybePop();
                },
                child: Container(
                  width: MediaQuery.of(context).size.width*0.23,
                  decoration: BoxDecoration(
                      color: selectedIndex == 3? Colors.white: Colors.transparent,
                      border: Border(
                          left: BorderSide(color: Colors.white, width: 2.0),
                          right: BorderSide(color: Colors.white, width: 2.0))),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        child: SvgPicture.asset("assets/setting_icon.svg", fit: BoxFit.contain,),
                      ),
                      Text("SETTINGS", style: TextStyle(color: Colors.black, fontSize: 11.0, fontWeight: FontWeight.w700),)
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: (){
                  this.setState((){
                    selectedIndex = 4;

                  });
                  _navigatorKey.currentState.maybePop();
                },
                child: Container(
                  width: MediaQuery.of(context).size.width*0.23,
                  decoration: BoxDecoration(
                      color: selectedIndex == 4? Colors.white: Colors.transparent,
                      border: Border(
                          left: BorderSide(color: Colors.white, width: 2.0),
                          right: BorderSide(color: Colors.white, width: 4.0))),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        child: SvgPicture.asset("assets/contact_icon.svg", fit: BoxFit.contain,),
                      ),
                      Text("CONTACTS", style: TextStyle(color: Colors.black, fontSize: 11.0, fontWeight: FontWeight.w700),)
                    ],
                  ),
                ),
              ),
            ],
          ),
      )
    );
  }
}
