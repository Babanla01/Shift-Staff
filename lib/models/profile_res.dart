import 'dart:convert';

import 'package:shifty_app/models/sign_up_response.dart';

Profile profileFromJson(String str) => Profile.fromJson(json.decode(str));

String profileToJson(Profile data) => json.encode(data.toJson());

class Profile {
  String? status;
  String? token;  // Added back token field
  ProfileClass? profile;
  User user;

  Profile({
    this.status,
    this.token,  // Added to constructor
    this.profile,
    required this.user,
  });

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
    status: json["status"],
    token: json["token"],  // Added token parsing
    profile: json["profile"] == null
        ? null
        : ProfileClass.fromJson(json["profile"]),
    user: User.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    if (status != null) "status": status,
    if (token != null) "token": token,  // Added token serialization
    if (profile != null) "profile": profile?.toJson(),
    "user": user.toJson(),
  };
}

class ProfileClass {
  int id;
  String? picture;
  String? gender;
  bool isTemporaryPassword;
  bool isDeleted;
  bool isUpdated;
  int user;

  ProfileClass({
    required this.id,
    this.picture,
    this.gender,
    required this.isTemporaryPassword,
    required this.isDeleted,
    required this.isUpdated,
    required this.user,
  });

  factory ProfileClass.fromJson(Map<String, dynamic> json) => ProfileClass(
    id: json["id"],
    picture: json["picture"],
    gender: json["gender"],
    isTemporaryPassword: json["is_temporary_password"],
    isDeleted: json["is_deleted"],
    isUpdated: json["is_updated"] ?? false,
    user: json["user"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "picture": picture,
    "gender": gender,
    "is_temporary_password": isTemporaryPassword,
    "is_deleted": isDeleted,
    "is_updated": isUpdated,
    "user": user,
  };
}