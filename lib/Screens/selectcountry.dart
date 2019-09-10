import 'package:flutter/material.dart';
import 'splashscreen.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:alert_app/models/User.dart';
import 'package:alert_app/resources/UserProvider.dart';
import 'package:fluttertoast/fluttertoast.dart';


enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}

class SelectCountry extends StatefulWidget {
  @override
  _SelectCountryState createState() => _SelectCountryState();
}

class _SelectCountryState extends State<SelectCountry > {

  RequestState _requestState;

  User user = User();

  void selectCountry(){
    _requestState == RequestState.WAITING ? null : () async {
        Map response = await UserProvider.updateProfile(user);
        if(response != null){
          if(response["error"] == null){
            //success
            Fluttertoast.showToast(
                msg: "Successfully registered",
                toastLength: Toast.LENGTH_SHORT,
                // ignore: unnecessary_statements
                gravity: ToastGravity.CENTER,
                timeInSecForIos: 1,
                backgroundColor: Colors.green,
                textColor: Colors.white,
                fontSize: 16.0
            );
            this.setState((){
              _requestState = RequestState.SUCCESS;
            });
            Navigator.push(context, MaterialPageRoute(builder: (context) => SplashScreen()));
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
    };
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
              child: SvgPicture.asset("assets/location_icon.svg", fit: BoxFit.cover,)
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 50.0),
              margin: EdgeInsets.only(bottom: 25.0),
              child: Text(
                "Select your Country",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 40.0, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              child: Column(
                children: <Widget>[
                  RawMaterialButton(
                    onPressed: () {
                      selectCountry();
                    },
                    child: Container(
                      width: 150.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.0),
                        color: Colors.white,
                      ),
                      padding: EdgeInsets.symmetric(vertical: 15.0,),
                      child: Text(
                        "North America",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Color(0xffEB3939), fontSize: 20.0),
                      ),
                    ),
                  ),
                  Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                  RawMaterialButton(
                    onPressed: () {
                      selectCountry();
                    },
                    child: Container(
                      width: 150.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.0),
                        color: Colors.white,
                      ),
                      padding: EdgeInsets.symmetric(vertical: 15.0,),
                      child: Text(
                        "South Africa",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Color(0xffEB3939), fontSize: 20.0),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
