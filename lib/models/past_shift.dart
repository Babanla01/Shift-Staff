// To parse this JSON data, do
//
//     final pastShift = pastShiftFromJson(jsonString);

import 'dart:convert';

import 'package:shifty_app/models/upcoming_response.dart';

PastShift pastShiftFromJson(String str) =>
    PastShift.fromJson(json.decode(str));

String pastShiftToJson(PastShift data) =>
    json.encode(data.toJson());

class PastShift {
  PastShift({
    required this.pastShift,
  });

  List<UpcomingAttendance>? pastShift;

  factory PastShift.fromJson(Map<String, dynamic> json) =>
      PastShift(
        pastShift: json["past_attendance"] == null
            ? null
            : List<UpcomingAttendance>.from(
                json["past_attendance"].map(
                    (x) => UpcomingAttendance.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "past_attendance": pastShift == null
            ? null
            : List<UpcomingAttendance>.from(
                pastShift!.map((x) => x.toJson())),
      };
}
