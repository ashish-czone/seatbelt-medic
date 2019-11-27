// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'User.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SocialAccount _$SocialAccountFromJson(Map<String, dynamic> json) {
  return SocialAccount(
      accountId: json['accountId'] as String,
      token: json['token'] as String,
      secret: json['secret'] as String,
      expiry: json['expiry'] == null
          ? null
          : DateTime.parse(json['expiry'] as String),
      type: json['type'] as String);
}

Map<String, dynamic> _$SocialAccountToJson(SocialAccount instance) =>
    <String, dynamic>{
      'accountId': instance.accountId,
      'token': instance.token,
      'secret': instance.secret,
      'expiry': instance.expiry?.toIso8601String(),
      'type': instance.type
    };

User _$UserFromJson(Map<String, dynamic> json) {
  return User(
      email: json['email'] as String,
      password: json['password'] as String,
      firstName: json['firstName'] as String,
      surName: json['surName'] as String,
      mobileNumber: json['mobileNumber'] as String,
      dob: json['dob'] == null ? null : DateTime.parse(json['dob'] as String),
      identityNumber: json['identityNumber'] as String,
      gender: json['gender'] as String,
      height: json['height'] as String,
      weight: json['weight'] as String,
      bloodType: json['bloodType'] as String,
      isOrganDonor: json['isOrganDonor'] as String,
      religion: json['religion'] as String,
      hasHealthInsurance: json['hasHealthInsurance'] as String,
      medicalAidName: json['medicalAidName'] as String,
      medicalAidNumber: json['medicalAidNumber'] as String,
      diabetes: json['diabetes'] as String,
      allergies: (json['allergies'] as List)?.map((e) => e as String)?.toList(),
      medicalConditions: (json['medicalConditions'] as List)
          ?.map((e) => e as String)
          ?.toList(),
      medications:
          (json['medications'] as List)?.map((e) => e as String)?.toList(),
      additionalInfo: json['additionalInfo'] as String,
      socialAccount: json['socialAccount'] == null
          ? null
          : SocialAccount.fromJson(
              json['socialAccount'] as Map<String, dynamic>),
      profileAdded: json['profileAdded'] == null
          ? null
          : DateTime.parse(json['profileAdded'] as String),
      termsAccepted: json['termsAccepted'] == null
          ? null
          : DateTime.parse(json['termsAccepted'] as String),
      purchaseCodeValidated: json['purchaseCodeValidated'] == null
          ? null
          : DateTime.parse(json['purchaseCodeValidated'] as String),
      country: json['country'] as String,
      avatar: json['avatar'] as String,
      receiveNotificationSetting: json['receiveNotificationSetting'] as String,
      isReceivingAlertEnabled: json['isReceivingAlertEnabled'] as bool,
      isSendingAlertEnabled: json['isSendingAlertEnabled'] as bool,
      isVibrationEnabled: json['isVibrationEnabled'] as bool,
      isImpactDetectionEnabled: json['isImpactDetectionEnabled'] as bool,
      alertTimer: json['alertTimer'] as int,
      limitedAccess: json['limitedAccess'] as bool ?? false)
    ..id = json['_id'] as String
    ..profileUpdated = json['profileUpdated'] as bool;
}

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      '_id': instance.id,
      'email': instance.email,
      'password': instance.password,
      'firstName': instance.firstName,
      'surName': instance.surName,
      'mobileNumber': instance.mobileNumber,
      'dob': instance.dob?.toIso8601String(),
      'identityNumber': instance.identityNumber,
      'gender': instance.gender,
      'height': instance.height,
      'weight': instance.weight,
      'bloodType': instance.bloodType,
      'isOrganDonor': instance.isOrganDonor,
      'religion': instance.religion,
      'hasHealthInsurance': instance.hasHealthInsurance,
      'medicalAidName': instance.medicalAidName,
      'isReceivingAlertEnabled': instance.isReceivingAlertEnabled,
      'isSendingAlertEnabled': instance.isSendingAlertEnabled,
      'isImpactDetectionEnabled': instance.isImpactDetectionEnabled,
      'isVibrationEnabled': instance.isVibrationEnabled,
      'alertTimer': instance.alertTimer,
      'medicalAidNumber': instance.medicalAidNumber,
      'diabetes': instance.diabetes,
      'allergies': instance.allergies,
      'medicalConditions': instance.medicalConditions,
      'medications': instance.medications,
      'additionalInfo': instance.additionalInfo,
      'avatar': instance.avatar,
      'socialAccount': instance.socialAccount?.toJson(),
      'receiveNotificationSetting': instance.receiveNotificationSetting,
      'country': instance.country,
      'purchaseCodeValidated':
          instance.purchaseCodeValidated?.toIso8601String(),
      'termsAccepted': instance.termsAccepted?.toIso8601String(),
      'profileAdded': instance.profileAdded?.toIso8601String(),
      'profileUpdated': instance.profileUpdated,
      'limitedAccess': instance.limitedAccess
    };
