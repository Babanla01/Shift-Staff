import 'dart:developer';

import 'package:shifty_app/models/data_model.dart';
import 'package:shifty_app/utils/constant_helper.dart';
import 'package:http/http.dart' as http;
import 'package:shifty_app/utils/storage_util.dart';

class AuthService {
  Future<DataModel> emailValid(String email) async {
    String endpoint = "auth/check-email";
    final request = http.MultipartRequest(
      "POST",       
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers["content-type"] = "multipart/form-data";
    // request fields/bdy
    request.fields['email'] = email;
    request.fields['is_staff'] = '1';
    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);
      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  Future<DataModel> createUser({
    required String email,
    required String first_name,
    required String last_name,
    required String password,
  }) async {
    //
    String endpoint = "user/create";
    final request = http.MultipartRequest(
      "POST",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers["content-type"] = "multipart/form-data";
    // request fields/bdy
    request.fields['email'] = email;
    request.fields['password'] = password;
    // request.fields['first_name'] = first_name;
    // request.fields['last_name'] = last_name;
    // request.fields['username'] = last_name;
    request.fields['is_staff'] = '1';
    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);
      log('${data.body} Sign Up');
      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  Future<DataModel> updateProfile({
    required String email,
    required String first_name,
    required String last_name,
    required String gender,
     String ?picture,
    required String facility,
  }) async {
    String token = StorageUtil.getString(key: 'token');

    //
    String endpoint = "staff/profile/update";
    final request = http.MultipartRequest(
      "POST",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers["content-type"] = "multipart/form-data";

    request.headers['Authorization'] = 'token $token';
    // request fields/bdy
    request.fields['email'] = email;
    request.fields['first_name'] = first_name;
    request.fields['last_name'] = last_name;
    request.fields['username'] = last_name;
    request.fields['gender'] = gender;
    request.fields['staff'] = '1';
    request.fields['facility'] = facility;
    if(picture!=null){
      final multipartFile =
          await http.MultipartFile.fromPath(
        "picture",
        picture,
      );
      request.files.add(multipartFile);
    }
    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);
      log('${data.body} Profile');
      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  Future<DataModel> loginUser({
    required String email,
    required String password,
  }) async {
    //
    String endpoint = "auth/login";
    final request = http.MultipartRequest(
      "POST",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers["content-type"] = "multipart/form-data";
    // request fields/bdy
    request.fields['email'] = email;
    request.fields['password'] = password;
    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);
      log('${data.body} Login');
      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  Future<DataModel> forgotPassword({
    required String email,
  }) async {
    //
    String endpoint = "auth/change_password/request";
    final request = http.MultipartRequest(
      "POST",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers["content-type"] = "multipart/form-data";
    // request fields/bdy
    request.fields['email'] = email;
    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);
      log('${data.body} Request [Password change]');
      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  Future<DataModel> changePassword({
    required String email,
    required String password,
    required String code,
  }) async {
    //
    String endpoint = "auth/change_password/confirm";
    final request = http.MultipartRequest(
      "POST",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers["content-type"] = "multipart/form-data";
    // request fields/bdy
    request.fields['email'] = email;
    request.fields['password'] = password;
    request.fields['code'] = code;
    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);
      log('${data.body} Change pass');
      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  // !FETCH STAFF PROFILE
  Future<DataModel> getStaffProfile() async {
    String token = StorageUtil.getString(key: 'token');

    String endpoint = "staff/account";
    final request = http.MultipartRequest(
      "GET",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers['Accept'] = "application/json";
    request.headers['Authorization'] = 'token $token';
    // request.headers["content-type"] = "multipart/form-data";
    // request fields/bdy
    // request.fields['code'] = otpPin;
    // request.fields['email'] = email;
    // request.fields['password'] = password;

    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);
      log(data.body);

      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }

  // !Get all facilities
  Future<DataModel> getFacilities() async {
    String token = StorageUtil.getString(key: 'token');

    String endpoint = "staff/facilities";
    final request = http.MultipartRequest(
      "GET",
      Uri.parse(baseUrl + endpoint),
    );
    //headers
    request.headers['Accept'] = "application/json";
    request.headers['Accept'] = "application/json";
    // request.headers['Authorization'] = 'token $token';

    try {
      final response = await request.send();
      var data = await http.Response.fromStream(response);

      return DataModel(error: 'success', data: data.body);
    } catch (e) {
      return DataModel(error: 'error', data: e.toString());
    }
  }
}
