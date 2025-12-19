// To parse this JSON data, do
//
//     final loginResponse = loginResponseFromJson(jsonString);

import 'dart:convert';

import 'package:shifty_app/models/sign_up_response.dart';

LoginResponse loginResponseFromJson(String str) =>
    LoginResponse.fromJson(json.decode(str));

String loginResponseToJson(LoginResponse data) =>
    json.encode(data.toJson());

class LoginResponse {
  LoginResponse({
    required this.token,
    required this.user,
    required this.profileUpdated,
  });

  String token;
  User? user;
  bool profileUpdated;

  factory LoginResponse.fromJson(
          Map<String, dynamic> json) =>
      LoginResponse(
        token: json["token"],
        user: json["user"] == null
            ? null
            : User.fromJson(json["user"]),
        profileUpdated: json["profile_updated"],
      );

  Map<String, dynamic> toJson() => {
        "token": token,
        "user": user == null ? null : user!.toJson(),
        "profile_updated": profileUpdated,
      };
}

