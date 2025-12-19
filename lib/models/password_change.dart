// To parse this JSON data, do
//
//     final passwordChange = passwordChangeFromJson(jsonString);

import 'dart:convert';

PasswordChange passwordChangeFromJson(String str) =>
    PasswordChange.fromJson(json.decode(str));

String passwordChangeToJson(PasswordChange data) =>
    json.encode(data.toJson());

class PasswordChange {
  PasswordChange({
   required this.status,
   required this.the6Digits,
  });

  String status;
  String the6Digits;

  factory PasswordChange.fromJson(
          Map<String, dynamic> json) =>
      PasswordChange(
        status: json["status"],
        the6Digits: json["6_digits"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "6_digits": the6Digits,
      };
}
