import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'onboarding.dart';
import 'package:alert_app/resources/UserProvider.dart';



enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}

class TermsAndConditions extends StatefulWidget {
  @override
  _TermsAndConditionsState createState() => _TermsAndConditionsState();
}

class _TermsAndConditionsState extends State<TermsAndConditions > {

  RequestState _requestState;

  Future termAndCondittion() async {

    this.setState((){
      _requestState = RequestState.WAITING;
    });

    var response = await UserProvider.postTermAndCondittion();
    if (response["error"] == null) {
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
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff55B2BF),
      body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
                child: Container(
                  margin: EdgeInsets.only(bottom: 50.0),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Container(
                            margin: EdgeInsets.only(top: 50.0, bottom: 15.0,),
                            child: SvgPicture.asset("assets/badge_icon.svg", fit: BoxFit.cover,)
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 50.0),
                          margin: EdgeInsets.only(bottom: 25.0),
                          child: Text(
                            "TERMS AND CONDITIONS",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 40.0, color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 30.0),
                          margin: EdgeInsets.only(bottom: 50.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                "Please read our Terms and Conditions before use.",
                                textAlign: TextAlign.left,
                                style: TextStyle(fontSize: 18.0, color: Colors.white),
                              ),
                              Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                              Text(
                                "Prevention Seatbelt Medic is a emergency alert system designed to help alert important contacts in the "
                                    "case of a emergency. We can not be held laible for any deaths to occur."
                                    "Prevention Seatbelt Medic is a emergency alert system designed to help alert important contacts in the "
                                    "case of a emergency. We can not be held laible for any deaths to occur."
                                    "Prevention Seatbelt Medic is a emergency alert system designed to help alert important contacts in the "
                                    "case of a emergency. We can not be held laible for any deaths to occur."
                                    "Prevention Seatbelt Medic is a emergency alert system designed to help alert important contacts in the "
                                    "case of a emergency. We can not be held laible for any deaths to occur."
                                    "Prevention Seatbelt Medic is a emergency alert system designed to help alert important contacts in the "
                                    "case of a emergency. We can not be held laible for any deaths to occur."
                                    "Prevention Seatbelt Medic is a emergency alert system designed to help alert important contacts in the "
                                    "case of a emergency. We can not be held laible for any deaths to occur."
                                    "Prevention Seatbelt Medic is a emergency alert system designed to help alert important contacts in the "
                                    "case of a emergency. We can not be held laible for any deaths to occur.",
                                style: TextStyle(fontSize: 18.0, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                        RawMaterialButton(
                          onPressed:  _requestState == RequestState.WAITING? null : () async{
                            this.termAndCondittion();
                          },

                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4.0),
                              color: Colors.white,
                            ),
                            padding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 30.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Text(
                                  "Accept",
                                  style: TextStyle(color: Color(0xff55B2BF), fontSize: 20.0),
                                ),
                                Padding(padding: EdgeInsets.symmetric(horizontal: 5.0),),
                                _requestState == RequestState.WAITING ?
                                Container(
                                  width: 15.0,
                                  height: 15.0,
                                  child: CircularProgressIndicator(
                                    backgroundColor: Color(0xff55B2BF),
                                    strokeWidth: 2.0,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                ) :
                                Container()
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
            ),
          ),
      ),
    );
  }
}
