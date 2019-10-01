import 'package:flutter/material.dart';
import 'createprofile.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'startpage.dart';


class Onboarding extends StatefulWidget {
  @override
  _OnboardingState createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding > {

  int currentPage = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if(authBloc.onboarded){
      Navigator.push(context, MaterialPageRoute(builder: (context) => StartPage()));
    }
    authBloc.onboarded = true;
    authBloc.saveState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: PageView(
                  children: <Widget>[
                    Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.0),
                          child: Column(
                            children: <Widget>[
                              Container(
                                  height: MediaQuery.of(context).size.height*0.4,
                                  width: double.infinity,
                                  margin: EdgeInsets.only(bottom: 30.0, top: 60.0),
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: ExactAssetImage('assets/onboarding_bg.png'),
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  child: Image.asset("assets/onboarding1.png", fit: BoxFit.contain,)
                              ),
                              Container(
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
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        children: <Widget>[
                          Container(
                              width: double.infinity,
                              height: MediaQuery.of(context).size.height*0.4,
                              margin: EdgeInsets.only(bottom: 30.0, top: 60.0),
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: ExactAssetImage('assets/onboarding_bg.png'),
                                  fit: BoxFit.contain,
                                ),
                              ),
                              child: Image.asset("assets/onboarding2.png", fit: BoxFit.contain,)
                          ),
                          Container(
                            child: Text(
                              "Add your emergency contacts and invite them to use the app.",
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 20.0, color: Color(0x70373a3c)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        children: <Widget>[
                          Container(
                              width: double.infinity,
                              height: MediaQuery.of(context).size.height*0.4,
                              margin: EdgeInsets.only(bottom: 30.0, top: 60.0),
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: ExactAssetImage('assets/onboarding_bg.png'),
                                  fit: BoxFit.contain,
                                ),
                              ),
                              child: Image.asset("assets/onboarding3.png", fit: BoxFit.contain,)
                          ),
                          Container(
                            child: Text(
                              "Set your alert preferences",
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 20.0, color: Color(0x70373a3c)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        children: <Widget>[
                          Container(
                              width: double.infinity,
                              height: MediaQuery.of(context).size.height*0.4,
                              margin: EdgeInsets.only(bottom: 30.0, top: 60.0),
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: ExactAssetImage('assets/onboarding_bg.png'),
                                  fit: BoxFit.contain,
                                ),
                              ),
                              child: Image.asset("assets/onboarding4.png", fit: BoxFit.contain,)
                          ),
                          Container(
                            child: Text(
                              "Export and print your infomation or fill in you Medi-Wallet card found in your packing",
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 20.0, color: Color(0x70373a3c)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  onPageChanged: (int index){
                    setState(() {
                      currentPage = index;
                    });
                  },
                ),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 50.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 5.0),
                      width: 20.0,
                      height: 20.0,
                      decoration: currentPage == 0? BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.red,
                      ):BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.red, width: 2.0)
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 5.0),
                      width: 20.0,
                      height: 20.0,
                      decoration: currentPage == 1? BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.red,
                      ):BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.red, width: 2.0)
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 5.0),
                      width: 20.0,
                      height: 20.0,
                      decoration: currentPage == 2? BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.red,
                      ):BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.red, width: 2.0)
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 5.0),
                      width: 20.0,
                      height: 20.0,
                      decoration: currentPage == 3? BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.red,
                      ):BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.red, width: 2.0)
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 40.0),
                child: RawMaterialButton(
                  onPressed: () {
                    if(authBloc.user.firstName == null){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Createprofile(isEditMode: false,)));
                    }else{
                      Navigator.push(context, MaterialPageRoute(builder: (context) => StartPage()));
                    }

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
              )
            ],
          ),
        ),
      ),
    );
  }
}
