// To parse this JSON data, do
//
//
import 'dart:convert';

SignUpStaffResponse signUpStaffResponseFromJson(String str) =>
    SignUpStaffResponse.fromJson(json.decode(str));

String signUpStaffResponseToJson(SignUpStaffResponse data) =>
    json.encode(data.toJson());

class SignUpStaffResponse {
  SignUpStaffResponse({
    required this.status,
    required this.the6Digits,
    required this.token,
    required this.user,
  });

  String? status;
  String? the6Digits;
  String token;
  User? user;

  factory SignUpStaffResponse.fromJson(Map<String, dynamic> json) =>
      SignUpStaffResponse(
        status: json["status"],
        the6Digits: json["6_digits"],
        token: json["token"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "6_digits": the6Digits,
        "token": token,
        "user": user == null ? null : user!.toJson(),
      };
}

class User {
  User(
      {required this.email,
      required this.id,
      required this.firstName,
      required this.lastName
      // required this.isStaff,
      // required this.isSuperuser,
      });

  String email;
  int id;
  String firstName;
  String lastName;
  // bool isStaff;
  // bool isSuperuser;

  factory User.fromJson(Map<String, dynamic> json) => User(
        email: json["email"],
        id: json["id"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        // isStaff: json["is_staff"],
        // isSuperuser: json["is_superuser"],
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        // "is_staff": isStaff,
        // "is_superuser": isSuperuser,
      };
}
