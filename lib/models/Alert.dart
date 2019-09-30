import 'package:json_annotation/json_annotation.dart';
import 'package:alert_app/models/User.dart';

/// This allows the `User` class to access private members in
/// the generated file. The value for this is *.g.dart, where
/// the star denotes the source file name.
part 'Alert.g.dart';

@JsonSerializable(explicitToJson: true)
class Alert {


  @JsonKey(name: '_id')
  String id;

  DateTime createdAt;
  String userId;
  User user;

  Map<String, dynamic> location;
  List<Map<String, dynamic>> contacts;

  String type;
  Alert({this.user, this.createdAt, this.contacts, this.location});

  /// A necessary factory constructor for creating a new User instance
  /// from a map. Pass the map to the generated `_$UserFromJson()` constructor.
  /// The constructor is named after the source class, in this case, User.
  factory Alert.fromJson(Map<String, dynamic> json) => _$AlertFromJson(json);

  /// `toJson` is the convention for a class to declare support for serialization
  /// to JSON. The implementation simply calls the private, generated
  /// helper method `_$UserToJson`.
  Map<String, dynamic> toJson() => _$AlertToJson(this);
}