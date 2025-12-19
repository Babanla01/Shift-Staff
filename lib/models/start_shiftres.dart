// To parse this JSON data, do
//
//     final startShift = startShiftFromJson(jsonString);

import 'dart:convert';

EndShift endShiftFromJson(String str) =>
    EndShift.fromJson(json.decode(str));

String endShiftToJson(StartShift data) =>
    json.encode(data.toJson());

class EndShift {
  EndShift({
    required this.attendance,
    required this.timeOut,
  });

  Attendance? attendance;
  bool timeOut;

  factory EndShift.fromJson(Map<String, dynamic> json) =>
      EndShift(
        attendance: json["attendance"] == null
            ? null
            : Attendance.fromJson(json["attendance"]),
        timeOut: json["clocked_out"],
      );

  Map<String, dynamic> toJson() => {
        "attendance": attendance == null
            ? null
            : attendance!.toJson(),
        "time_out": timeOut,
      };
}

StartShift startShiftFromJson(String str) =>
    StartShift.fromJson(json.decode(str));

String startShiftToJson(StartShift data) =>
    json.encode(data.toJson());

class StartShift {
  StartShift({
    required this.attendance,
    required this.clockIn,
  });

  Attendance? attendance;
  bool clockIn;

  factory StartShift.fromJson(Map<String, dynamic> json) =>
      StartShift(
        attendance: json["attendance"] == null
            ? null
            : Attendance.fromJson(json["attendance"]),
        clockIn: json["clocked_in"],
      );

  Map<String, dynamic> toJson() => {
        "attendance": attendance == null
            ? null
            : attendance!.toJson(),
        "clocked_in": clockIn,
      };
}

class Attendance {
  Attendance({
    required this.id,
    required this.day,
    required this.isAttended,
    required this.clockInTime,
    required this.clockOutTime,
    required this.startDateTime,
    required this.endDateTime,
    required this.dateTimeAdded,
    required this.isDeleted,
    required this.user,
    required this.shift,
    required this.note,
    required this.files,
  });

  int id;
  String day;
  bool isAttended;
  String? clockInTime;
  String? clockOutTime;
  DateTime? startDateTime;
  DateTime? endDateTime;
  DateTime? dateTimeAdded;
  bool isDeleted;
  int user;
  int shift;
  dynamic note;
  List<dynamic>? files;

  factory Attendance.fromJson(Map<String, dynamic> json) =>
      Attendance(
        id: json["id"],
        day: json["day"],
        isAttended: json["is_attended"],
        clockInTime: json["clock_in_time"],
        clockOutTime: json["clock_out_time"],
        startDateTime: json["start_date_time"] == null
            ? null
            : DateTime.parse(json["start_date_time"]),
        endDateTime: json["end_date_time"] == null
            ? null
            : DateTime.parse(json["end_date_time"]),
        dateTimeAdded: json["date_time_added"] == null
            ? null
            : DateTime.parse(json["date_time_added"]),
        isDeleted: json["is_deleted"],
        user: json["user"],
        shift: json["shift"],
        note: json["note"],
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
        "user": user,
        "shift": shift,
        "note": note,
        "files": files == null
            ? null
            : List<dynamic>.from(files!.map((x) => x)),
      };
}
