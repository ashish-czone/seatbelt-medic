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
                      Text("What is Prevention Impact Alert App?",
                        style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 5.0),),
                      Text("• Create your profile and add your emergency contacts\n• The app detects impact using the accelerometer on your smartphone, and sends out push notifications on impact, notifying your emergency contacts and pinpoints your location\n\nThe automatic impact detection feature will send out push notifications, including your GPS location to your selected emergency contacts.\n\nPrevention Seatbelt Medic App works in conjunction with the Prevention Seatbelt Medic (Medi-Wallet) which attaches to your motor vehicle seatbelt.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 15.0),),
                      Text("What is Prevention Seatbelt Medic?",
                        style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 5.0),),
                      Text("Prevention Seatbelt Medic is a unique Medi-Wallet that attaches to your motor vehicle seatbelt.\n\nThe Medi-Wallet includes 2 medical information cards. The user adds their information to the card manually.\n\nYour important medical data stored within the app can easily be exported into PDF format, which can be printed and inserted into your Prevention Seatbelt Medic.\n\nPrevention Seatbelt Medic is not an emergency service. Emergency services should always be contacted first in the event of an emergency.\n\nDid you know, medical treatment received within one hour, commonly known as the 'Golden Hour' is known to reduce serious injuries and fatalities? This unique Medi-Wallet acts as an immediate information resource to first responders at the scene of emergency by providing important medical data—even if the injured is unable to communicate with medical personnel.\n\nPrevention Magazine is the dominant leader in health and wellness, delivering expert advice and healthy-living tips, for over 65 years.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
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
