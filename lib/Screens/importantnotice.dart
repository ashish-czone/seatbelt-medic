import 'package:flutter/material.dart';
import 'termsandconditions.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'onboarding.dart';
import 'package:flutter/gestures.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'startpage.dart';

class ImportantNotice extends StatefulWidget {
  @override
  _ImportantNoticeState createState() => _ImportantNoticeState();
}

class _ImportantNoticeState extends State<ImportantNotice > {

  launchURL(String url) async {
    const url = 'https://seatbeltmedic.com/index.php/terms/';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      Fluttertoast.showToast(msg: 'Could not launch $url');
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffD82B2B),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(bottom: 15.0),
              child: SvgPicture.asset("assets/badge_icon.svg", fit: BoxFit.cover,)
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 50.0),
              margin: EdgeInsets.only(bottom: 25.0),
              child: Text(
                "IMPORTANT NOTICE",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 40.0, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 30.0),
              margin: EdgeInsets.only(bottom: 30.0),
              child: Column(
                children: <Widget>[
                  Text(
                    "Prevention Seatbelt Medic is an emergency alert system designed to alert important contacts in the event of an emergency. Seatbelt Medic and/or its affiliates, the manufacturer, distributor and seller shall not be liable for any injury, loss or damage, incidental or consequential, arising out of the use or intended use of this application.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18.0, color: Colors.white),
                  ),
                  Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: <TextSpan>[
                        TextSpan(text: 'Please read our ', style: TextStyle(fontSize: 18.0, color: Colors.white)),
                        TextSpan(text: 'Terms and Conditions' ,
                            recognizer:TapGestureRecognizer()..onTap = (){launchURL('https://seatbeltmedic.com/index.php/terms/');},
                            style: TextStyle(fontSize: 18.0, color: Colors.white, decoration: TextDecoration.underline, decorationThickness: 2.0)),
                        TextSpan(text: ' before use.',style: TextStyle(fontSize: 18.0, color: Colors.white)),
                      ],
                    ),
                  )
                ],
              ),
            ),
            RawMaterialButton(
              onPressed: () {
//                if(authBloc.user.termsAccepted == null){
//                  Navigator.push(context, MaterialPageRoute(builder: (context) => TermsAndConditions()));
//                }else{
                  if(authBloc.onboarded){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => StartPage()));
                  }else{
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Onboarding()));
                  //}

                }

              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.0),
                  color: Colors.white,
                ),
                padding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 30.0),
                child: Text(
                  "I Understand",
                  style: TextStyle(color: Color(0xffEB3939), fontSize: 20.0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
