import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:alert_app/models/Alert.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share/share.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:alert_app/ui/Avatar.dart';


class AlertShare extends StatefulWidget {

  final String alertId;
  final Alert alert;

  AlertShare({this.alertId, this.alert});

  @override
  _AlertShareState createState() => _AlertShareState();
}

class _AlertShareState extends State<AlertShare> {

  bool isShowMoreEnabled = false;

  String age;

  void getAge(DateTime userDob){
    DateTime dob = userDob;
    Duration dur =  DateTime.now().difference(dob);
    String differenceInYears = (dur.inDays/365).floor().toString();
    this.setState((){
      age = differenceInYears;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getAge(widget.alert.user.dob);
  }

  launchURL(String url) async {

    if (await canLaunch(url)) {
      await launch(url);
    } else {
      Fluttertoast.showToast(msg: 'Could not launch $url');
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                            width: 75.0,
                            color: Color(0xff55B2BF),
                            child: Center(
                              child: SvgPicture.asset("assets/back_icon.svg"),
                            )),
                      ),
                      Expanded(
                          child: Container(
                        padding: EdgeInsets.all(10.0),
                        child: Text(
                          "CURRENT ALERT",
                          style: TextStyle(fontSize: 22.0, color: Colors.white),
                        ),
                      )),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.all(20.0),
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: <TextSpan>[
                        TextSpan(
                            text: 'Your friend ',
                            style: TextStyle(
                                color: Color(0xffF50E0E),
                                fontFamily: 'Helvetica',
                                fontSize: 18.0
                            )),
                        TextSpan(
                          text: widget.alert.user.firstName,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xffF50E0E),
                              fontFamily: 'Helvetica',
                              fontSize: 18.0),
                        ),
                        TextSpan(
                            text:
                            widget.alert.type == 'cancelled'?
                            ' has cancelled the alert!'
                            :' has activated an emergency alert and requires assistance!',
                            style: TextStyle(
                                color: Color(0xffF50E0E),
                                fontFamily: 'Helvetica',
                                fontSize: 18.0)),
                      ],
                    ),
                  ),
                ),
                Stack(
                  overflow: Overflow.visible,
                  children: <Widget>[
                    GestureDetector(
                      onTap: (){
                        /// Google Maps app on an iOS mobile device : "comgooglemaps://?q=<lat>,<lng>"
                        /// Google Maps app on Android : "geo:<lat>,<lng>?z=<zoom>"
                        /// You can also use "google.navigation:q=latitude,longitude"

                        //launchURL("google.navigation:q=${widget.alert.location["latitude"]},${widget.alert.location["longitude"]}");
                        launchURL("https://www.google.com/maps/search/?api=1&query=${widget.alert.location["lat"]},${widget.alert.location["long"]}");
                      },
                      child: Container(
                        width: double.infinity,
                        height: 200.0,
                        child: Image.network(
                              'https://maps.googleapis.com/maps/api/staticmap?'
                              'zoom=13&'
                              'size=600x300&'
                              'maptype=roadmap&'
                              'markers=color:blue'
                              '%7Clabel:S%7C'
                              '${widget.alert.location["lat"]},'
                              '${widget.alert.location["long"]}'
                              '&key=AIzaSyAQSwstt7bLrTd_-L-YPyaELQhR2X2qYN0',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
//                    Positioned(
//                      child: Container(
//                        margin: EdgeInsets.only(top: 50.0),
//                        child: Center(
//                          child: SvgPicture.asset('assets/location_pin.svg'),
//                        ),
//                      ),
//                    ),
                    Positioned(
                      top: 130.0,
                      left: 0.0,
                      right: 0.0,
                      child: Container(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
//                            Container(
//                              height: 140.0,
//                              width: 140.0,
//                              decoration: BoxDecoration(
//                                border: Border.all(color: Colors.white, width: 3.0),
//                                shape: BoxShape.circle,
//                                color: Color(0xffd80000),
//                                image: DecorationImage(
//                                  image: NetworkImage(Config.apiUrl+widget.alert.user.avatar),
//                                  fit: BoxFit.cover,
//                                ),
//                              ),
//                            ),
                            Avatar(url: widget.alert.user?.avatar,),
                            Container(
                              margin: EdgeInsets.only(left: 15.0),
                              child: Column(
                                children: <Widget>[
                                  Container(
                                    margin: EdgeInsets.only(top: 25.0),
                                    child: RawMaterialButton(
                                      onPressed: () {
                                        launchURL('tel:${widget.alert.user.mobileNumber}');
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(4.0),
                                          color: Color(0xffD82B2B),
                                          border: Border.all(),
                                        ),
                                        padding: EdgeInsets.symmetric(
                                            vertical: 15.0, horizontal: 30.0),
                                        child: Text(
                                          "Call Now",
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 24.0),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(vertical: 4.0),
                                  ),
                                  Container(
                                    child: Text(
                                      widget.alert.user.mobileNumber,
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 18.0),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  margin: EdgeInsets.only(top: 70.0, left: 25.0, right: 25.0),
                  padding: EdgeInsets.symmetric(vertical: 20.0),
                  child: Column(
                    children: <Widget>[
                      Container(
                        margin: EdgeInsets.only(top: 18.0, bottom: 5.0),
                        child: Text(
                          "${widget.alert.user.firstName} ${(widget.alert.user.surName ?? "")}",
                          style: TextStyle(fontSize: 29.0, color: Colors.black54, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        child: Text(
                          "Activated "+DateFormat.yMEd().add_jms().format(widget.alert.createdAt),
                          style: TextStyle(fontSize: 18.0, color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    launchURL("https://www.google.com/maps/search/?api=1&query=${widget.alert.location["lat"]},${widget.alert.location["long"]}");
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 20.0),
                    padding:
                    EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
                    decoration: BoxDecoration(
                      color: Color(0xff55b2bf),
                      borderRadius: BorderRadius.all(Radius.circular(4.0)),
                    ),
                    child: Row(
                      children: <Widget>[
                        SvgPicture.asset('assets/location_icon.svg'),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(left: 20.0),
                            child: Text(
                              "Latitude: ${widget.alert.location["lat"]}, Longitude: ${widget.alert.location["long"]}",
                              style:
                              TextStyle(fontSize: 16.0, color: Colors.white),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                isShowMoreEnabled ? Container(): Container(
                  margin: EdgeInsets.all(20.0),
                  child: RawMaterialButton(
                    onPressed: () {
                      this.setState((){
                        this.isShowMoreEnabled = true;
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(4.0)),
                        border: Border.all(color: Color(0xb3000000)),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: 15.0,
                      ),
                      child: Text(
                        "Read More",
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(color: Color(0xff373A3C), fontSize: 24.0),
                      ),
                    ),
                  ),
                ),
                isShowMoreEnabled
                    ? Container(
                  margin: EdgeInsets.symmetric(vertical: 30.0),
                  padding: EdgeInsets.symmetric(horizontal: 35.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text("Vital Medical Information",
                        style: TextStyle(
                            fontSize: 18.0,
                            color: Color(0xffD82B2B),
                            fontWeight: FontWeight.bold
                        ),
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 5.0),),
                      Container(
                        child: Row(
                          children: <Widget>[
                            Text("Name:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.alert.user.firstName ?? "", style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Surname:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.alert.user.surName ?? "", style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Age:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
//                        widget.alert.user.dob.toIso8601String()
                            Text(age ?? "", style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Gender:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.alert.user.gender ?? "", style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Height:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.alert.user.height ?? "", style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Weight:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.alert.user.weight ?? "", style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("ID No:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.alert.user.identityNumber ?? "", style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Medical Aid:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.alert.user.medicalAidName ?? "", style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Med Aid No:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.alert.user.identityNumber ?? "", style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Wrap(
                          children: <Widget>[
                            Text("Allergies:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.alert.user.allergies == null ? '' :widget.alert.user.allergies.join(", "), style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),



                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Wrap(
                          children: <Widget>[
                            Text("Medical Conditions:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.alert.user.medicalConditions == null ? '' :widget.alert.user.medicalConditions.join(", "), style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Wrap(
                          children: <Widget>[
                            Text("Medication:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.alert.user.medications == null ? '' : widget.alert.user.medications.join(", "), style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(top: 20.0),
                        child: RawMaterialButton(
                          onPressed: () {
                            Share.share(
                                    "First Name: ${widget.alert.user.firstName}\n"+
                                    "Surname: ${widget.alert.user.surName}\n"+
                                    "Age: ${age}\n"+
                                    "Gender: ${widget.alert.user.gender}\n"+
                                    "Height: ${(widget.alert.user.height ?? "")}\n"+
                                    "Weight: ${(widget.alert.user.weight ?? "")}\n"+
                                    //"Social Security/Passport No: ${widget.alert.user.identityNumber}\n"+
                                      (widget.alert.user.hasHealthInsurance == "Yes"?"Medical Aid Name : ${widget.alert.user.medicalAidName}\n": "")+
                                      (widget.alert.user.hasHealthInsurance == "Yes"?"Medical Aid Number : ${widget.alert.user.medicalAidNumber}\n": "")+
                                    "Allergies: ${widget.alert.user.allergies.join(", ")}\n"+
                                    "Medical Conditions: ${widget.alert.user.medicalConditions.join(", ")}\n"+
                                    "Medication: ${widget.alert.user.medications.join(", ")}\n"
                            );
                          },
                          child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4.0),
                                  color: Colors.white,
                                  border: Border.all(color: Color(0xb3000000))
                              ),
                              padding: EdgeInsets.symmetric(
                                  vertical: 15.0, horizontal: 15.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  Icon(Icons.content_copy),
                                  Padding(padding: EdgeInsets.symmetric(horizontal: 4.0),),
                                  Text(
                                    "Share",
                                    textAlign: TextAlign.center,
                                    style:
                                    TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                                  ),
                                ],
                              )
                          ),
                        ),
                      ),
                    ],
                  ),
                )
                    : Container(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
