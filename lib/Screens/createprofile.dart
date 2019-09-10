import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'startpage.dart';
import 'home.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:share/share.dart';
import 'package:alert_app/models/User.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:alert_app/resources/UserProvider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:datetime_picker_formfield/datetime_picker_formfield.dart';
import 'dart:convert';
import 'package:alert_app/bloc/AuthBloc.dart';

enum RequestState{
  WAITING,
  SUCCESS,
  ERROR
}

class BasicDateField extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final format = DateFormat("yyyy-MM-dd");
    return Container(
        child: DateTimeField(
        format: format,
        onShowPicker: (context, currentValue) {
          return showDatePicker(
              context: context,
              firstDate: DateTime(1900),
              initialDate: currentValue ?? DateTime.now(),
              lastDate: DateTime(2100));
        },
      )
    );
  }
}

class Createprofile extends StatefulWidget {
  @override
  _CreateprofileState createState() => _CreateprofileState();
}

class _CreateprofileState extends State<Createprofile> {

  final format = DateFormat("yyyy-MM-dd");
  DateTime profileDob = DateTime.now();
  File _image;

  RequestState _requestState;

  Future getImage() async {
    var imageFromCamera = await ImagePicker.pickImage(source: ImageSource.camera);
    setState(() {
      _image = imageFromCamera;
    });
  }

  Future getImageFromGallery() async {
    var imageFromGallery = await ImagePicker.pickImage(source: ImageSource.gallery);
    setState(() {
      _image = imageFromGallery;
    });
  }

  String gender = 'Select Option';
  String height = 'Select Option';
  String weight = 'Select Option';
  String bloodType = 'Select Option';
  String isOrganDonor = 'Select Option';
  String hasHealthInsurance = 'Select Option';
  String diabetes = 'Select Option';

  User user = User();
  GlobalKey<FormState> _formKey = GlobalKey();

