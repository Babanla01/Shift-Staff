// To parse this JSON data, do
//
//     final currentResponse = currentResponseFromJson(jsonString);

import 'dart:convert';

import 'package:shifty_app/models/dash2.dart';

CurrentResponse currentResponseFromJson(String str) =>
    CurrentResponse.fromJson(json.decode(str));

String currentResponseToJson(CurrentResponse data) =>
    json.encode(data.toJson());

class CurrentResponse {
  CurrentResponse({
    required this.currentAttendance,
  });

  TAttendance1? currentAttendance;

  factory CurrentResponse.fromJson(
          Map<String, dynamic> json) =>
      CurrentResponse(
        currentAttendance:
            json["current_attendance"] == false
                ? null
                : TAttendance1.fromJson(
                    json["current_attendance"]),
      );

  Map<String, dynamic> toJson() => {
        "current_attendance": currentAttendance == null
            ? null
            : currentAttendance!.toJson(),
      };
}





// To parse this JSON data, do
//
//     final nextResponse = nextResponseFromJson(jsonString);


NextResponse nextResponseFromJson(String str) => NextResponse.fromJson(json.decode(str));

String nextResponseToJson(NextResponse data) => json.encode(data.toJson());

class NextResponse {
    NextResponse({
        required this.nextAttendance,
    });

   TAttendance1? nextAttendance;

    factory NextResponse.fromJson(Map<String, dynamic> json) => NextResponse(
        nextAttendance: json["next_attendance"] == false ? null : TAttendance1.fromJson(json["next_attendance"]),
    );

    Map<String, dynamic> toJson() => {
        "next_attendance": nextAttendance == null ? null : nextAttendance!.toJson(),
    };
}
