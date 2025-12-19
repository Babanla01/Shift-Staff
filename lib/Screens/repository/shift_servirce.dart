import 'dart:developer';

import '../../models/data_model.dart';
import '../../utils/constant_helper.dart';
import '../../utils/storage_util.dart';

import 'package:http/http.dart' as http;

class ShiftService {
  String token = StorageUtil.getString(key: 'token');
  Future<DataModel> getStaffDashboard() async {
    String endpoint = "staff/dashboard";
    final request = http.MultipartRequest(
      "GET",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers['Accept'] = "application/json";
    request.headers['Authorization'] = 'token $token';
    request.headers["content-type"] = "application/json";

    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);
      log("${data.reasonPhrase}   Because of why");

      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  Future<DataModel> getCurrentAttendance() async {
    String endpoint = "staff/current-attendance";
    final request = http.MultipartRequest(
      "GET",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers['Accept'] = "application/json";
    request.headers['Authorization'] = 'token $token';
    request.headers["content-type"] = "application/json";

    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);
      log("${data.reasonPhrase}   Because of why");

      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  Future<DataModel> getNextAttendance() async {
    String endpoint = "staff/next-attendance";
    final request = http.MultipartRequest(
      "GET",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers['Accept'] = "application/json";
    request.headers['Authorization'] = 'token $token';
    request.headers["content-type"] = "application/json";

    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);
      log("${data.reasonPhrase}   Because of why");

      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  Future<DataModel> getPastShift() async {
    String endpoint = "staff/past-attendance?page=1";
    final request = http.MultipartRequest(
      "GET",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers['Accept'] = "application/json";
    request.headers['Authorization'] = 'token $token';
    // request.headers["content-type"] = "multipart/form-data";

    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);

      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  Future<DataModel> getUpcomingShift(int? i) async {
    String endpoint = "staff/upcoming-attendance?page=${1}";
    final request = http.MultipartRequest(
      "GET",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers['Accept'] = "application/json";
    request.headers['Authorization'] = 'token $token';
    // request.headers["content-type"] = "multipart/form-data";

    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);

      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  Future<DataModel> getShiftDetail(String id) async {
    String endpoint = "staff/shift/$id";
    final request = http.MultipartRequest(
      "GET",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers['Accept'] = "application/json";
    request.headers['Authorization'] = 'token $token';

    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);

      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  Future<DataModel> startAttendance(String id) async {
    log('Starting ===>$id');
    String endpoint = "staff/start/attendance?attendance_id=$id";
    // ?attendance_id=$id
    final request = http.MultipartRequest(
      "GET",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers["content-type"] = "multipart/form-data";

    request.headers['Authorization'] = 'token $token';
    // request fields/bdy
    // request.fields['attendance_id'] = id;
    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);
      // log("${data.body}  Trying to start");
      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  Future<DataModel> stopAttendance(String id) async {
    String endpoint =
        "staff/end/attendance?attendance_id=$id";
    final request = http.MultipartRequest(
      "GET",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers["content-type"] = "multipart/form-data";

    request.headers['Authorization'] = 'token $token';
    // request fields/bdy
    // request.fields['attendance_id'] = id;
    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);
      // log(data.body.toString());
      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  Future<DataModel> unavailable(String id) async {
    String endpoint =
        "staff/attendance/unavailable?attendance_id=$id";
    final request = http.MultipartRequest(
      "GET",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers["content-type"] = "multipart/form-data";

    request.headers['Authorization'] = 'token $token';
    // request fields/bdy
    // request.fields['attendance_id'] = id;
    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);
      // log(data.body.toString());
      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  Future<DataModel> filterAttendance(String filt) async {
    String endpoint = "staff/attendance/filter?$filt";
    final request = http.MultipartRequest(
      "GET",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers["content-type"] = "multipart/form-data";

    request.headers['Authorization'] = 'token $token';
    // request fields/bdy
    // request.fields['attendance_id'] = id;
    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);
      log("${data.body}Filtered");
      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }
}
