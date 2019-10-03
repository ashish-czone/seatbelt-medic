import 'package:alert_app/resources/ContactProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:alert_app/models/Invite.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'emergencycontact.dart';
import 'package:alert_app/models/User.dart';
import 'package:alert_app/bloc/AuthBloc.dart';

enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}

class InviteContact extends StatefulWidget {
  @override
  _InviteContactState createState() => _InviteContactState();
}

class _InviteContactState extends State<InviteContact > {

  RequestState _requestState;

  Map<String, String> relationshipOptions;

  Invite invite = Invite();
  User user;
  String relationship = 'Select Option';



  GlobalKey<FormState> _formKey = GlobalKey();

  TextEditingController _firstNameController = TextEditingController();
  TextEditingController _surNameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _mobileNumberController = TextEditingController();


  @override
  void initState() {
    super.initState();
    user = authBloc.user;

    relationshipOptions = {
      "Select Option" : "",
      "Brother": "Brother",
      "Sister": "Sister",
      "Mother": "Mother",
      "Father": "Father",
      "Daughter": "Daughter",
      "Son": "Son",
      "Grandmother": "Grandmother",
      "Grandfather": "Grandfather",
      "Grandson": "Grandson",
      "Granddaughter": "Granddaughter",
      "Friend": "Friend",
      "Niece" : "Niece",
      "Nephew" : "Nephew",
      "Other" : "Other"
    };
  }

  String validateEmail(String value) {
    if(value == ""){
      return 'Please enter Email Address';
    }
    Pattern pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    RegExp regex = RegExp(pattern);
    if (!regex.hasMatch(value))
      return 'Enter valid Email Address';
    else
      return null;
  }

