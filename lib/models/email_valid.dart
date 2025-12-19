// To parse this JSON data, do
//
//     final emailValidationResponse = emailValidationResponseFromJson(jsonString);

import 'dart:convert';

EmailValidationResponse emailValidationResponseFromJson(
        String str) =>
    EmailValidationResponse.fromJson(json.decode(str));

String emailValidationResponseToJson(
        EmailValidationResponse data) =>
    json.encode(data.toJson());

class EmailValidationResponse {
  EmailValidationResponse({
  required this.userExist,
  });

  bool userExist;

  factory EmailValidationResponse.fromJson(
          Map<String, dynamic> json) =>
      EmailValidationResponse(
        userExist: json["user_exist"],
      );

  Map<String, dynamic> toJson() => {
        "user_exist": userExist,
      };
}
