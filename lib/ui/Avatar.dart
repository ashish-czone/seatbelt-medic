import 'package:flutter/material.dart';
import 'package:alert_app/config.dart';

class Avatar extends StatelessWidget{

  final String url;

  Avatar({this.url});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
        width: 80.0,
        height: 80.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(
//                                                            "assets/sally.png"
            image: (this.url == "" || this.url == null)? AssetImage('assets/icon.png'): NetworkImage(Config.apiUrl+this.url),
            fit: BoxFit.cover,
          ),
        ),
        child: null
    );
  }
}