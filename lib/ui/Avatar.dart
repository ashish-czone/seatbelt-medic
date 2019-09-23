import 'package:flutter/material.dart';
import 'package:alert_app/config.dart';

class Avatar extends StatelessWidget{

  final String url;
  double width;
  double height;

  Avatar({this.url, this.width = 80.0, this.height = 80.0});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
        width: width,
        height: height,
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