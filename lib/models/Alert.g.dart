// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Alert.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Alert _$AlertFromJson(Map<String, dynamic> json) {
  return Alert(
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      contacts: (json['contacts'] as List)
          ?.map((e) => e as Map<String, dynamic>)
          ?.toList(),
      location: json['location'] as Map<String, dynamic>)
    ..id = json['_id'] as String
    ..userId = json['userId'] as String
    ..type = json['type'] as String;
}

Map<String, dynamic> _$AlertToJson(Alert instance) => <String, dynamic>{
      '_id': instance.id,
      'createdAt': instance.createdAt?.toIso8601String(),
      'userId': instance.userId,
      'user': instance.user?.toJson(),
      'location': instance.location,
      'contacts': instance.contacts,
      'type': instance.type
    };