  TextEditingController _firstNameController = TextEditingController();
  TextEditingController _surNameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _mobileNumberController = TextEditingController();
  TextEditingController _identityNumberController = TextEditingController();
  TextEditingController _religionController = TextEditingController();
  TextEditingController _medicalAidNameController = TextEditingController();
  TextEditingController _medicalAidNumberController = TextEditingController();
  TextEditingController _additionalInfoController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    authBloc.user.profileAdded == null ?
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.only(top: 50.0, bottom: 10.0, left: 10.0),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          stops: [0.31, 0.67],
                          colors: [
                            Color(0xffdb2d2d),
                            Color(0xfff04444),
                          ],
                        ),
                      ),
                      child: Text(
                        "CREATE PROFILE",
                        style: TextStyle(color: Colors.white, fontSize: 22.0, fontWeight: FontWeight.bold),
                      ),
                    ) :
                    Container(
                      height: 100.0,
                      color: Colors.red,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: <Widget>[
                          GestureDetector(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => Home()));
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
                                child: Text("PROFILE",
                                  style: TextStyle(fontSize: 22.0, color: Colors.white, fontWeight: FontWeight.bold),),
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
                              "Your Details",
                              style: TextStyle(
                                fontSize: 24.0,
                                color: Color(0xb3373a3c),
                              ),
                            ),
                          ),
                          Divider(
                            color: Color(0xffdadada),
                          ),
                          Container(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  padding: EdgeInsets.only(top: 25.0, left: 25.0, right: 25.0),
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
                                                "First Name * (max 35 chars)",
                                                style: TextStyle(
                                                    color: Color(0xb3373a3c),
                                                    fontSize: 16.0),
                                              ),
                                            ),
                                            Container(
                                              margin: EdgeInsets.only(bottom: 10.0),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(4.0),
                                              ),
                                              child: TextFormField(
                                                validator: (value){
                                                  if(value == ""){
                                                    return "Please enter First Name";
                                                  }
                                                  return null;
                                                },
                                                controller: _firstNameController,
                                                decoration: InputDecoration(
                                                  filled: true,
                                                  fillColor: Color(0xfff6f6f6),
                                                  contentPadding:
                                                      EdgeInsets.all(15.0),
                                                  hintText: 'Enter Firstname',
                                                  hintStyle: TextStyle(
                                                    color: Color(0xff999999),
                                                  ),
                                                  border: InputBorder.none,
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
                                                "Surname * (max 35 chars)",
                                                style: TextStyle(
                                                    color: Color(0xb3373a3c),
                                                    fontSize: 16.0),
                                              ),
                                            ),
                                            Container(
                                              margin: EdgeInsets.only(bottom: 10.0),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(4.0),
                                              ),
                                              child: TextFormField(
                                                validator: (value){
                                                  if(value == ""){
                                                    return "Please enter Surname";
                                                  }
                                                  return null;
                                                },
                                                controller: _surNameController,
                                                decoration: InputDecoration(
                                                  filled: true,
                                                  fillColor: Color(0xfff6f6f6),
                                                  contentPadding:
                                                  EdgeInsets.all(15.0),
                                                  hintText: 'Enter Surname',
                                                  hintStyle: TextStyle(
                                                    color: Color(0xff999999),
                                                  ),
                                                  border: InputBorder.none,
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
                                                "Email Address *",
                                                style: TextStyle(
                                                    color: Color(0xb3373a3c),
                                                    fontSize: 16.0),
                                              ),
                                            ),
                                            Container(
                                              margin: EdgeInsets.only(bottom: 10.0),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(4.0),
                                              ),
                                              child: TextFormField(
                                                keyboardType: TextInputType.emailAddress,
                                                validator: (value){
                                                  if(value == ""){
                                                    return "Please enter Email Address";
                                                  }
                                                  return null;
                                                },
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
                                                  border: InputBorder.none,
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
                                                "Mobile Number *",
                                                style: TextStyle(
                                                    color: Color(0xb3373a3c),
                                                    fontSize: 16.0),
                                              ),
                                            ),
                                            Container(
                                              margin: EdgeInsets.only(bottom: 10.0),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(4.0),
                                              ),
                                              child: TextFormField(
                                                keyboardType: TextInputType.phone,
                                                validator: (value){
                                                  if(value == ""){
                                                    return "Please enter Mobile Number";
                                                  }
                                                  return null;
                                                },
                                                controller: _mobileNumberController,
                                                decoration: InputDecoration(
                                                  filled: true,
                                                  fillColor: Color(0xfff6f6f6),
                                                  contentPadding:
                                                  EdgeInsets.all(15.0),
                                                  hintText: 'Mobile Number',
                                                  hintStyle: TextStyle(
                                                    color: Color(0xff999999),
                                                  ),
                                                  border: InputBorder.none,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              padding: EdgeInsets.only(bottom: 10.0),
                                              child: Text(
                                                "Shared only with your emergency contacts",
                                                style: TextStyle(
                                                    color: Color(0xff818A91),
                                                    fontSize: 14.0),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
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
                              "Your Profile Image",
                              style: TextStyle(
                                fontSize: 24.0,
                                color: Color(0xb3373a3c),
                              ),
                            ),
                          ),
                          Divider(
                            color: Color(0xffdadada),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(vertical: 25.0),
                            child: Row(
                              children: <Widget>[
                                Container(
                                  width: MediaQuery.of(context).size.width / 2,
                                  child: Center(
                                    child: Container(
                                      width: 150.0,
                                      height: 150.0,
                                      decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                            stops: [0.41, 0.98],
                                            colors: [
                                              Color(0xffe60000),
                                              Color(0xffae2525),
                                            ],
                                          ),
                                          shape: BoxShape.circle,
                                      ),
                                      child: ClipOval(
                                        child: GestureDetector(
                                          onTap: (){
                                            getImage();
                                          },
                                            child: _image == null ? Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: <Widget>[
                                                Icon(Icons.add, color: Colors.white, size: 30.0),
                                                Padding(padding: EdgeInsets.symmetric(vertical: 4.0)),
                                                Text(
                                                  "Add Image",
                                                  style: TextStyle(
                                                      color: Colors.white, fontSize: 18.0),
                                                ),
                                              ],
                                            ) : Image.file(_image, fit: BoxFit.fill,),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width / 2,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Container(
                                        padding: EdgeInsets.only(bottom: 10.0),
                                        child: RawMaterialButton(
                                          onPressed: () {
                                            getImageFromGallery();
                                          },
                                          child: Container(
                                            width: 120.0,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(4.0),
                                                color: Colors.white,
                                                border: Border.all(
                                                    color: Color(0x70373a3c))),
                                            padding:
                                                EdgeInsets.symmetric(vertical: 15.0),
                                            child: Text(
                                              "Upload",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: Color(0x70373a3c),
                                                  fontSize: 20.0),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.only(bottom: 10.0),
                                        child: RawMaterialButton(
                                          onPressed: () {
                                            this.setState((){
                                              _image = null;
                                            });
                                          },
                                          child: Container(
                                            width: 120.0,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(4.0),
                                                color: Colors.white,
                                                border: Border.all(
                                                    color: Color(0x70373a3c))),
                                            padding:
                                                EdgeInsets.symmetric(vertical: 15.0),
                                            child: Text(
                                              "Clear",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: Color(0x70373a3c),
                                                  fontSize: 20.0),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        child: Text(
                                          "Please note we encourage you to use a real image of yourself",
                                          style: TextStyle(
                                              color: Color(0xff818A91),
                                              fontSize: 14.0),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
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
                              "Your Details",
                              style: TextStyle(
                                fontSize: 24.0,
                                color: Color(0xb3373a3c),
                              ),
                            ),
                          ),
                          Divider(
                            color: Color(0xffdadada),
                          ),
                          Container(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  padding: EdgeInsets.only(top: 25.0, left: 25.0, right: 25.0),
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
                                                "Date of Birth *",
                                                style: TextStyle(
                                                    color: Color(0xb3373a3c),
                                                    fontSize: 16.0),
                                              ),
                                            ),
                                            Container(
                                              margin: EdgeInsets.only(bottom: 10.0),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(4.0),
                                              ),
                                              child: DateTimeField(
                                                validator: (date) => date == null ? 'Please enter Date of Birth' : null,
                                                decoration: InputDecoration(
                                                  filled: true,
                                                  fillColor: Color(0xfff6f6f6),
                                                  contentPadding: EdgeInsets.all(15.0),
                                                  hintText: 'Enter Date of Birth',
                                                  hintStyle: TextStyle(
                                                    color: Color(0xff999999),
                                                  ),
                                                  border: InputBorder.none,
                                                ),
                                                format: format,
                                                onShowPicker: (context, currentValue) async {
                                                  final genderAndBirthDob = await showDatePicker(
                                                      context: context,
                                                      firstDate: DateTime(1900),
                                                      initialDate: currentValue ?? DateTime.now(),
                                                      lastDate: DateTime(2100));
                                                  this.setState((){
                                                    profileDob = genderAndBirthDob;
                                                  });
                                                  return genderAndBirthDob;
                                                },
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
                                                "Social Security/Passport Number *",
                                                style: TextStyle(
                                                    color: Color(0xb3373a3c),
                                                    fontSize: 16.0),
                                              ),
                                            ),
                                            Container(
                                              margin: EdgeInsets.only(bottom: 10.0),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(4.0),
                                              ),
                                              child: TextFormField(
                                                keyboardType: TextInputType.number,
                                                validator: (value){
                                                  if(value == ""){
                                                    return "Please enter Identity Number";
                                                  }
                                                  return null;
                                                },
                                                controller: _identityNumberController,
                                                decoration: InputDecoration(
                                                  filled: true,
                                                  fillColor: Color(0xfff6f6f6),
                                                  contentPadding: EdgeInsets.all(15.0),
                                                  hintText: 'Enter Identity Number',
                                                  hintStyle: TextStyle(
                                                    color: Color(0xff999999),
                                                  ),
                                                  border: InputBorder.none,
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
                                                "Gender *",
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
                                                hint: Text('DropdownButton Hint'),
                                                isExpanded: false,
                                                value: gender,
                                                onChanged: (String newValue) {
                                                  setState(() {
                                                    gender = newValue;
                                                  });
                                                },
                                                items: <String>['Select Option', 'Male', 'Female']
                                                    .map<DropdownMenuItem<String>>(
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
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Container(
                                              padding: EdgeInsets.only(bottom: 10.0),
                                              child: Text(
                                                "Height (cm/ft)",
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
                                                hint: Text('DropdownButton Hint'),
                                                isExpanded: false,
                                                value: height,
                                                onChanged: (String newValue) {
                                                  setState(() {
                                                    height = newValue;
                                                  });
                                                },
                                                items: <String>['Select Option', '160cm']
                                                    .map<DropdownMenuItem<String>>(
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
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Container(
                                              padding: EdgeInsets.only(bottom: 10.0),
                                              child: Text(
                                                "Weight (kg/lb)",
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
                                                hint: Text('DropdownButton Hint'),
                                                isExpanded: false,
                                                value: weight,
                                                onChanged: (String newValue) {
                                                  setState(() {
                                                    weight = newValue;
                                                  });
                                                },
                                                items: <String>['Select Option', '60kg', '70kg']
                                                    .map<DropdownMenuItem<String>>(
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
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Container(
                                              padding: EdgeInsets.only(bottom: 10.0),
                                              child: Text(
                                                "Blood Type",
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
                                                hint: Text('DropdownButton Hint'),
                                                isExpanded: false,
                                                value: bloodType,
                                                onChanged: (String newValue) {
                                                  setState(() {
                                                    bloodType = newValue;
                                                  });
                                                },
                                                items: <String>['Select Option', 'O+', 'AB+']
                                                    .map<DropdownMenuItem<String>>(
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
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Container(
                                                padding:
                                                    EdgeInsets.only(bottom: 10.0),
                                                child: Row(
                                                  children: <Widget>[
                                                    Icon(Icons.favorite),
                                                    Padding(
                                                        padding: EdgeInsets.symmetric(
                                                            horizontal: 5.0)),
                                                    Text(
                                                      "Are you an Organ Donor?",
                                                      style: TextStyle(
                                                          color: Color(0xb3373a3c),
                                                          fontSize: 16.0),
                                                    ),
                                                  ],
                                                )),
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
                                                hint: Text('DropdownButton Hint'),
                                                isExpanded: false,
                                                value: isOrganDonor,
                                                onChanged: (String newValue) {
                                                  setState(() {
                                                    isOrganDonor = newValue;
                                                  });
                                                },
                                                items: <String>['Select Option', 'Yes', 'No']
                                                    .map<DropdownMenuItem<String>>(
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
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Container(
                                              padding: EdgeInsets.only(bottom: 10.0),
                                              child: Text(
                                                "Religion (Optional)",
                                                style: TextStyle(
                                                    color: Color(0xb3373a3c),
                                                    fontSize: 16.0),
                                              ),
                                            ),
                                            Container(
                                              margin: EdgeInsets.only(bottom: 10.0),
                                              padding: EdgeInsets.all(5.0),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(4.0),
                                                color: Color(0xfff6f6f6),
                                              ),
                                              child: TextFormField(
                                                controller: _religionController,
                                                decoration: InputDecoration(
                                                  contentPadding:
                                                      EdgeInsets.all(10.0),
                                                  hintText: 'Enter Religion',
                                                  hintStyle: TextStyle(
                                                    color: Color(0xff999999),
                                                  ),
                                                  border: InputBorder.none,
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
                              "Medical Details",
                              style: TextStyle(
                                fontSize: 24.0,
                                color: Color(0xb3373a3c),
                              ),
                            ),
                          ),
                          Divider(
                            color: Color(0xffdadada),
                          ),
                          Container(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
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
                                                padding:
                                                    EdgeInsets.only(bottom: 10.0),
                                                child: Row(
                                                  children: <Widget>[
                                                    Icon(Icons.business_center),
                                                    Padding(
                                                        padding: EdgeInsets.symmetric(
                                                            horizontal: 5.0)),
                                                    Text(
                                                      "Do you have health insurance?",
                                                      style: TextStyle(
                                                          color: Color(0xb3373a3c),
                                                          fontSize: 16.0),
                                                    ),
                                                  ],
                                                )),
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
                                                hint: Text('DropdownButton Hint'),
                                                isExpanded: false,
                                                value: hasHealthInsurance,
                                                onChanged: (String newValue) {
                                                  setState(() {
                                                    hasHealthInsurance = newValue;
                                                  });
                                                },
                                                items: <String>['Select Option', 'Yes', 'No']
                                                    .map<DropdownMenuItem<String>>(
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
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Container(
                                              padding: EdgeInsets.only(bottom: 10.0),
                                              child: Text(
                                                "Health Insurance Name",
                                                style: TextStyle(
                                                    color: Color(0xb3373a3c),
                                                    fontSize: 16.0),
                                              ),
                                            ),
                                            Container(
                                              margin: EdgeInsets.only(bottom: 10.0),
                                              padding: EdgeInsets.all(5.0),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(4.0),
                                                color: Color(0xfff6f6f6),
                                              ),
                                              child: TextFormField(
                                                controller: _medicalAidNameController,
                                                decoration: InputDecoration(
                                                  contentPadding:
                                                      EdgeInsets.all(10.0),
                                                  hintText: 'Enter Medical Aid Name',
                                                  hintStyle: TextStyle(
                                                    color: Color(0xff999999),
                                                  ),
                                                  border: InputBorder.none,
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
                                                "Health Insurance Number",
                                                style: TextStyle(
                                                    color: Color(0xb3373a3c),
                                                    fontSize: 16.0),
                                              ),
                                            ),
                                            Container(
                                              margin: EdgeInsets.only(bottom: 10.0),
                                              padding: EdgeInsets.all(5.0),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(4.0),
                                                color: Color(0xfff6f6f6),
                                              ),
                                              child: TextFormField(
                                                controller: _medicalAidNumberController,
                                                decoration: InputDecoration(
                                                  contentPadding:
                                                      EdgeInsets.all(10.0),
                                                  hintText: 'Enter Medical Aid',
                                                  hintStyle: TextStyle(
                                                    color: Color(0xff999999),
                                                  ),
                                                  border: InputBorder.none,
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
                                                "Diabetes",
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
                                                hint: Text('DropdownButton Hint'),
                                                isExpanded: false,
                                                value: diabetes,
                                                onChanged: (String newValue) {
                                                  setState(() {
                                                    diabetes = newValue;
                                                  });
                                                },
                                                items: <String>['Select Option', 'Yes', 'No']
                                                    .map<DropdownMenuItem<String>>(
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
                                        margin: EdgeInsets.only(bottom: 10.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Container(
                                              padding: EdgeInsets.only(bottom: 10.0),
                                              child: Text(
                                                "Allergies",
                                                style: TextStyle(
                                                    color: Color(0xb3373a3c),
                                                    fontSize: 16.0),
                                              ),
                                            ),
                                            Container(
                                                margin: EdgeInsets.only(bottom: 5.0),
                                                child: Row(
                                                  children: <Widget>[
                                                    Expanded(
                                                      child: Container(
                                                        padding: EdgeInsets.all(5.0),
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                  4.0),
                                                          color: Color(0xfff6f6f6),
                                                        ),
                                                        child: TextFormField(
                                                          decoration: InputDecoration(
                                                            contentPadding:
                                                                EdgeInsets.all(10.0),
                                                            hintText:
                                                                'Enter Allergies...',
                                                            hintStyle: TextStyle(
                                                              color:
                                                                  Color(0xff999999),
                                                            ),
                                                            border: InputBorder.none,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding: EdgeInsets.symmetric(
                                                          horizontal: 5.0),
                                                    ),
                                                    RawMaterialButton(
                                                      onPressed: () {},
                                                      child: Container(
                                                          decoration: BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(4.0),
                                                              color: Colors.white,
                                                              border: Border.all(
                                                                  color: Color(
                                                                      0x70373a3c))),
                                                          padding:
                                                              EdgeInsets.symmetric(
                                                                  vertical: 15.0,
                                                                  horizontal: 25.0),
                                                          child: Row(
                                                            children: <Widget>[
                                                              Icon(
                                                                Icons.add,
                                                                size: 15.0,
                                                              ),
                                                              Text(
                                                                "Add",
                                                                style: TextStyle(
                                                                    color: Color(
                                                                        0xB3000000),
                                                                    fontSize: 15.0),
                                                              ),
                                                            ],
                                                          )),
                                                    ),
                                                  ],
                                                )),
                                            Container(
                                              padding: EdgeInsets.only(bottom: 10.0),
                                              child: Text(
                                                "Add allergies for an accurate record",
                                                style: TextStyle(
                                                    color: Color(0xff818A91),
                                                    fontSize: 14.0),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(bottom: 10.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Container(
                                              padding: EdgeInsets.only(bottom: 10.0),
                                              child: Text(
                                                "Medical Condition/s",
                                                style: TextStyle(
                                                    color: Color(0xb3373a3c),
                                                    fontSize: 16.0),
                                              ),
                                            ),
                                            Container(
                                                margin: EdgeInsets.only(bottom: 5.0),
                                                child: Row(
                                                  children: <Widget>[
                                                    Expanded(
                                                      child: Container(
                                                        padding: EdgeInsets.all(5.0),
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                  4.0),
                                                          color: Color(0xfff6f6f6),
                                                        ),
                                                        child: TextFormField(
                                                          decoration: InputDecoration(
                                                            contentPadding:
                                                                EdgeInsets.all(10.0),
                                                            hintText:
                                                                'Enter Medical Condition...',
                                                            hintStyle: TextStyle(
                                                              color:
                                                                  Color(0xff999999),
                                                            ),
                                                            border: InputBorder.none,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding: EdgeInsets.symmetric(
                                                          horizontal: 5.0),
                                                    ),
                                                    RawMaterialButton(
                                                      onPressed: () {},
                                                      child: Container(
                                                          decoration: BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(4.0),
                                                              color: Colors.white,
                                                              border: Border.all(
                                                                  color: Color(
                                                                      0x70373a3c))),
                                                          padding:
                                                              EdgeInsets.symmetric(
                                                                  vertical: 15.0,
                                                                  horizontal: 25.0),
                                                          child: Row(
                                                            children: <Widget>[
                                                              Icon(
                                                                Icons.add,
                                                                size: 15.0,
                                                              ),
                                                              Text(
                                                                "Add",
                                                                style: TextStyle(
                                                                    color: Color(
                                                                        0xB3000000),
                                                                    fontSize: 15.0),
                                                              ),
                                                            ],
                                                          )),
                                                    ),
                                                  ],
                                                )),
                                            Container(
                                              padding: EdgeInsets.only(bottom: 10.0),
                                              child: Text(
                                                "Add medical conditions for an accurate record",
                                                style: TextStyle(
                                                    color: Color(0xff818A91),
                                                    fontSize: 14.0),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(bottom: 10.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Container(
                                              padding: EdgeInsets.only(bottom: 10.0),
                                              child: Text(
                                                "Your Medication",
                                                style: TextStyle(
                                                    color: Color(0xb3373a3c),
                                                    fontSize: 16.0),
                                              ),
                                            ),
                                            Container(
                                                margin: EdgeInsets.only(bottom: 5.0),
                                                child: Row(
                                                  children: <Widget>[
                                                    Expanded(
                                                      child: Container(
                                                        padding: EdgeInsets.all(5.0),
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                  4.0),
                                                          color: Color(0xfff6f6f6),
                                                        ),
                                                        child: TextFormField(
                                                          decoration: InputDecoration(
                                                            contentPadding:
                                                                EdgeInsets.all(10.0),
                                                            hintText:
                                                                'Enter Medication...',
                                                            hintStyle: TextStyle(
                                                              color:
                                                                  Color(0xff999999),
                                                            ),
                                                            border: InputBorder.none,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding: EdgeInsets.symmetric(
                                                          horizontal: 5.0),
                                                    ),
                                                    RawMaterialButton(
                                                      onPressed: () {},
                                                      child: Container(
                                                          decoration: BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(4.0),
                                                              color: Colors.white,
                                                              border: Border.all(
                                                                  color: Color(
                                                                      0x70373a3c))),
                                                          padding:
                                                              EdgeInsets.symmetric(
                                                                  vertical: 15.0,
                                                                  horizontal: 25.0),
                                                          child: Row(
                                                            children: <Widget>[
                                                              Icon(
                                                                Icons.add,
                                                                size: 15.0,
                                                              ),
                                                              Text(
                                                                "Add",
                                                                style: TextStyle(
                                                                    color: Color(
                                                                        0xB3000000),
                                                                    fontSize: 15.0),
                                                              ),
                                                            ],
                                                          )),
                                                    ),
                                                  ],
                                                )),
                                            Container(
                                              padding: EdgeInsets.only(bottom: 10.0),
                                              child: Text(
                                                "List ALL the medication you are currently taking",
                                                style: TextStyle(
                                                    color: Color(0xff818A91),
                                                    fontSize: 14.0),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(bottom: 10.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Container(
                                              padding: EdgeInsets.only(bottom: 10.0),
                                              child: Text(
                                                "Additional Information (max 200 characters)",
                                                style: TextStyle(
                                                    color: Color(0xb3373a3c),
                                                    fontSize: 16.0),
                                              ),
                                            ),
                                            Container(
                                              margin: EdgeInsets.only(bottom: 10.0),
                                              padding: EdgeInsets.all(5.0),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(4.0),
                                                color: Color(0xfff6f6f6),
                                              ),
                                              child: TextFormField(
                                                controller: _additionalInfoController,
                                                keyboardType: TextInputType.multiline,
                                                maxLines: 5,
                                                decoration: InputDecoration(
                                                  contentPadding:
                                                      EdgeInsets.all(10.0),
                                                  hintText: 'Enter Description',
                                                  hintStyle: TextStyle(
                                                    color: Color(0xff999999),
                                                  ),
                                                  border: InputBorder.none,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              padding: EdgeInsets.only(bottom: 10.0),
                                              child: Text(
                                                "Describe anything you feel should be known for medical purposes",
                                                style: TextStyle(
                                                    color: Color(0xff818A91),
                                                    fontSize: 14.0),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    authBloc.user.profileAdded == null ?
                    Container(
                      margin: EdgeInsets.only(bottom: 100.0),
                      child: Column(
                        children: <Widget>[
                          Container(
                            margin: EdgeInsets.only(bottom: 15.0),
                            child: Column(
                              children: <Widget>[
                                Container(
                                  margin: EdgeInsets.only(bottom: 10.0),
                                  padding: EdgeInsets.symmetric(horizontal: 25.0),
                                  child: RawMaterialButton(
                                    onPressed: _requestState == RequestState.WAITING? null: () async {
                                      if(_formKey.currentState.validate()){

                                        user.firstName = _firstNameController.text;
                                        user.surName = _surNameController.text;
                                        user.email = _emailController.text;
                                        user.mobileNumber = _mobileNumberController.text;
                                        user.identityNumber = _identityNumberController.text;
                                        user.gender = gender;
                                        user.height = height;
                                        user.weight = weight;
                                        user.dob = profileDob;
                                        user.bloodType = bloodType;
                                        user.isOrganDonor = isOrganDonor;
                                        user.religion = _religionController.text;
                                        user.hasHealthInsurance = hasHealthInsurance;
                                        user.medicalAidName = _medicalAidNameController.text;
                                        user.medicalAidNumber = _medicalAidNumberController.text;
                                        //allergies an 2 other arrays
                                        user.additionalInfo = _additionalInfoController.text;
                                        user.avatar = base64Encode(_image.readAsBytesSync());
                                        this.setState((){
                                          _requestState = RequestState.WAITING;
                                        });
                                        Map response = await UserProvider.updateProfile(user);

                                        if(response != null){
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

                                      }
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(4.0),
                                        color: Color(0xffE60000),
                                      ),
                                      padding: EdgeInsets.symmetric(
                                          vertical: 15.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: <Widget>[
                                          Text(
                                            "Save",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                                color: Colors.white, fontSize: 20.0),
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
                                Container(
                                  child: Text(
                                    "*Information saved succesfully",
                                    style: TextStyle(
                                        fontSize: 14.0, color: Color(0xff6bbb17)),
                                  ),
                                ),
                                Container(
                                  child: Text(
                                    "*Please fill in required fields",
                                    style: TextStyle(
                                        fontSize: 14.0, color: Color(0xffe60000)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(bottom: 15.0),
                            child: Column(
                              children: <Widget>[
                                Container(
                                  margin: EdgeInsets.only(bottom: 10.0),
                                  padding: EdgeInsets.symmetric(horizontal: 25.0),
                                  child: RawMaterialButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => StartPage()));
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(4.0),
                                        color: Color(0xffE60000),
                                      ),
                                      padding: EdgeInsets.symmetric(
                                          vertical: 15.0, horizontal: 30.0),
                                      child: Text(
                                        "Continue",
                                        textAlign: TextAlign.center,
                                        style:
                                        TextStyle(color: Colors.white, fontSize: 20.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  child: Text(
                                    "*Save your profile information before continuing.",
                                    style: TextStyle(
                                        fontSize: 14.0, color: Color(0xffe60000)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            child: Column(
                              children: <Widget>[
                                Container(
                                  margin: EdgeInsets.only(bottom: 10.0),
                                  padding: EdgeInsets.symmetric(horizontal: 25.0),
                                  child: RawMaterialButton(
                                    onPressed: () {},
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(4.0),
                                          color: Colors.white,
                                          border: Border.all(color: Color(0x70373a3c))),
                                      padding: EdgeInsets.symmetric(
                                          vertical: 15.0, horizontal: 30.0),
                                      child: Text(
                                        "Export PDF",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: Colors.black12, fontSize: 20.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  child: Text(
                                    "*Save your profile information before export",
                                    style: TextStyle(
                                        fontSize: 14.0, color: Color(0xffe60000)),
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ) :
                    Container(
                      margin: EdgeInsets.only(bottom: 100.0),
                      child: Column(
                        children: <Widget>[
                          Container(
                            margin: EdgeInsets.only(bottom: 15.0),
                            child: Column(
                              children: <Widget>[
                                Container(
                                  margin: EdgeInsets.only(bottom: 30.0),
                                  padding: EdgeInsets.symmetric(horizontal: 25.0),
                                  child: RawMaterialButton(
                                    onPressed: () {},
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(4.0),
                                        color: Color(0xffE60000),
                                      ),
                                      padding: EdgeInsets.symmetric(
                                          vertical: 15.0, horizontal: 30.0),
                                      child: Text(
                                        "Save Changes",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 20.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 25.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: <Widget>[
                                      Container(
                                        child: RawMaterialButton(
                                          onPressed: () {
                                            Share.share('Share');
                                          },
                                          child: Container(
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(4.0),
                                                  color: Colors.white,
                                                  border: Border.all(color: Color(0xb3000000))
                                              ),
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 15.0, horizontal: 20.0),
                                              child: Row(
                                                children: <Widget>[
                                                  Icon(FontAwesomeIcons.shareAlt, size: 14.0,),
                                                  Padding(padding: EdgeInsets.symmetric(horizontal: 5.0),),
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
                                      Container(
                                        child: RawMaterialButton(
                                          onPressed: () { },
                                          child: Container(
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(4.0),
                                                color: Colors.white,
                                                border: Border.all(color: Color(0xb3000000))
                                            ),
                                            padding: EdgeInsets.symmetric(
                                                vertical: 15.0, horizontal: 20.0),
                                            child: Text(
                                              "Export PDF",
                                              textAlign: TextAlign.center,
                                              style:
                                              TextStyle(color: Color(0xb3373a3c), fontSize: 20.0),
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
        ),
      ),
    );
  }
}
