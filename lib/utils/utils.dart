import 'package:alert_app/Screens/home.dart';
import 'package:alert_app/Screens/startpage.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'package:alert_app/config.dart';
import 'package:flutter/material.dart';


class Utils{

  static gotoHome(context){
    if(authBloc.user.limitedAccess){
      Config.navigatorKey.currentState.push(MaterialPageRoute(builder: (context) => StartPage()));

    }else{
      Navigator.push(context, MaterialPageRoute(builder: (context) => Home()));
    }
  }
}