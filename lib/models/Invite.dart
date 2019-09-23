import 'package:json_annotation/json_annotation.dart';
import 'package:alert_app/models/User.dart';

/// This allows the `User` class to access private members in
/// the generated file. The value for this is *.g.dart, where
/// the star denotes the source file name.
part 'Invite.g.dart';

/// An annotation for the code generator to know that this class needs the
/// JSON serialization logic to be generated.


@JsonSerializable(explicitToJson: true)
class Invite {

  String _id;

  @JsonKey(name: '_id')
  String id;
  User user;
  User contact;
  String userId;
  String email;
  String password;
  String firstName;
  String status;
  String surName;
  String mobileNumber;
  String relationShip;

  Invite({
    this.userId,
    this.email,
    this.password,
    this.firstName,
    this.surName,
    this.mobileNumber,
    this.relationShip,
    this.status,
  });

  /// A necessary factory constructor for creating a new User instance
  /// from a map. Pass the map to the generated `_$UserFromJson()` constructor.
  /// The constructor is named after the source class, in this case, User.
  factory Invite.fromJson(Map<String, dynamic> json) => _$InviteFromJson(json);

  /// `toJson` is the convention for a class to declare support for serialization
  /// to JSON. The implementation simply calls the private, generated
  /// helper method `_$UserToJson`.
  Map<String, dynamic> toJson() => _$InviteToJson(this);
}
