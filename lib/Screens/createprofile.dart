import 'package:alert_app/ui/ExportPDF.dart';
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
import 'package:alert_app/config.dart';

enum RequestState { WAITING, SUCCESS, ERROR }

class Createprofile extends StatefulWidget {
  final bool isEditMode;

  Createprofile({this.isEditMode = true});

  @override
  _CreateprofileState createState() => _CreateprofileState();
}

class _CreateprofileState extends State<Createprofile> {
  final format = DateFormat("yyyy-MM-dd");
  DateTime profileDob = DateTime.now();
  File _image;
  final f = new DateFormat('dd-MM-yyyy');
  RequestState _requestState;

  Future getImage() async {
    var imageFromCamera =
        await ImagePicker.pickImage(source: ImageSource.camera);
    setState(() {
      _image = imageFromCamera;
    });
  }

  Future getImageFromGallery() async {
    var imageFromGallery =
        await ImagePicker.pickImage(source: ImageSource.gallery);
    setState(() {
      _image = imageFromGallery;
    });
  }

  String gender;
  String height = 'Select Option';
  String weight = 'Select Option';
  String bloodType = 'Select Option';
  String isOrganDonor = 'Select Option';
  String hasHealthInsurance = 'Select Option';
  String diabetes = 'Select Option';

  Map<String, String> heightOptions;
  Map<String, String> weightOptions;
  Map<String, String> bloodGroupOptions;
  Map<String, String> basicOptions;

  String buttonClick;
  bool isFormValid;

  User user;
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
  void initState() {
    // TODO: implement initState
    super.initState();

    this.user = authBloc.user;
    if (this.user.allergies == null) {
      this.user.allergies = List();
    }
    if (this.user.medicalConditions == null) {
      this.user.medicalConditions = List();
    }
    if (this.user.medications == null) {
      this.user.medications = List();
    }
    profileDob = user.dob;
    _firstNameController.text = user.firstName;
    _surNameController.text = user.surName;
    _emailController.text = user.email;
    _mobileNumberController.text = user.mobileNumber;
    _identityNumberController.text = user.identityNumber;
    _religionController.text = user.religion;
    _medicalAidNameController.text = user.medicalAidName;
    _medicalAidNumberController.text = user.medicalAidNumber;
    _additionalInfoController.text = user.additionalInfo;
    gender = user.gender;
    height = user.height;
    weight = user.weight;
    bloodType = user.bloodType;
    isOrganDonor = user.isOrganDonor;
    hasHealthInsurance = user.hasHealthInsurance;
    diabetes = user.diabetes;
    heightOptions = {"Select Height": ""};
    weightOptions = {"Select Weight": ""};
    bloodGroupOptions = {
      "Select Option": "",
      "A+": "A+",
      "A-": "A-",
      "B+": "B+",
      "B-": "B-",
      "AB+": "AB+",
      "AB-": "AB-",
      "O+": "O+",
      "O-": "O-",
    };
    basicOptions = {"Select Option": "", "Yes": "Yes", "No": "No"};

    if (authBloc.user.country == "North America") {
      for (int i = 3; i < 7; i++) {
        heightOptions[i.toString() + " ft"] = i.toString() + " ft";
        heightOptions[i.toString() + ".1 ft"] = i.toString() + ".1 ft";
        heightOptions[i.toString() + ".2 ft"] = i.toString() + ".2 ft";
        heightOptions[i.toString() + ".3 ft"] = i.toString() + ".3 ft";
        heightOptions[i.toString() + ".4 ft"] = i.toString() + ".4 ft";
        heightOptions[i.toString() + ".5 ft"] = i.toString() + ".5 ft";
        heightOptions[i.toString() + ".6 ft"] = i.toString() + ".6 ft";
        heightOptions[i.toString() + ".7 ft"] = i.toString() + ".7 ft";
        heightOptions[i.toString() + ".8 ft"] = i.toString() + ".8 ft";
        heightOptions[i.toString() + ".9 ft"] = i.toString() + ".9 ft";
        heightOptions[i.toString() + ".10 ft"] = i.toString() + ".10 ft";
        heightOptions[i.toString() + ".11 ft"] = i.toString() + ".11 ft";
      }
      heightOptions["7".toString() + " ft"] = "7".toString() + " ft";
    } else {
      for (int i = 100; i <= 200; i = i + 5) {
        heightOptions[i.toString() + " cm"] = i.toString() + " cm";
      }
    }
    if (authBloc.user.country == "North America") {
      for (int i = 80; i <= 450; i = i + 1) {
        weightOptions[i.toString() + " lb"] = i.toString() + " lb";
      }
    } else {
      for (int i = 40; i < 200; i = i + 1) {
        weightOptions[i.toString() + " kg"] = i.toString() + " kg";
      }
    }
  }

