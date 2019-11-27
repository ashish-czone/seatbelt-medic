import 'package:json_annotation/json_annotation.dart';

/// This allows the `User` class to access private members in
/// the generated file. The value for this is *.g.dart, where
/// the star denotes the source file name.
part 'User.g.dart';

/// An annotation for the code generator to know that this class needs the
/// JSON serialization logic to be generated.
@JsonSerializable(explicitToJson: true)
class SocialAccount{

  String accountId;
  String token;
  String secret;
  DateTime expiry;
  String type;

  SocialAccount({this.accountId, this.token, this.secret, this.expiry, this.type});

  /// A necessary factory constructor for creating a new User instance
  /// from a map. Pass the map to the generated `_$UserFromJson()` constructor.
  /// The constructor is named after the source class, in this case, User.
  factory SocialAccount.fromJson(Map<String, dynamic> json) => _$SocialAccountFromJson(json);

  /// `toJson` is the convention for a class to declare support for serialization
  /// to JSON. The implementation simply calls the private, generated
  /// helper method `_$UserToJson`.
  Map<String, dynamic> toJson() => _$SocialAccountToJson(this);
}

@JsonSerializable(explicitToJson: true)
class User {

  @JsonKey(name: '_id')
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
  bool isReceivingAlertEnabled = true;
  bool isSendingAlertEnabled = true;
  bool isImpactDetectionEnabled = false;
  bool isVibrationEnabled = true;
  int alertTimer = 5;
  String medicalAidNumber;
  String diabetes;
  List<String> allergies = List();
  List<String> medicalConditions = List();
  List<String> medications = List();
  String additionalInfo;
  String avatar;
  SocialAccount socialAccount;
  String receiveNotificationSetting;

  String country;
  DateTime purchaseCodeValidated;
  DateTime termsAccepted;
  DateTime profileAdded;
  bool profileUpdated = false;

  @JsonKey(defaultValue: false)
  bool limitedAccess = false;

  User({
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
  this.medicalConditions,
  this.medications,
  this.additionalInfo,
  this.socialAccount,
  this.profileAdded,
  this.termsAccepted,
  this.purchaseCodeValidated,
  this.country,
  this.avatar,
  this.receiveNotificationSetting,
  this.isReceivingAlertEnabled,
  this.isSendingAlertEnabled,
  this.isVibrationEnabled,
  this.isImpactDetectionEnabled,
  this.alertTimer,
  this.limitedAccess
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
