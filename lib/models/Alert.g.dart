// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Alert.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Alert _$AlertFromJson(Map<String, dynamic> json) {
  return Alert()
    ..id = json['_id'] as String
    ..createdAt = json['createdAt'] == null
        ? null
        : DateTime.parse(json['createdAt'] as String)
    ..userId = json['userId'] as String
    ..location = json['location'] as Map<String, dynamic>
    ..contacts = (json['contacts'] as List)
        ?.map((e) => e as Map<String, dynamic>)
        ?.toList();
}

Map<String, dynamic> _$AlertToJson(Alert instance) => <String, dynamic>{
      '_id': instance.id,
      'createdAt': instance.createdAt?.toIso8601String(),
      'userId': instance.userId,
      'location': instance.location,
      'contacts': instance.contacts
    };
