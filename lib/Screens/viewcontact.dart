import 'package:alert_app/Screens/emergencycontact.dart';
import 'package:alert_app/resources/ContactProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:alert_app/models/Invite.dart';
import 'package:alert_app/ui/Avatar.dart';
import 'package:alert_app/models/User.dart';
import 'package:fluttertoast/fluttertoast.dart';


enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}

class ViewContact extends StatefulWidget {

  final User user;
  final Invite invite;

  ViewContact({this.user, this.invite});

  @override
  _ViewContactState createState() => _ViewContactState();
}

class _ViewContactState extends State<ViewContact > {


  final key = new GlobalKey<ScaffoldState>();

  RequestState _requestState;

  String dropdownValue = '5 Seconds';


  String getAge(DateTime userDob){
    DateTime dob = userDob;
    Duration dur =  DateTime.now().difference(dob);
    String differenceInYears = (dur.inDays/365).floor().toString();
    return differenceInYears;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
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
                      Avatar(
                        url: widget.user != null ? widget.user.avatar: null,
                        width: 120.0,
                        height: 120.0,
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                      Text(widget.user.firstName, style: TextStyle(fontSize: 30.0, color: Color(0xb3000000), fontWeight: FontWeight.bold),)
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
                            Text("First Name: ", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.user.firstName, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Surname: ", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text((widget.user.surName ?? ""), style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Age: ", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(getAge(widget.user.dob), style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Gender: ", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.user.gender, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Height: ", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.user.height == null? "": widget.user.height, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Weight: ", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.user.weight == null? "": widget.user.weight, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("ID No: ", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.user.identityNumber == null? "": widget.user.identityNumber, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Medical Aid: ", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.user.medicalAidName == null ? "": widget.user.medicalAidName, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Row(
                          children: <Widget>[
                            Text("Med Aid No: ", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.user.identityNumber == null ? "": widget.user.identityNumber, style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Wrap(
                          children: <Widget>[
                            Text("Allergies: ", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.user.allergies == null ? '' :widget.user.allergies.join(", "), style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),



                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Wrap(
                          children: <Widget>[
                            Text("Medical Conditions: ", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.user.medicalConditions == null ? '' :widget.user.medicalConditions.join(", "), style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5.0),
                        child: Wrap(
                          children: <Widget>[
                            Text("Medication: ", style: TextStyle(fontSize: 16.0, color: Color(0xb3000000)),),
                            Text(widget.user.medications == null ? '' : widget.user.medications.join(", "), style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.bold),)
                          ],
                        ),
                      ),
                      Container(
                        child: Row(
                          children: <Widget>[
                            Container(
                              padding: EdgeInsets.only(top: 20.0),
                              child: RawMaterialButton(
                                onPressed: () {
                                  Clipboard.setData(new ClipboardData(text:
                                  "First Name: ${widget.user.firstName}\n"+
                                      "Surname: ${widget.user.surName}\n"+
                                      "Age: ${getAge(widget.user.dob)}\n"+
                                      "Gender: ${widget.user.gender}\n"+
                                      "Height: ${widget.user.height}\n"+
                                      "Weight: ${widget.user.weight}\n"+
                                      "Id No: ${widget.user.identityNumber}\n"+
                                    (widget.user.hasHealthInsurance == "Yes"?"Health Insurance Name : ${widget.user.medicalAidName}\n": "")+
                                      (widget.user.hasHealthInsurance == "Yes"?"Health Insurance Number : ${widget.user.medicalAidNumber}\n": "")+
//                                      "Medical Aid: ${widget.user.medicalAidName}\n"
//                                      "Medical Aid No: ${widget.user.identityNumber}\n"
                                      "Allergies: ${widget.user.allergies.join(", ")}\n"+
                                      "Medical Conditions: ${widget.user.medicalConditions.join(", ")}\n"+
                                      "Medication: ${widget.user.medications.join(", ")}\n"
                                  ));

                                  Fluttertoast.showToast(msg: "Copied to Clipboard");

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
                                        Icon(Icons.content_copy, color: Color(0xb3373a3c),size: 20.0,),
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
                            Padding(padding: EdgeInsets.symmetric(horizontal: 10.0),),
                            Container(
                              padding: EdgeInsets.only(top: 20.0),
                              child: RawMaterialButton(
                                onPressed: _requestState == RequestState.WAITING? null : () async {
                                    this.setState((){
                                      _requestState = RequestState.WAITING;
                                    });
                                    Map<String, dynamic> response = await ContactProvider.deleteContact(widget.invite.id);

                                    if(response != null){
                                      if(response["error"] == null){
                                        //success
                                        Fluttertoast.showToast(
                                            msg: "Contact has been deleted",
                                            toastLength: Toast.LENGTH_SHORT,
                                            gravity: ToastGravity.CENTER,
                                            timeInSecForIos: 1,
                                            backgroundColor: Colors.green,
                                            textColor: Colors.white,
                                            fontSize: 16.0
                                        );
                                        this.setState((){
                                          _requestState = RequestState.SUCCESS;
                                        });
                                        Navigator.push(context, MaterialPageRoute(builder: (context) => EmergencyContact()));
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
                                        Icon(Icons.delete_outline, color: Color(0xb3373a3c), size: 24.0,),
                                        Padding(padding: EdgeInsets.symmetric(horizontal: 4.0),),
                                        Text(
                                          "Delete",
                                          textAlign: TextAlign.center,
                                          style:
                                          TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                                        ),
                                        _requestState == RequestState.WAITING ?
                                        Container(
                                          width: 15.0,
                                          height: 15.0,
                                          margin: EdgeInsets.only(left: 10.0),
                                          child: CircularProgressIndicator(
                                            backgroundColor: Colors.red,
                                            strokeWidth: 2.0,
                                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                          ),
                                        ) :
                                        Container()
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
