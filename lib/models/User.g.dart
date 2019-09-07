// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'User.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) {
  return User(
      id: json['id'] as String,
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
      medicalCondition:
          (json['medicalCondition'] as List)?.map((e) => e as String)?.toList(),
      medication:
          (json['medication'] as List)?.map((e) => e as String)?.toList(),
      additionalInfo: json['additionalInfo'] as String)
    ..avatar = json['avatar'] as String;
}

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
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
      'medicalAidNumber': instance.medicalAidNumber,
      'diabetes': instance.diabetes,
      'allergies': instance.allergies,
      'medicalCondition': instance.medicalCondition,
      'medication': instance.medication,
      'additionalInfo': instance.additionalInfo,
      'avatar': instance.avatar
    };
