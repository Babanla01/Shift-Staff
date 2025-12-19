// To parse this JSON data, do
//
//     final profileUpdateResponse = profileUpdateResponseFromJson(jsonString);

import 'dart:convert';

import 'package:shifty_app/models/profile_res.dart';

import 'sign_up_response.dart';

ProfileUpdateResponse profileUpdateResponseFromJson(
        String str) =>
    ProfileUpdateResponse.fromJson(json.decode(str));

String profileUpdateResponseToJson(
        ProfileUpdateResponse data) =>
    json.encode(data.toJson());

class ProfileUpdateResponse {
  ProfileUpdateResponse({
    required this.profile,
    required this.user,
  });

  Profile? profile;
  User? user;

  factory ProfileUpdateResponse.fromJson(
          Map<String, dynamic> json) =>
      ProfileUpdateResponse(
        profile: json["profile"] == null
            ? null
            : Profile.fromJson(json["profile"]),
        user: json["user"] == null
            ? null
            : User.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "profile":
            profile == null ? null : profile!.toJson(),
        "user": user == null ? null : user!.toJson(),
      };
}
