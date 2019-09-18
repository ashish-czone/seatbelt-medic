// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Invite.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Invite _$InviteFromJson(Map<String, dynamic> json) {
  return Invite(
      userId: json['userId'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      firstName: json['firstName'] as String,
      surName: json['surName'] as String,
      mobileNumber: json['mobileNumber'] as String,
      relationShip: json['relationShip'] as String,
      status: json['status'] as String)
    ..id = json['_id'] as String;
}

Map<String, dynamic> _$InviteToJson(Invite instance) => <String, dynamic>{
      '_id': instance.id,
      'userId': instance.userId,
      'email': instance.email,
      'password': instance.password,
      'firstName': instance.firstName,
      'status': instance.status,
      'surName': instance.surName,
      'mobileNumber': instance.mobileNumber,
      'relationShip': instance.relationShip
    };
