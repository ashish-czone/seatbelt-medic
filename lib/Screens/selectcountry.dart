import 'package:alert_app/resources/UserProvider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'splashscreen.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:alert_app/models/User.dart';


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

  Future updateCountry(String country) async {



      this.setState((){
        _requestState = RequestState.WAITING;
      });

      var response = await UserProvider.updateCountry(country);
      if (response["error"] == null) {
        this.setState(() {
          _requestState = RequestState.SUCCESS;
        });
        Navigator.push(context, MaterialPageRoute(
            builder: (context) => SplashScreen()));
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
                    onPressed:  _requestState == RequestState.WAITING? null : () async{
                      this.updateCountry("North America");
                      //Navigator.push(context, MaterialPageRoute(builder: (context) => SplashScreen()));
                    },
                    child: Container(
                      width: 180.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.0),
                        color: Colors.white,
                      ),
                      padding: EdgeInsets.symmetric(vertical: 15.0,),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            "North America",
                            style: TextStyle(color: Color(0xffEB3939), fontSize: 20.0),
                          ),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 5.0),),
                          _requestState == RequestState.WAITING ?
                          Container(
                            width: 15.0,
                            height: 15.0,
                            child: CircularProgressIndicator(
                              backgroundColor: Colors.red,
                              strokeWidth: 2.0,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          ) :
                          Container()
                        ],
                      ),

                    ),
                  ),
                  Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                  RawMaterialButton(
                    onPressed: _requestState == RequestState.WAITING? null : () async{
                      this.updateCountry("South Africa");
                      //Navigator.push(context, MaterialPageRoute(builder: (context) => SplashScreen()));
                    },
                    child: Container(
                      width: 180.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.0),
                        color: Colors.white,
                      ),
                      padding: EdgeInsets.symmetric(vertical: 15.0,),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            "South Africa",
                            style: TextStyle(color: Color(0xffEB3939), fontSize: 20.0),
                          ),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 5.0),),
                          _requestState == RequestState.WAITING ?
                          Container(
                            width: 15.0,
                            height: 15.0,
                            child: CircularProgressIndicator(
                              backgroundColor: Colors.red,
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
          ],
        ),
      ),
    );
  }
}