  final surName = FocusNode();
  final email = FocusNode();
  final phone = FocusNode();
  final mobile = FocusNode();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomPadding: false,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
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
                              child: Text("INVITE CONTACT", style: TextStyle(fontSize: 22.0, color: Colors.white, fontWeight: FontWeight.bold),),
                            )
                        ),
                      ],
                    ),
                  ),
                  Container(

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          padding:
                          EdgeInsets.only(top: 30.0, left: 25.0, bottom: 15.0),
                          child: Text(
                            "Invite Emergency Contact",
                            style: TextStyle(
                                fontSize: 20.0,
                                color: Color(0xffD30000),
                                fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                        Divider(
                          color: Color(0xffdadada),
                        ),
                        Container(
                          padding: EdgeInsets.all(25.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Container(
                                      padding: EdgeInsets.only(bottom: 10.0),
                                      child: Text(
                                        "First Name",
                                        style: TextStyle(
                                            color: Color(0xb3373a3c),
                                            fontSize: 16.0),
                                      ),
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(bottom: 10.0),
                                      child: TextFormField(
                                        autofocus: true,
                                        textCapitalization: TextCapitalization.words,
                                        textInputAction: TextInputAction.next,
                                        maxLength: 35,
                                        onFieldSubmitted: (v){
                                          FocusScope.of(context).requestFocus(surName);
                                        },
                                        controller: _firstNameController,
                                        validator: (value) {
                                          if (value == "") {
                                            return "Please enter First Name";
                                          }
                                          return null;
                                        },
                                        decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Color(0xfff6f6f6),
                                          contentPadding: EdgeInsets.all(15.0),
                                          hintText: 'Enter Firstname',
                                          hintStyle: TextStyle(
                                            color: Color(0xff999999),
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(4.0),
                                            ),
                                          ),
                                          counterText: ""
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Container(
                                      padding: EdgeInsets.only(bottom: 10.0),
                                      child: Text(
                                        "Surname",
                                        style: TextStyle(
                                            color: Color(0xb3373a3c),
                                            fontSize: 16.0),
                                      ),
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(bottom: 10.0),
                                      child: TextFormField(
                                        textCapitalization: TextCapitalization.words,
                                        textInputAction: TextInputAction.next,
                                        maxLength: 35,
                                        onFieldSubmitted: (v){
                                          FocusScope.of(context).requestFocus(email);
                                        },
                                        focusNode: surName,
                                        controller: _surNameController,
                                        validator: (value) {
                                          if (value == "") {
                                            return "Please enter SurName";
                                          }
                                          return null;
                                        },
                                        decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Color(0xfff6f6f6),
                                          contentPadding:
                                          EdgeInsets.all(15.0),
                                          hintText: 'Enter Surname',
                                          hintStyle: TextStyle(
                                            color: Color(0xff999999),
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(4.0),
                                            ),
                                          ),
                                          counterText: ""
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Container(
                                      padding: EdgeInsets.only(bottom: 10.0),
                                      child: Text(
                                        "Email Address",
                                        style: TextStyle(
                                            color: Color(0xb3373a3c),
                                            fontSize: 16.0),
                                      ),
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(bottom: 10.0),
                                      child: TextFormField(
                                        textInputAction: TextInputAction.next,
                                        onFieldSubmitted: (v){
                                          FocusScope.of(context).requestFocus(phone);
                                        },
                                        focusNode: email,
                                        keyboardType: TextInputType.emailAddress,
                                        validator: validateEmail,
                                        controller: _emailController,
                                        decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Color(0xfff6f6f6),
                                          contentPadding:
                                          EdgeInsets.all(15.0),
                                          hintText: 'Enter Email Address',
                                          hintStyle: TextStyle(
                                            color: Color(0xff999999),
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(4.0),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Container(
                                      padding: EdgeInsets.only(bottom: 10.0),
                                      child: Text(
                                        "Mobile Number",
                                        style: TextStyle(
                                            color: Color(0xb3373a3c),
                                            fontSize: 16.0),
                                      ),
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(bottom: 10.0),
                                      child: TextFormField(
                                        maxLength: 10,
                                        textInputAction: TextInputAction.next,
                                        focusNode: phone,
                                        keyboardType: TextInputType.phone,
                                        controller: _mobileNumberController,
                                        validator: (value) {
                                          if (value == "") {
                                            return "Please enter Mobile Number";
                                          }
                                          return null;
                                        },
                                        decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Color(0xfff6f6f6),
                                          contentPadding:
                                          EdgeInsets.all(15.0),
                                          hintText: 'Enter Mobile Number',
                                          hintStyle: TextStyle(
                                            color: Color(0xff999999),
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(4.0),
                                            ),
                                          ),
                                          counterText: ""
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Container(
                                      padding: EdgeInsets.only(bottom: 10.0),
                                      child: Text(
                                        "Relationship",
                                        style: TextStyle(
                                            color: Color(0xb3373a3c),
                                            fontSize: 16.0),
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      margin: EdgeInsets.only(bottom: 10.0),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 15.0),
                                      decoration: BoxDecoration(
                                        borderRadius:
                                        BorderRadius.circular(4.0),
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          stops: [0.0, 1.0],
                                          colors: [
                                            Color(0xffffffff),
                                            Color(0xffc9c9c9),
                                          ],
                                        ),
                                      ),
                                      child: DropdownButtonHideUnderline(
                                          child: DropdownButton<String>(
                                            isExpanded: false,
                                            value: relationship,
                                            onChanged: (String newValue) {
                                              setState(() {
                                                relationship = newValue;
                                              });
                                            },
                                            items: relationshipOptions.keys.map<DropdownMenuItem<String>>(
                                                    (String value) {
                                                  return DropdownMenuItem<String>(
                                                    value: value,
                                                    child: Text(value),
                                                  );
                                                }).toList(),
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.only(top: 20.0),
                                child: RawMaterialButton(
                                  onPressed: _requestState == RequestState.WAITING? null: () async {
                                    if(_formKey.currentState.validate()){
                                      invite.firstName = _firstNameController.text;
                                      invite.surName = _surNameController.text;
                                      invite.email = _emailController.text;
                                      invite.mobileNumber = _mobileNumberController.text;
                                      invite.relationShip = relationship;
                                      invite.userId = user.id;
                                      this.setState((){
                                        _requestState = RequestState.WAITING;
                                      });
                                      Map response = await ContactProvider.invite(invite);



                                      if(response != null){

                                        if(response["success"] == true){
                                          Fluttertoast.showToast(
                                              msg: "You have already invite this person",
                                              toastLength: Toast.LENGTH_SHORT,
                                              gravity: ToastGravity.CENTER,
                                              timeInSecForIos: 1,
                                              backgroundColor: Colors.yellowAccent,
                                              textColor: Colors.black54,
                                              fontSize: 16.0
                                          );
                                          this.setState((){
                                            _requestState = RequestState.ERROR;
                                          });
                                        } else {
                                          if(response["error"] == null){
                                            //success
                                            Fluttertoast.showToast(
                                                msg: "Successfully saved",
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
                                        }


                                      }else{
                                        this.setState((){
                                          _requestState = RequestState.ERROR;
                                        });
                                      }

                                    }
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(4.0),
                                        color: Colors.white,
                                        border: Border.all(color: Color(0xb3000000))
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      vertical: 15.0,),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        Text(
                                          "Send Invite",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              color: Color(0xb3373a3c), fontSize: 20.0),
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
                                        )
                                            : Container()
                                      ],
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
