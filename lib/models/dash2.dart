// To parse this JSON data, do
//
//     final shiftResponse = shiftResponseFromJson(jsonString);

import 'dart:convert';

import 'package:shifty_app/models/sign_up_response.dart';

ShiftResponse shiftResponseFromJson(String str) =>
    ShiftResponse.fromJson(json.decode(str));

String shiftResponseToJson(ShiftResponse data) =>
    json.encode(data.toJson());

class ShiftResponse {
  ShiftResponse({
    required this.currentAttendance,
    required this.nextAttendance,
    required this.profile,
    required this.user,
  });

  TAttendance1? currentAttendance;
  TAttendance1? nextAttendance;
  Profile? profile;
  User? user;

  factory ShiftResponse.fromJson(
          Map<String, dynamic> json) =>
      ShiftResponse(
        currentAttendance:
            json["current_attendance"] == null
                ? null
                : TAttendance1.fromJson(
                    json["current_attendance"]),
        nextAttendance: json["next_attendance"] == null
            ? null
            : TAttendance1.fromJson(
                json["next_attendance"]),
        profile: json["profile"] == null
            ? null
            : Profile.fromJson(json["profile"]),
        user: json["user"] == null
            ? null
            : User.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "current_attendance": currentAttendance == null
            ? null
            : currentAttendance!.toJson(),
        "next_attendance": nextAttendance == null
            ? null
            : nextAttendance!.toJson(),
        "profile":
            profile == null ? null : profile!.toJson(),
        "user": user == null ? null : user!.toJson(),
      };
}

class TAttendance1 {
  TAttendance1({
    required this.id,
    required this.day,
    required this.isAttended,
    required this.clockInTime,
    required this.clockOutTime,
    required this.startDateTime,
    required this.endDateTime,
    required this.isDeleted,
    required this.clockedIn,
    required this.user,
    required this.shift,
    required this.facility,
    required this.files,
    required this.duration,
    this.isUnavailable,
  });

  int id;
  String day;
  bool isAttended;
  String? clockInTime;
  String? clockOutTime;
  DateTime? startDateTime;
  DateTime? endDateTime;
  bool isDeleted;
  bool clockedIn;
  int user;
  Shift1? shift;
  dynamic facility;
  List<dynamic>? files;
  double? duration;
  bool? isUnavailable;

  factory TAttendance1.fromJson(
          Map<String, dynamic> json) =>
      TAttendance1(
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
        isDeleted: json["is_deleted"],
        isUnavailable: json["is_unavailable"],
        clockedIn: json["clocked_in"] ?? false,
        user: json["user"],
        shift: json["shift"] == null
            ? null
            : Shift1.fromJson(json["shift"]),
        facility: json["facility"],
        files: json["files"] == null
            ? null
            : List<dynamic>.from(
                json["files"].map((x) => x)),
        duration: json["duration"] == null
            ? null
            : json["duration"].toDouble(),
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
        "duration": duration,
      };
}

class Shift1 {
  Shift1({
    required this.id,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.dayNum,
    required this.isDeleted,
    required this.period,
    required this.facility,
    required this.staffs,
  });

  int id;
  String day;
  String startTime;
  String endTime;
  int dayNum;
  bool isDeleted;
  String period;
  dynamic facility;
  List<int>? staffs;

  factory Shift1.fromJson(Map<String, dynamic> json) =>
      Shift1(
        id: json["id"],
        day: json["day"],
        startTime: json["start_time"],
        endTime: json["end_time"],
        dayNum: json["day_num"],
        isDeleted: json["is_deleted"],
        period: json["period"],
        facility: json["facility"],
        staffs: json["staffs"] == null
            ? null
            : List<int>.from(json["staffs"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "day": day,
        "start_time": startTime,
        "end_time": endTime,
        "day_num": dayNum,
        "is_deleted": isDeleted,
        "period": period,
        "facility": facility,
        "staffs": staffs == null
            ? null
            : List<dynamic>.from(staffs!.map((x) => x)),
      };
}

class Profile {
  Profile({
    required this.id,
    required this.picture,
    required this.gender,
    required this.isTemporaryPassword,
    required this.isDeleted,
    required this.isUpdated,
    required this.user,
    required this.facility,
  });

  int id;
  String picture;
  String gender;
  bool isTemporaryPassword;
  bool isDeleted;
  bool isUpdated;
  int user;
  int facility;

  factory Profile.fromJson(Map<String, dynamic> json) =>
      Profile(
        id: json["id"],
        picture: json["picture"],
        gender: json["gender"],
        isTemporaryPassword: json["is_temporary_password"],
        isDeleted: json["is_deleted"],
        isUpdated: json["is_updated"],
        user: json["user"],
        facility: json["facility"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "picture": picture,
        "gender": gender,
        "is_temporary_password": isTemporaryPassword,
        "is_deleted": isDeleted,
        "is_updated": isUpdated,
        "user": user,
        "facility": facility,
      };
}
