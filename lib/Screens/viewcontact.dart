import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:alert_app/models/Invite.dart';
import 'package:alert_app/ui/Avatar.dart';


class ViewContact extends StatefulWidget {

  final Invite invite;

  ViewContact({this.invite});

  @override
  _ViewContactState createState() => _ViewContactState();
}

class _ViewContactState extends State<ViewContact > {
  
  String dropdownValue = '5 Seconds';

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
    getAge(widget.invite.user.dob);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.only(bottom: 50.0),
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
                            child: Text("VIEW CONTACT", style: TextStyle(fontSize: 22.0, color: Colors.white, fontWeight: FontWeight.bold),),
                          )
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 30.0),
                  child: Column(
                    children: <Widget>[
//                      Container(
//                          width: 120.0,
//                          height: 120.0,
//                          decoration: BoxDecoration(
//                            shape: BoxShape.circle,
//                            image: DecorationImage(
//                              image: AssetImage("assets/sally.png"),
//                              fit: BoxFit.cover,
//                            ),
//                          ),
//                          child: null
//                      ),
                      Avatar(url: widget.invite.contact?.avatar, width: 120.0, height: 120.0,),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                      Text(widget.invite.firstName, style: TextStyle(fontSize: 30.0, color: Color(0xb3000000), fontWeight: FontWeight.bold),)
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 30.0),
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
                            Text(widget.invite.firstName, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Surname:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.invite.surName, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Age:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(age, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Gender:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.invite.user.gender, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Height:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.invite.user.height, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Weight:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.invite.user.weight, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("ID No:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.invite.user.identityNumber, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Medical Aid:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.invite.user.medicalAidName, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Med Aid No:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.invite.user.identityNumber, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Allergies:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.invite.user.allergies == null ? '' :widget.invite.user.allergies.join(", "), style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),



                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Medical Condition:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.invite.user.medicalConditions == null ? '' :widget.invite.user.medicalConditions.join(", "), style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Medicine:", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.invite.user.medications == null ? '' : widget.invite.user.medications.join(", "), style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(top: 20.0),
                        child: RawMaterialButton(
                          onPressed: () { },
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
                                  "Copy",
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
