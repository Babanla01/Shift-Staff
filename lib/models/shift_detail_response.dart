// To parse this JSON data, do
//
//     final shiftDetailResponse = shiftDetailResponseFromJson(jsonString);

import 'dart:convert';

ShiftDetailResponse shiftDetailResponseFromJson(
        String str) =>
    ShiftDetailResponse.fromJson(json.decode(str));

String shiftDetailResponseToJson(
        ShiftDetailResponse data) =>
    json.encode(data.toJson());

class ShiftDetailResponse {
  ShiftDetailResponse({
    required this.id,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.dateTimeAdded,
    required this.dayNum,
    required this.isDeleted,
    required this.period,
    required this.staffs,
  });

  int id;
  String day;
  String startTime;
  String endTime;
  DateTime? dateTimeAdded;
  int dayNum;
  bool isDeleted;
  String period;
  List<int>? staffs;

  factory ShiftDetailResponse.fromJson(
          Map<String, dynamic> json) =>
      ShiftDetailResponse(
        id: json["id"],
        day: json["day"],
        startTime: json["start_time"],
        endTime: json["end_time"],
        dateTimeAdded: json["date_time_added"] == null
            ? null
            : DateTime.parse(json["date_time_added"]),
        dayNum: json["day_num"],
        isDeleted: json["is_deleted"],
        period: json["period"],
        staffs: json["staffs"] == null
            ? null
            : List<int>.from(json["staffs"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "day": day,
        "start_time": startTime,
        "end_time": endTime,
        "date_time_added": dateTimeAdded == null
            ? null
            : dateTimeAdded!.toIso8601String(),
        "day_num": dayNum,
        "is_deleted": isDeleted,
        "period": period,
        "staffs": staffs == null
            ? null
            : List<dynamic>.from(staffs!.map((x) => x)),
      };
}
