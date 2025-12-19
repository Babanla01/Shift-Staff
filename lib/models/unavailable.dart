// To parse this JSON data, do
//
//     final unavailable = unavailableFromJson(jsonString);

import 'dart:convert';

Unavailable? unavailableFromJson(String str) =>
    Unavailable.fromJson(json.decode(str));

String unavailableToJson(Unavailable? data) =>
    json.encode(data!.toJson());

class Unavailable {
  Unavailable({
    required this.success,
  });

  bool? success;

  factory Unavailable.fromJson(Map<String, dynamic> json) =>
      Unavailable(
        success: json["success"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
      };
}
