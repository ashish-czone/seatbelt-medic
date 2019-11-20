import 'package:alert_app/models/User.dart';
import 'package:alert_app/resources/UserProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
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

  RequestState _requestState;

  launchURL(String url) async {
    const url = 'https://seatbeltmedic.com/index.php/terms/';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      Fluttertoast.showToast(msg: 'Could not launch $url');
    }
  }

  Future termAndCondittion() async {

    this.setState((){
      _requestState = RequestState.WAITING;
    });

    var response = await UserProvider.postTermAndCondittion();
    if(response != null){
      if (response["error"] == null) {
        authBloc.user = User.fromJson(response["user"]);
        this.setState(() {
          _requestState = RequestState.SUCCESS;
        });

        Navigator.push(context, MaterialPageRoute(
            builder: (context) => Onboarding()));
      }
      else {
        this.setState(() {
          _requestState = RequestState.ERROR;
        });
        Fluttertoast.showToast(msg: response["error"]);
      }
    }else{
      Fluttertoast.showToast(msg: "An error occurred");
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffD82B2B),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: MediaQuery.of(context).size.height),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                      margin: EdgeInsets.only(bottom: 15.0),
                      child: SvgPicture.asset("assets/badge_icon.svg", fit: BoxFit.cover,)
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    margin: EdgeInsets.only(bottom: 25.0),
                    child: Text(
                      "TERMS AND CONDITIONS",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 32.0, color: Colors.white, fontWeight: FontWeight.bold),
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

                      }

                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.0),
                        color: Colors.white,
                      ),
                      child: RawMaterialButton(
                        onPressed:  _requestState == RequestState.WAITING? null : () async{
                          this.termAndCondittion();
                        },

                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4.0),
                            color: Colors.white,
                          ),
                          padding: EdgeInsets.symmetric(vertical: 5.0, horizontal: 20.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Text(
                                "Accept",
                                style: TextStyle(color: Color(0xffD82B2B), fontSize: 20.0),
                              ),

                              _requestState == RequestState.WAITING ?
                              Container(
                                width: 15.0,
                                height: 15.0,
                                padding: EdgeInsets.symmetric(horizontal: 5.0),
                                child: CircularProgressIndicator(
                                  backgroundColor: Color(0xffD82B2B),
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
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
