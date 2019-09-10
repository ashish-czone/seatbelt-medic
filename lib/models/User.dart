import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'dart:io';

/// This allows the `User` class to access private members in
/// the generated file. The value for this is *.g.dart, where
/// the star denotes the source file name.
part 'User.g.dart';

/// An annotation for the code generator to know that this class needs the
/// JSON serialization logic to be generated.
@JsonSerializable(explicitToJson: true)

class SocialAccount{

  String id;
  String token;
  DateTime expiry;

  SocialAccount({this.id, this.token, this.expiry});
}

class User {
  String id;
  String email;
  String password;
  String firstName;
  String surName;
  String mobileNumber;
  DateTime dob;
  String identityNumber;
  String gender;
  String height;
  String weight;
  String bloodType;
  String isOrganDonor;
  String religion;
  String hasHealthInsurance;
  String medicalAidName;
  String medicalAidNumber;
  String diabetes;
  List<String> allergies = List();
  List<String> medicalCondition = List();
  List<String> medication = List();
  String additionalInfo;
  String avatar;
  SocialAccount fbAccount;
  Map<String, dynamic> settings = Map();
  String country;
  DateTime purchaseCodeValidated;

  User({
  this.id,
  this.email,
  this.password,
  this.firstName,
  this.surName,
  this.mobileNumber,
  this.dob,
  this.identityNumber,
  this.gender,
  this.height,
  this.weight,
  this.bloodType,
  this.isOrganDonor,
  this.religion,
  this.hasHealthInsurance,
  this.medicalAidName,
  this.medicalAidNumber,
  this.diabetes,
  this.allergies,
  this.medicalCondition,
  this.medication,
  this.additionalInfo,
  this.fbAccount
  });

  /// A necessary factory constructor for creating a new User instance
  /// from a map. Pass the map to the generated `_$UserFromJson()` constructor.
  /// The constructor is named after the source class, in this case, User.
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  /// `toJson` is the convention for a class to declare support for serialization
  /// to JSON. The implementation simply calls the private, generated
  /// helper method `_$UserToJson`.
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