  Function onSubmitPressed() {
    return _requestState == RequestState.WAITING
        ? null
        : () async {
            FocusScope.of(context).unfocus();
            buttonClick = "save";
            if (_formKey.currentState.validate()) {
              this.setState(() {
                isFormValid = true;
              });

              Map<String, dynamic> formData = {
                "firstName": _firstNameController.text,
                "surName": _surNameController.text,
                "email": _emailController.text,
                "mobileNumber": _mobileNumberController.text,
                "identityNumber": _identityNumberController.text,
                "gender": gender,
                "height": height,
                "weight": weight,
                "dob": profileDob?.toIso8601String(),
                "bloodType": bloodType,
                "isOrganDonor": isOrganDonor,
                "religion": _religionController.text,
                "medicalConditions": user.medicalConditions,
                "allergies": user.allergies,
                "medications": user.medications,
                "hasHealthInsurance": hasHealthInsurance,
                "medicalAidName": _medicalAidNameController.text,
                "medicalAidNumber": _medicalAidNumberController.text,
                "diabetes": diabetes,
                "additionalInfo": _additionalInfoController.text,
                "profileUpdated": true
              };
              if (_image != null) {
                formData["avatar"] = base64Encode(_image.readAsBytesSync());
              } else {
                formData["avatar"] = user.avatar;
              }

              this.setState(() {
                _requestState = RequestState.WAITING;
              });
              Map response = await UserProvider.updateProfile(formData);

              if (response != null) {
                if (response["error"] == null) {
                  //success
                  Fluttertoast.showToast(
                      msg: "Successfully saved",
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.CENTER,
                      timeInSecForIos: 1,
                      backgroundColor: Colors.green,
                      textColor: Colors.white,
                      fontSize: 16.0);
                  this.setState(() {
                    _requestState = RequestState.SUCCESS;
                  });
                  authBloc.user = User.fromJson(response["user"]);
                  this.user = authBloc.user;
                } else {
                  Fluttertoast.showToast(
                      msg: response["error"],
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.CENTER,
                      timeInSecForIos: 1,
                      backgroundColor: Colors.red,
                      textColor: Colors.white,
                      fontSize: 16.0);
                  this.setState(() {
                    _requestState = RequestState.ERROR;
                  });
                }
              } else {
                this.setState(() {
                  _requestState = RequestState.ERROR;
                });
              }
            } else {
              this.setState(() {
                isFormValid = false;
              });
            }
          };
  }

  final surName = FocusNode();
  final email = FocusNode();
  final phone = FocusNode();
  final dob = FocusNode();

