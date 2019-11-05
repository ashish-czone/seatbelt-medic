import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AboutSeatbeltMedic extends StatefulWidget {
  @override
  _AboutSeatbeltMedicState createState() => _AboutSeatbeltMedicState();
}

class _AboutSeatbeltMedicState extends State<AboutSeatbeltMedic > {

  launchURL(String url) async {
    const url = 'https://www.facebook.com/SeatbeltMedic/';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      Fluttertoast.showToast(msg: 'Could not launch $url');
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            child: Column(
              children: <Widget>[
                Container(
                  height: 100.0,
                  color: Colors.red,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      GestureDetector(
                        onTap: (){
                          Navigator.pop(context);
                        },
                        child: Container(
                            width: 75.0,
                            color: Color(0xff55B2BF),
                            child: Center(
                              child: SvgPicture.asset("assets/back_icon.svg"),
                            )
                        ),
                      ),
                      Expanded(
                          child: Container(
                            padding: EdgeInsets.all(10.0),
                            child: Text("ABOUT", style: TextStyle(fontSize: 22.0, color: Colors.white, fontWeight: FontWeight.bold),),
                          )
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text("What is Prevention Seatbelt Medic?",
                        style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 5.0),),
                      Text("Prevention Seatbelt Medic is a unique Medi-Wallet which acts as an information resource for first responders when they deal with emergencies.\n\nThe Medi-Wallet allows people to save their important medical data in a format that is easily accessible if they are ever in an emergency and unable to communicate with first responders.\n\nPrevention Seatbelt Medic includes 2 medical information cards for you to complete manually in your Medi-Wallet pack or you can export a pdf using this app which will automatically be filled with your medical information. Once exported you can print the pdf and insert it into your Medi-Wallet.\n\nPrevention Seatbelt Medic is not an emergency service and emergency services should always be called first in case of an emergency.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 15.0),),
                      Container(
                        child: RawMaterialButton(
                          onPressed: () {
                            launchURL('https://www.facebook.com/SeatbeltMedic/');
                          },
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                                color: Colors.white,
                                border: Border.all(color: Color(0xb3000000))
                            ),
                            padding: EdgeInsets.symmetric(
                                vertical: 15.0),
                            child: Text(
                              "Follow on Facebook",
                              textAlign: TextAlign.center,
                              style:
                              TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

