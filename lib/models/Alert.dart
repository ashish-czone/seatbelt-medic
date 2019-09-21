import 'package:json_annotation/json_annotation.dart';

/// This allows the `User` class to access private members in
/// the generated file. The value for this is *.g.dart, where
/// the star denotes the source file name.
part 'Alert.g.dart';

@JsonSerializable(explicitToJson: true)
class Alert {

  String _id;

  @JsonKey(name: '_id')
  String id;

  DateTime createdAt;
  String userId;
  Map<String, dynamic> location;
  List<Map<String, dynamic>> contacts;

  Alert();

  /// A necessary factory constructor for creating a new User instance
  /// from a map. Pass the map to the generated `_$UserFromJson()` constructor.
  /// The constructor is named after the source class, in this case, User.
  factory Alert.fromJson(Map<String, dynamic> json) => _$AlertFromJson(json);

  /// `toJson` is the convention for a class to declare support for serialization
  /// to JSON. The implementation simply calls the private, generated
  /// helper method `_$UserToJson`.
  Map<String, dynamic> toJson() => _$AlertToJson(this);
}