  _genderField() {
    return FormField<String>(
      validator: (value) {
        if (value == null) {
          return "Please select Gender";
        }
        return null;
      },
      initialValue: gender,
      builder: (
        FormFieldState<String> state,
      ) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(bottom: 10.0),
              padding: EdgeInsets.symmetric(horizontal: 15.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.0),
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
                hint: Text("Select Gender"),
                isExpanded: false,
                value: gender,
                onChanged: (String newValue) {
                  state.didChange(newValue);
                  setState(() {
                    gender = newValue;
                  });
                },
                items: <String>[
                  //'Select Option',
                  'Male',
                  'Female'
                ].map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
              )),
            ),
            state.errorText == null
                ? Container()
                : Padding(
                    padding: EdgeInsets.only(left: 15.0, bottom: 10.0),
                    child: Text(
                      state.errorText ?? "",
                      style: TextStyle(
                        color: Color(0xffd80000),
                        fontSize: 11.0,
                      ),
                    ),
                  ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomPadding: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  widget.isEditMode == false
                      ? Container(
                          width: double.infinity,
                          padding: EdgeInsets.only(
                              top: 50.0, bottom: 10.0, left: 10.0),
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
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 22.0,
                                fontWeight: FontWeight.bold),
                          ),
                        )
                      : Container(
                          height: 100.0,
                          color: Colors.red,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: <Widget>[
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Home()));
                                },
                                child: Container(
                                    width: 75.0,
                                    color: Color(0xff55B2BF),
                                    child: Center(
                                      child: SvgPicture.asset(
                                          "assets/back_icon.svg"),
                                    )),
                              ),
                              Expanded(
                                  child: Container(
                                padding: EdgeInsets.all(10.0),
                                child: Text(
                                  "PROFILE",
                                  style: TextStyle(
                                      fontSize: 22.0,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                              )),
                            ],
                          ),
                        ),
                  Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          padding: EdgeInsets.only(
                              top: 30.0, left: 25.0, bottom: 15.0),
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
                                padding: EdgeInsets.only(
                                    top: 25.0, left: 25.0, right: 25.0),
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
                                            child: Text(
                                              "First Name * (max 35 chars)",
                                              style: TextStyle(
                                                  color: Color(0xb3373a3c),
                                                  fontSize: 16.0),
                                            ),
                                          ),
                                          Container(
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: TextFormField(
                                              autofocus:
                                                  widget.isEditMode == false
                                                      ? true
                                                      : false,
                                              textCapitalization:
                                                  TextCapitalization.words,
                                              textInputAction:
                                                  TextInputAction.next,
                                              maxLength: 35,
                                              validator: (value) {
                                                if (value == "") {
                                                  return "Please enter First Name";
                                                }
                                                return null;
                                              },
                                              onFieldSubmitted: (v) {
                                                FocusScope.of(context)
                                                    .requestFocus(surName);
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
                                                  border: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.all(
                                                      Radius.circular(4.0),
                                                    ),
                                                  ),
                                                  counterText: ""),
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
                                            padding:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: Text(
                                              "Surname * (max 35 chars)",
                                              style: TextStyle(
                                                  color: Color(0xb3373a3c),
                                                  fontSize: 16.0),
                                            ),
                                          ),
                                          Container(
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: TextFormField(
                                              textInputAction:
                                                  TextInputAction.next,
                                              textCapitalization:
                                                  TextCapitalization.words,
                                              maxLength: 35,
                                              validator: (value) {
                                                if (value == "") {
                                                  return "Please enter Surname";
                                                }
                                                return null;
                                              },
                                              onFieldSubmitted: (v) {
                                                FocusScope.of(context)
                                                    .requestFocus(email);
                                              },
                                              focusNode: surName,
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
                                                  border: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.all(
                                                      Radius.circular(4.0),
                                                    ),
                                                  ),
                                                  counterText: ""),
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
                                            padding:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: Text(
                                              "Email Address *",
                                              style: TextStyle(
                                                  color: Color(0xb3373a3c),
                                                  fontSize: 16.0),
                                            ),
                                          ),
                                          Container(
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: TextFormField(
                                              textInputAction:
                                                  TextInputAction.next,
                                              keyboardType:
                                                  TextInputType.emailAddress,
                                              validator: (value) {
                                                if (value == "") {
                                                  return "Please enter Email Address";
                                                }
                                                return null;
                                              },
                                              onFieldSubmitted: (v) {
                                                FocusScope.of(context)
                                                    .requestFocus(phone);
                                              },
                                              focusNode: email,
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
                                                  borderRadius:
                                                      BorderRadius.all(
                                                    Radius.circular(4.0),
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
                                            padding:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: Text(
                                              "Mobile Number *",
                                              style: TextStyle(
                                                  color: Color(0xb3373a3c),
                                                  fontSize: 16.0),
                                            ),
                                          ),
                                          Container(
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: TextFormField(
                                              maxLength: 10,
                                              textInputAction:
                                                  TextInputAction.next,
                                              keyboardType: TextInputType.phone,
                                              validator: (value) {
                                                if (value == "") {
                                                  return "Please enter Mobile Number";
                                                }
                                                return null;
                                              },
                                              onFieldSubmitted: (v) {
                                                FocusScope.of(context)
                                                    .requestFocus(dob);
                                              },
                                              focusNode: phone,
                                              controller:
                                                  _mobileNumberController,
                                              decoration: InputDecoration(
                                                  filled: true,
                                                  fillColor: Color(0xfff6f6f6),
                                                  contentPadding:
                                                      EdgeInsets.all(15.0),
                                                  hintText: 'Mobile Number',
                                                  hintStyle: TextStyle(
                                                    color: Color(0xff999999),
                                                  ),
                                                  border: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.all(
                                                      Radius.circular(4.0),
                                                    ),
                                                  ),
                                                  counterText: ""),
                                            ),
                                          ),
                                          Container(
                                            padding:
                                                EdgeInsets.only(bottom: 10.0),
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
                          padding: EdgeInsets.only(
                              top: 30.0, left: 25.0, bottom: 15.0),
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
                                  child: GestureDetector(
                                    onTap: () {
                                      getImage();
                                    },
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
                                          child: _image == null
                                              ? user.avatar != null
                                                  ? Image.network(
                                                      Config.apiUrl +
                                                          user.avatar)
                                                  : Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: <Widget>[
                                                        Icon(Icons.add,
                                                            color: Colors.white,
                                                            size: 30.0),
                                                        Padding(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                    vertical:
                                                                        4.0)),
                                                        Text(
                                                          "Add Image",
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 18.0),
                                                        ),
                                                      ],
                                                    )
                                              : Image.file(
                                                  _image,
                                                  fit: BoxFit.fill,
                                                )),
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
                                          padding: EdgeInsets.symmetric(
                                              vertical: 15.0),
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
                                          this.setState(() {
                                            _image = null;
                                            user.avatar = null;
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
                                          padding: EdgeInsets.symmetric(
                                              vertical: 15.0),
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
                          padding: EdgeInsets.only(
                              top: 30.0, left: 25.0, bottom: 15.0),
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
                                padding: EdgeInsets.only(
                                    top: 25.0, left: 25.0, right: 25.0),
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
                                            child: Text(
                                              "Date of Birth *",
                                              style: TextStyle(
                                                  color: Color(0xb3373a3c),
                                                  fontSize: 16.0),
                                            ),
                                          ),
                                          Container(
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: DateTimeField(
                                              focusNode: dob,
                                              initialValue: profileDob,
                                              validator: (date) => date == null
                                                  ? 'Please enter Date of Birth'
                                                  : null,
                                              decoration: InputDecoration(
                                                filled: true,
                                                fillColor: Color(0xfff6f6f6),
                                                contentPadding:
                                                    EdgeInsets.all(15.0),
                                                hintText: 'Enter Date of Birth',
                                                hintStyle: TextStyle(
                                                  color: Color(0xff999999),
                                                ),
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                    Radius.circular(4.0),
                                                  ),
                                                ),
                                              ),
                                              format: format,
                                              onShowPicker: (context,
                                                  currentValue) async {
                                                final genderAndBirthDob =
                                                    await showDatePicker(
                                                        context: context,
                                                        firstDate:
                                                            DateTime(1900),
                                                        initialDate:
                                                            currentValue ??
                                                                DateTime.now(),
                                                        lastDate:
                                                            DateTime.now());
                                                this.setState(() {
                                                  profileDob =
                                                      genderAndBirthDob;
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
                                            padding:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: Text(
                                              "Social Security/Passport Number *",
                                              style: TextStyle(
                                                  color: Color(0xb3373a3c),
                                                  fontSize: 16.0),
                                            ),
                                          ),
                                          Container(
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: TextFormField(
                                              maxLength: 13,
                                              keyboardType:
                                                  TextInputType.number,
                                              validator: (value) {
                                                if (value == "") {
                                                  return "Please enter Identity Number";
                                                }
                                                return null;
                                              },
                                              controller:
                                                  _identityNumberController,
                                              decoration: InputDecoration(
                                                  filled: true,
                                                  fillColor: Color(0xfff6f6f6),
                                                  contentPadding:
                                                      EdgeInsets.all(15.0),
                                                  hintText:
                                                      'Enter Identity Number',
                                                  hintStyle: TextStyle(
                                                    color: Color(0xff999999),
                                                  ),
                                                  border: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.all(
                                                      Radius.circular(4.0),
                                                    ),
                                                  ),
                                                  counterText: ""),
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
                                            padding:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: Text(
                                              "Gender *",
                                              style: TextStyle(
                                                  color: Color(0xb3373a3c),
                                                  fontSize: 16.0),
                                            ),
                                          ),
                                          Container(child: _genderField())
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
                                            child: Text(
                                              "Height (cm/ft)",
                                              style: TextStyle(
                                                  color: Color(0xb3373a3c),
                                                  fontSize: 16.0),
                                            ),
                                          ),
                                          Container(
                                            width: double.infinity,
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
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
                                              hint: Text("Select Height"),
                                              isExpanded: false,
                                              value: height,
                                              onChanged: (String newValue) {
                                                setState(() {
                                                  height = newValue;
                                                });
                                              },
                                              items: heightOptions.keys.map<
                                                  DropdownMenuItem<
                                                      String>>((String key) {
                                                return DropdownMenuItem<String>(
                                                  value: heightOptions[key],
                                                  child: Text(key),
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
                                            child: Text(
                                              "Weight (kg/lb)",
                                              style: TextStyle(
                                                  color: Color(0xb3373a3c),
                                                  fontSize: 16.0),
                                            ),
                                          ),
                                          Container(
                                            width: double.infinity,
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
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
                                              hint: Text("Select Weight"),
                                              isExpanded: false,
                                              value: weight,
                                              onChanged: (String newValue) {
                                                setState(() {
                                                  weight = newValue;
                                                });
                                              },
                                              items: weightOptions.keys.map<
                                                  DropdownMenuItem<
                                                      String>>((String value) {
                                                return DropdownMenuItem<String>(
                                                  value: weightOptions[value],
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
                                            child: Text(
                                              "Blood Type",
                                              style: TextStyle(
                                                  color: Color(0xb3373a3c),
                                                  fontSize: 16.0),
                                            ),
                                          ),
                                          Container(
                                            width: double.infinity,
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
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
                                              hint: Text("Select Blood Group"),
                                              isExpanded: false,
                                              value: bloodType,
                                              onChanged: (String newValue) {
                                                setState(() {
                                                  bloodType = newValue;
                                                });
                                              },
                                              items: bloodGroupOptions.keys.map<
                                                  DropdownMenuItem<
                                                      String>>((String value) {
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
                                                  SvgPicture.asset(
                                                      "assets/heart_icon.svg"),
                                                  Padding(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 5.0)),
                                                  Text(
                                                    "Are you an Organ Donor?",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xb3373a3c),
                                                        fontSize: 16.0),
                                                  ),
                                                ],
                                              )),
                                          Container(
                                            width: double.infinity,
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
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
                                              hint: Text("Select Option"),
                                              isExpanded: false,
                                              value: isOrganDonor,
                                              onChanged: (String newValue) {
                                                setState(() {
                                                  isOrganDonor = newValue;
                                                });
                                              },
                                              items: basicOptions.keys.map<
                                                  DropdownMenuItem<
                                                      String>>((String key) {
                                                return DropdownMenuItem<String>(
                                                  value: key,
                                                  child: Text(key),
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
                                            child: Text(
                                              "Religion (Optional)",
                                              style: TextStyle(
                                                  color: Color(0xb3373a3c),
                                                  fontSize: 16.0),
                                            ),
                                          ),
                                          Container(
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: TextFormField(
                                              textCapitalization:
                                                  TextCapitalization.words,
                                              controller: _religionController,
                                              decoration: InputDecoration(
                                                filled: true,
                                                fillColor: Color(0xfff6f6f6),
                                                contentPadding:
                                                    EdgeInsets.all(15.0),
                                                hintText: 'Enter Religion',
                                                hintStyle: TextStyle(
                                                  color: Color(0xff999999),
                                                ),
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                    Radius.circular(4.0),
                                                  ),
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
                      ],
                    ),
                  ),
                  Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          padding: EdgeInsets.only(
                              top: 30.0, left: 25.0, bottom: 15.0),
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
                                                  SvgPicture.asset(
                                                      "assets/briefcase_icon.svg"),
                                                  Padding(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 5.0)),
                                                  Text(
                                                    "Do you have health insurance?",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xb3373a3c),
                                                        fontSize: 16.0),
                                                  ),
                                                ],
                                              )),
                                          Container(
                                            width: double.infinity,
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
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
                                              hint: Text("Select Option"),
                                              isExpanded: false,
                                              value: hasHealthInsurance,
                                              onChanged: (String newValue) {
                                                setState(() {
                                                  hasHealthInsurance = newValue;
                                                });
                                              },
                                              items: basicOptions.keys.map<
                                                  DropdownMenuItem<
                                                      String>>((String key) {
                                                return DropdownMenuItem<String>(
                                                  value: key,
                                                  child: Text(key),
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
                                            child: Text(
                                              "Health Insurance Name",
                                              style: TextStyle(
                                                  color: Color(0xb3373a3c),
                                                  fontSize: 16.0),
                                            ),
                                          ),
                                          Container(
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: TextFormField(
                                              textCapitalization:
                                                  TextCapitalization.words,
                                              controller:
                                                  _medicalAidNameController,
                                              decoration: InputDecoration(
                                                filled: true,
                                                fillColor: Color(0xfff6f6f6),
                                                contentPadding:
                                                    EdgeInsets.all(15.0),
                                                hintText:
                                                    'Enter Medical Aid Name',
                                                hintStyle: TextStyle(
                                                  color: Color(0xff999999),
                                                ),
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                    Radius.circular(4.0),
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
                                            padding:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: Text(
                                              "Health Insurance Number",
                                              style: TextStyle(
                                                  color: Color(0xb3373a3c),
                                                  fontSize: 16.0),
                                            ),
                                          ),
                                          Container(
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: TextFormField(
                                              maxLength: 20,
                                              keyboardType:
                                                  TextInputType.number,
                                              controller:
                                                  _medicalAidNumberController,
                                              decoration: InputDecoration(
                                                  filled: true,
                                                  fillColor: Color(0xfff6f6f6),
                                                  contentPadding:
                                                      EdgeInsets.all(15.0),
                                                  hintText: 'Enter Medical Aid',
                                                  hintStyle: TextStyle(
                                                    color: Color(0xff999999),
                                                  ),
                                                  border: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.all(
                                                      Radius.circular(4.0),
                                                    ),
                                                  ),
                                                  counterText: ""),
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
                                            padding:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: Text(
                                              "Diabetes",
                                              style: TextStyle(
                                                  color: Color(0xb3373a3c),
                                                  fontSize: 16.0),
                                            ),
                                          ),
                                          Container(
                                            width: double.infinity,
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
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
                                              hint: Text("Select Option"),
                                              isExpanded: false,
                                              value: diabetes,
                                              onChanged: (String newValue) {
                                                setState(() {
                                                  diabetes = newValue;
                                                });
                                              },
                                              items: basicOptions.keys.map<
                                                  DropdownMenuItem<
                                                      String>>((String key) {
                                                return DropdownMenuItem<String>(
                                                  value: key,
                                                  child: Text(key),
                                                );
                                              }).toList(),
                                            )),
                                          ),
                                        ],
                                      ),
                                    ),
                                    MultipleEntries(
                                      label: "Allergies",
                                      note:
                                          "Add allergies for an accurate record",
                                      hintText: "Enter Allergies...",
                                      entries: user.allergies,
                                      onAdded: (String entry) {
                                        if (user.allergies == null) {
                                          user.allergies = List();
                                        }
                                        user.allergies.add(entry);
                                      },
                                      onRemoved: (String entry) {
                                        user.allergies.remove(entry);
                                      },
                                    ),
                                    MultipleEntries(
                                      icon: 'assets/steth_icon.svg',
                                      label: "Medical Condition/s",
                                      note:
                                          "Add medical conditions for an accurate record",
                                      hintText: "Enter Medical Condition...",
                                      entries: user.medicalConditions,
                                      onAdded: (String entry) {
                                        if (user.medicalConditions == null) {
                                          user.medicalConditions = List();
                                        }
                                        user.medicalConditions.add(entry);
                                      },
                                      onRemoved: (String entry) {
                                        user.medicalConditions.remove(entry);
                                      },
                                    ),
                                    MultipleEntries(
                                      icon: 'assets/container_icon.svg',
                                      label: "Your Medication",
                                      note:
                                          "List ALL the medication you are currently taking",
                                      hintText: "Enter Medication...",
                                      entries: user.medications,
                                      onAdded: (String entry) {
                                        if (user.medications == null) {
                                          user.medications = List();
                                        }
                                        user.medications.add(entry);
                                      },
                                      onRemoved: (String entry) {
                                        user.medications.remove(entry);
                                      },
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(bottom: 10.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                            padding:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: Text(
                                              "Additional Information (max 200 characters)",
                                              style: TextStyle(
                                                  color: Color(0xb3373a3c),
                                                  fontSize: 16.0),
                                            ),
                                          ),
                                          Container(
                                            margin:
                                                EdgeInsets.only(bottom: 10.0),
                                            child: TextFormField(
                                              maxLength: 200,
                                              controller:
                                                  _additionalInfoController,
                                              keyboardType:
                                                  TextInputType.multiline,
                                              maxLines: 5,
                                              decoration: InputDecoration(
                                                counterText: "",
                                                filled: true,
                                                fillColor: Color(0xfff6f6f6),
                                                contentPadding:
                                                    EdgeInsets.all(15.0),
                                                hintText: 'Enter Description',
                                                hintStyle: TextStyle(
                                                  color: Color(0xff999999),
                                                ),
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                    Radius.circular(4.0),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            padding:
                                                EdgeInsets.only(bottom: 10.0),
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
                  widget.isEditMode == true
                      ? Container()
                      : Container(
                          margin: EdgeInsets.only(bottom: 100.0),
                          child: Column(
                            children: <Widget>[
                              Container(
                                margin: EdgeInsets.only(bottom: 15.0),
                                child: Column(
                                  children: <Widget>[
                                    Container(
                                      margin: EdgeInsets.only(bottom: 10.0),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 25.0),
                                      child: RawMaterialButton(
                                        onPressed: onSubmitPressed(),
                                        child: Container(
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(4.0),
                                            color: Color(0xffE60000),
                                          ),
                                          padding: EdgeInsets.symmetric(
                                              vertical: 15.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            mainAxisSize: MainAxisSize.min,
                                            children: <Widget>[
                                              Text(
                                                "Save",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 20.0),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 5.0),
                                              ),
                                              _requestState ==
                                                      RequestState.WAITING
                                                  ? Container(
                                                      width: 15.0,
                                                      height: 15.0,
                                                      child:
                                                          CircularProgressIndicator(
                                                        backgroundColor:
                                                            Colors.red,
                                                        strokeWidth: 2.0,
                                                        valueColor:
                                                            AlwaysStoppedAnimation<
                                                                    Color>(
                                                                Colors.white),
                                                      ),
                                                    )
                                                  : Container()
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    _requestState == RequestState.SUCCESS
                                        ? Container(
                                            child: Text(
                                              "*Information saved succesfully",
                                              style: TextStyle(
                                                  fontSize: 14.0,
                                                  color: Color(0xff6bbb17)),
                                            ),
                                          )
                                        : Container(),
                                    (buttonClick == "save" && !isFormValid)
                                        ? Container(
                                            child: Text(
                                              "*Please fill in required fields",
                                              style: TextStyle(
                                                  fontSize: 14.0,
                                                  color: Color(0xffe60000)),
                                            ),
                                          )
                                        : Container(),
                                  ],
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.only(bottom: 15.0),
                                child: Column(
                                  children: <Widget>[
                                    Container(
                                      margin: EdgeInsets.only(bottom: 10.0),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 25.0),
                                      child: RawMaterialButton(
                                        onPressed: () {
                                          buttonClick = "continue";
                                          if (_formKey.currentState
                                              .validate()) {
                                            this.setState(() {
                                              isFormValid = true;
                                            });
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        StartPage()));
                                          } else {
                                            this.setState(() {
                                              isFormValid = false;
                                            });
                                          }
                                        },
                                        child: Container(
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(4.0),
                                            color: Color(0xffE60000),
                                          ),
                                          padding: EdgeInsets.symmetric(
                                              vertical: 15.0, horizontal: 30.0),
                                          child: Text(
                                            "Continue",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 20.0),
                                          ),
                                        ),
                                      ),
                                    ),
                                    (buttonClick == 'continue' &&
                                            isFormValid == false)
                                        ? Container(
                                            child: Text(
                                              "*Save your profile information before continuing.",
                                              style: TextStyle(
                                                  fontSize: 14.0,
                                                  color: Color(0xffe60000)),
                                            ),
                                          )
                                        : Container(),
                                  ],
                                ),
                              ),
                              Container(
                                child: Column(
                                  children: <Widget>[
                                    Container(
                                      margin: EdgeInsets.only(bottom: 10.0),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 25.0),
                                      child: Downloader(
                                        title: 'Export PDF',
                                        platform: Theme.of(context).platform,
                                      ),
                                    ),
                                    buttonClick == ''
                                        ? Container(
                                            child: Text(
                                              "*Save your profile information before export",
                                              style: TextStyle(
                                                  fontSize: 14.0,
                                                  color: Color(0xffe60000)),
                                            ),
                                          )
                                        : Container(),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                  widget.isEditMode == true
                      ? Container(
                          margin: EdgeInsets.only(bottom: 100.0),
                          child: Column(
                            children: <Widget>[
                              Container(
                                margin: EdgeInsets.only(bottom: 15.0),
                                child: Column(
                                  children: <Widget>[
                                    Container(
                                      margin: EdgeInsets.only(bottom: 30.0),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 25.0),
                                      child: RawMaterialButton(
                                        onPressed: onSubmitPressed(),
                                        child: Container(
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(4.0),
                                            color: Color(0xffE60000),
                                          ),
                                          padding: EdgeInsets.symmetric(
                                              vertical: 15.0, horizontal: 30.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            mainAxisSize: MainAxisSize.min,
                                            children: <Widget>[
                                              Text(
                                                "Save Changes",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 20.0),
                                              ),
                                              _requestState ==
                                                      RequestState.WAITING
                                                  ? Container(
                                                      width: 15.0,
                                                      height: 15.0,
                                                      margin: EdgeInsets.only(
                                                          left: 5.0),
                                                      child:
                                                          CircularProgressIndicator(
                                                        backgroundColor:
                                                            Colors.white,
                                                        strokeWidth: 2.0,
                                                        valueColor:
                                                            AlwaysStoppedAnimation<
                                                                    Color>(
                                                                Colors.red),
                                                      ),
                                                    )
                                                  : Container()
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 25.0),
                                      child: MediaQuery.of(context).size.width <
                                              376
                                          ? Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: <Widget>[
                                                Container(
                                                  width: double.infinity,
                                                  child: RawMaterialButton(
                                                    onPressed: () {
                                                      Share.share("First Name: ${authBloc.user.firstName}\n" +
                                                          "Sur Name: ${authBloc.user.surName}\n" +
                                                          "Email: ${authBloc.user.email}\n" +
                                                          "Mobile Number: ${authBloc.user.mobileNumber}\n" +
                                                          "Image: ${Config.apiUrl + user.avatar}\n" +
                                                          "Date of Birth: ${f.format(user.dob.toLocal())}\n" +
                                                          "Social Security/Passport No: ${authBloc.user.identityNumber}\n" +
                                                          "Gender: ${authBloc.user.gender}\n" +
                                                          "Height: ${authBloc.user.height}\n" +
                                                          "Weight: ${authBloc.user.weight}\n" +
                                                          "Blood Type: ${authBloc.user.bloodType}\n" +
                                                          "Are You Organ Donar:${authBloc.user.isOrganDonor}\n" +
                                                          "Religion: ${authBloc.user.religion}\n" +
                                                          "Health Insurance: ${authBloc.user.hasHealthInsurance}\n" +
                                                          (authBloc.user
                                                                      .hasHealthInsurance ==
                                                                  "Yes"
                                                              ? "Health Insurance Name : ${authBloc.user.medicalAidName}\n"
                                                              : "") +
                                                          (authBloc.user
                                                                      .hasHealthInsurance ==
                                                                  "Yes"
                                                              ? "Health Insurance Number : ${authBloc.user.medicalAidNumber}\n"
                                                              : "") +
                                                          "Diabetes: ${authBloc.user.diabetes}\n" +
                                                          "Allergies: ${authBloc.user.allergies.join(", ")}\n" +
                                                          "Medical Condition/s: ${authBloc.user.medicalConditions.join(", ")}\n" +
                                                          "Your Medication: ${authBloc.user.medications.join(", ")}\n" +
                                                          "Additional Information: ${authBloc.user.additionalInfo}\n");
                                                    },
                                                    child: Container(
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        4.0),
                                                            color: Colors.white,
                                                            border: Border.all(
                                                                color: Color(
                                                                    0xb3000000))),
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                vertical: 15.0,
                                                                horizontal:
                                                                    20.0),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: <Widget>[
                                                            Icon(
                                                              FontAwesomeIcons
                                                                  .shareAlt,
                                                              size: 14.0,
                                                            ),
                                                            Padding(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                      horizontal:
                                                                          5.0),
                                                            ),
                                                            Text(
                                                              "Share",
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: TextStyle(
                                                                  color: Color(
                                                                      0xb3373a3c),
                                                                  fontSize:
                                                                      20.0),
                                                            ),
                                                          ],
                                                        )),
                                                  ),
                                                ),
                                                Container(
                                                  margin: EdgeInsets.only(
                                                      top: 20.0),
                                                  width: double.infinity,
                                                  child: Downloader(
                                                    title: 'Export PDF',
                                                    platform: Theme.of(context)
                                                        .platform,
                                                  ),
                                                )
                                              ],
                                            )
                                          : Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: <Widget>[
                                                Container(
                                                  child: RawMaterialButton(
                                                    onPressed: () {
                                                      Share.share("First Name: ${authBloc.user.firstName}\n" +
                                                          "Sur Name: ${authBloc.user.surName}\n" +
                                                          "Email: ${authBloc.user.email}\n" +
                                                          "Mobile Number: ${authBloc.user.mobileNumber}\n" +
                                                          "Image: ${Config.apiUrl + user.avatar}\n" +
                                                          "Date of Birth: ${f.format(user.dob.toLocal())}\n" +
                                                          "Social Security/Passport No: ${authBloc.user.identityNumber}\n" +
                                                          "Gender: ${authBloc.user.gender}\n" +
                                                          "Height: ${authBloc.user.height}\n" +
                                                          "Weight: ${authBloc.user.weight}\n" +
                                                          "Blood Type: ${authBloc.user.bloodType}\n" +
                                                          "Are You Organ Donar:${authBloc.user.isOrganDonor}\n" +
                                                          "Religion: ${authBloc.user.religion}\n" +
                                                          "Health Insurance: ${authBloc.user.hasHealthInsurance}\n" +
                                                          (authBloc.user
                                                                      .hasHealthInsurance ==
                                                                  "Yes"
                                                              ? "Health Insurance Name : ${authBloc.user.medicalAidName}\n"
                                                              : "") +
                                                          (authBloc.user
                                                                      .hasHealthInsurance ==
                                                                  "Yes"
                                                              ? "Health Insurance Number : ${authBloc.user.medicalAidNumber}\n"
                                                              : "") +
                                                          "Diabetes: ${authBloc.user.diabetes}\n" +
                                                          "Allergies: ${authBloc.user.allergies.join(", ")}\n" +
                                                          "Medical Condition/s: ${authBloc.user.medicalConditions.join(", ")}\n" +
                                                          "Your Medication: ${authBloc.user.medications.join(", ")}\n" +
                                                          "Additional Information: ${authBloc.user.additionalInfo}\n");
                                                    },
                                                    child: Container(
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        4.0),
                                                            color: Colors.white,
                                                            border: Border.all(
                                                                color: Color(
                                                                    0xb3000000))),
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                vertical: 15.0,
                                                                horizontal:
                                                                    20.0),
                                                        child: Row(
                                                          children: <Widget>[
                                                            Icon(
                                                              FontAwesomeIcons
                                                                  .shareAlt,
                                                              size: 14.0,
                                                            ),
                                                            Padding(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                      horizontal:
                                                                          5.0),
                                                            ),
                                                            Text(
                                                              "Share",
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: TextStyle(
                                                                  color: Color(
                                                                      0xb3373a3c),
                                                                  fontSize:
                                                                      20.0),
                                                            ),
                                                          ],
                                                        )),
                                                  ),
                                                ),
                                                ConstrainedBox(
                                                  constraints: BoxConstraints(
                                                      maxWidth: 200.0),
                                                  child: Downloader(
                                                    title: 'Export PDF',
                                                    platform: Theme.of(context)
                                                        .platform,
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
                      : Container()
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MultipleEntries extends StatefulWidget {
  final Function onAdded;
  final Function onRemoved;
  final String label;
  final String note;
  final String hintText;
  final String icon;
  final List<String> entries;

  MultipleEntries(
      {this.onAdded,
      this.onRemoved,
      this.label,
      this.note,
      this.hintText,
      this.entries,
      this.icon});

  @override
  _MultipleEntriesState createState() => _MultipleEntriesState();
}

class _MultipleEntriesState extends State<MultipleEntries> {
  List<String> entries = List();

  TextEditingController _textEditingController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    this.entries = widget.entries ?? [];
  }

  @override
  Widget build(BuildContext context) {
    // aTODO: implement build
    return Container(
      margin: EdgeInsets.only(bottom: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            padding: EdgeInsets.only(bottom: 10.0),
            child: Row(
              children: <Widget>[
                widget.icon != null
                    ? Container(
                        padding: EdgeInsets.only(right: 10.0),
                        child: SvgPicture.asset(widget.icon),
                      )
                    : Container(),
                Text(
                  widget.label,
                  style: TextStyle(color: Color(0xb3373a3c), fontSize: 16.0),
                ),
              ],
            ),
          ),
          Container(
              margin: EdgeInsets.only(bottom: 5.0),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Container(
                      child: TextFormField(
                        textCapitalization: TextCapitalization.words,
                        controller: _textEditingController,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color(0xfff6f6f6),
                          contentPadding: EdgeInsets.all(15.0),
                          hintText: widget.hintText,
                          hintStyle: TextStyle(
                            color: Color(0xff999999),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(4.0),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.0),
                  ),
                  RawMaterialButton(
                    onPressed: () {
                      if (_textEditingController.text == "") {
                        return;
                      }
                      if (entries == null) {
                        entries = List();
                      }
                      widget.onAdded(_textEditingController.text);
                      setState(() {
                        //entries.add(_textEditingController.text);
                        _textEditingController.text = "";
                      });
                    },
                    child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4.0),
                            color: Colors.white,
                            border: Border.all(color: Color(0x70373a3c))),
                        padding: EdgeInsets.symmetric(
                            vertical: 15.0, horizontal: 25.0),
                        child: Row(
                          children: <Widget>[
                            Icon(
                              Icons.add,
                              size: 15.0,
                            ),
                            Text(
                              "Add",
                              style: TextStyle(
                                  color: Color(0xB3000000), fontSize: 15.0),
                            ),
                          ],
                        )),
                  ),
                ],
              )),
          Container(
            padding: EdgeInsets.only(bottom: 10.0),
            child: Text(
              widget.note,
              style: TextStyle(color: Color(0xff818A91), fontSize: 14.0),
            ),
          ),
          entries != null
              ? Wrap(
                  children: entries.map((allergy) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Chip(
                        label: Text(allergy),
                        onDeleted: () {
                          widget.onRemoved(allergy);
                          setState(() {
                            entries.remove(allergy);
                          });
                        },
                      ),
                    );
                  }).toList(),
                )
              : Container()
        ],
      ),
    );
  }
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
          lastDate: DateTime.now(),
          initialDate: currentValue ?? DateTime.now(),
        );
      },
    ));
  }
}
