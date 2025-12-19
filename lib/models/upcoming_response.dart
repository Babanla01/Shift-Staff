// To parse this JSON data, do
//
//     final upcommingResponse = upcommingResponseFromJson(jsonString);

import 'dart:convert';

import 'package:shifty_app/models/dash2.dart';

UpcommingResponse upcommingResponseFromJson(String str) =>
    UpcommingResponse.fromJson(json.decode(str));

String upcommingResponseToJson(UpcommingResponse data) =>
    json.encode(data.toJson());

class UpcommingResponse {
  UpcommingResponse({
    this.upcomingAttendance,
    this.hasNext,
  });

  List<UpcomingAttendance>? upcomingAttendance;
  bool? hasNext;

  factory UpcommingResponse.fromJson(
          Map<String, dynamic> json) =>
      UpcommingResponse(
        upcomingAttendance: json["upcoming_attendance"] ==
                null
            ? List<UpcomingAttendance>.from(
                json["attendances"].map(
                    (x) => UpcomingAttendance.fromJson(x)))
            : List<UpcomingAttendance>.from(
                json["upcoming_attendance"].map(
                    (x) => UpcomingAttendance.fromJson(x))),
        hasNext: json["has_next"],
      );

  Map<String, dynamic> toJson() => {
        "upcoming_attendance": upcomingAttendance == null
            ? null
            : List<dynamic>.from(
                upcomingAttendance!.map((x) => x.toJson())),
        "has_next": hasNext,
      };
}

class UpcomingAttendance {
  UpcomingAttendance({
    this.id,
    this.day,
    this.isAttended,
    this.clockInTime,
    this.clockOutTime,
    this.startDateTime,
    this.endDateTime,
    this.isDeleted,
    this.clockedIn,
    this.user,
    this.shift,
    this.facility,
    this.files,
    this.isUnavailable,
  });

  int? id;
  String? day;
  bool? isAttended;
  String? clockInTime;
  String? clockOutTime;
  DateTime? startDateTime;
  DateTime? endDateTime;
  bool? isDeleted;
  bool? clockedIn;
  int? user;
  Shift1? shift;
  dynamic facility;
  List<dynamic>? files;
  bool? isUnavailable;

  factory UpcomingAttendance.fromJson(
          Map<String, dynamic> json) =>
      UpcomingAttendance(
        id: json["id"],
        day: json["day"],
        isAttended: json["is_attended"],
        clockInTime: json["clock_in_time"],
        clockOutTime: json["clock_out_time"],
        isUnavailable: json["is_unavailable"],
        startDateTime: json["start_date_time"] == null
            ? null
            : DateTime.parse(json["start_date_time"]),
        endDateTime: json["end_date_time"] == null
            ? null
            : DateTime.parse(json["end_date_time"]),
        isDeleted: json["is_deleted"],
        clockedIn: json["clocked_in"],
        user: json["user"],
        shift: json["shift"].runtimeType == int ||
                json["shift"] == null
            ? null
            : Shift1.fromJson(json["shift"]),
        facility: json["facility"],
        files: json["files"] == null
            ? null
            : List<dynamic>.from(
                json["files"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "day": day,
        "is_attended": isAttended,
        "clock_in_time": clockInTime,
        "clock_out_time": clockOutTime,
        "start_date_time": startDateTime == null
            ? null
            : startDateTime!.toIso8601String(),
        "end_date_time": endDateTime == null
            ? null
            : endDateTime!.toIso8601String(),
        "is_deleted": isDeleted,
        "clocked_in": clockedIn,
        "user": user,
        "shift": shift == null ? null : shift!.toJson(),
        "facility": facility,
        "files": files == null
            ? null
            : List<dynamic>.from(files!.map((x) => x)),
      };
}
