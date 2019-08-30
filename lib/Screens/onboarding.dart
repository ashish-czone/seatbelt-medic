import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

import 'splashscreen.dart';
import 'enterotp.dart';
import 'termsandconditions.dart';

class Onboarding extends StatefulWidget {
  @override
  _OnboardingState createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding > {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              PageView(
                scrollDirection: Axis.horizontal,
                children: <Widget>[
                  Container(
                    child: Column(
                      children: <Widget>[
                        Container(
                            height: MediaQuery.of(context).size.height*0.6,
                            margin: EdgeInsets.only(bottom: 15.0),
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: ExactAssetImage('assets/onboarding_bg.png'),
                                fit: BoxFit.contain,
                              ),
                            ),
                            child: Image.asset("assets/onboarding1.png", fit: BoxFit.contain,)
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.0),
                          margin: EdgeInsets.only(bottom: 120.0),
                          child: Text(
                            "Create your online profile",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 20.0, color: Color(0x70373a3c)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    child: Column(
                      children: <Widget>[
                        Container(
                            height: MediaQuery.of(context).size.height*0.6,
                            margin: EdgeInsets.only(bottom: 15.0),
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: ExactAssetImage('assets/onboarding_bg.png'),
                                fit: BoxFit.contain,
                              ),
                            ),
                            child: Image.asset("assets/onboarding1.png", fit: BoxFit.contain,)
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.0),
                          margin: EdgeInsets.only(bottom: 120.0),
                          child: Text(
                            "Add your emergency contacts and invite them to use the app.",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 20.0, color: Color(0x70373a3c)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              RawMaterialButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => TermsAndConditions()));
                },
                child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.0),
                      color: Colors.white,
                      border: Border.all(color: Color(0x70373a3c))
                  ),
                  padding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 30.0),
                  child: Text(
                    "Skip",
                    style: TextStyle(color: Color(0x70373a3c), fontSize: 20.0),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
