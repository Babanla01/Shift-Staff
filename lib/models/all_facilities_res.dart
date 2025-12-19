// To parse this JSON data, do
//
//     final allFacilities = allFacilitiesFromJson(jsonString);

import 'dart:convert';

AllFacilities allFacilitiesFromJson(String str) =>
    AllFacilities.fromJson(json.decode(str));

String allFacilitiesToJson(AllFacilities data) =>
    json.encode(data.toJson());

class AllFacilities {
  AllFacilities({
    required this.facilities,
  });

  List<Facility>? facilities;

  factory AllFacilities.fromJson(
          Map<String, dynamic> json) =>
      AllFacilities(
        facilities: json["facilities"] == null
            ? null
            : List<Facility>.from(json["facilities"]
                .map((x) => Facility.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "facilities": facilities == null
            ? null
            : List<dynamic>.from(
                facilities!.map((x) => x.toJson())),
      };
}

class Facility {
  Facility({
    required this.id,
    required this.name,
    required this.location,
    required this.facilityId,
    required this.user,
  });

  int id;
  String name;
  String location;
  int? facilityId;
  List<int>? user;

  factory Facility.fromJson(Map<String, dynamic> json) =>
      Facility(
        id: json["id"],
        name: json["name"],
        location: json["location"],
        facilityId: json["facility_id"],
        user: json["user"] == null
            ? null
            : List<int>.from(json["user"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "location": location,
        "facility_id": facilityId,
        "user": user == null
            ? null
            : List<dynamic>.from(user!.map((x) => x)),
      };
}
