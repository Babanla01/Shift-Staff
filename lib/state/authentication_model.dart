import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:image_picker/image_picker.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/onboarding/continue_with_mail.dart';
import 'package:shifty_app/Screens/onboarding/new_password.dart';
import 'package:shifty_app/Screens/onboarding/password.dart';
import 'package:shifty_app/Screens/onboarding/pro_success.dart';
import 'package:shifty_app/Screens/onboarding/success.dart';
import 'package:shifty_app/Screens/onboarding/verification.dart';
import 'package:shifty_app/Screens/repository/authentication.dart';
import 'package:shifty_app/models/all_facilities_res.dart';
import 'package:shifty_app/models/data_model.dart';
import 'package:shifty_app/models/login_response.dart';
import 'package:shifty_app/models/password_change.dart';
import 'package:shifty_app/models/profile_response.dart';
import 'package:shifty_app/state/shift_model.dart';
import 'package:shifty_app/utils/constant_helper.dart';
import 'package:shifty_app/utils/storage_util.dart';
import 'package:http/http.dart' as http;
import '../Screens/onboarding/update_profile.dart';
import '../Screens/route_build.dart';
import '../Screens/staff/landing.dart';
import '../models/email_valid.dart';
import '../models/profile_res.dart';
import '../models/sign_up_response.dart';

class AuthenticationViewModel extends ChangeNotifier {
  AuthService auth = AuthService();
  AuthenticationViewModel() {
    getAllFacilities();
    if (StorageUtil.getString(key: "token").isNotEmpty) {
      getProfile();
    }
  }
  //!TEXTEDITING CONTROLLERS
  TextEditingController emailController = TextEditingController();
  TextEditingController codeController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController firstnameController = TextEditingController();
  TextEditingController lastnameController = TextEditingController();
  TextEditingController newPassController = TextEditingController();
  TextEditingController newPass1Controller = TextEditingController();

  OtpFieldController otpController = OtpFieldController();
  // sign up
  // ignore: prefer_final_fields
  String _dropDownVal = 'Male';
  get dropdownValue => _dropDownVal;
  void onchanged(String? newValue) {
    _dropDownVal = newValue!;
    // print(_dropDownVal);
    notifyListeners();
  }

  Facility? _dropDownFacility;
  Facility? get dropdownFacility => _dropDownFacility;

  List<Facility>? _allFacilities;
  List<Facility>? get allFacilities => _allFacilities;

  void onchangedFacility(Facility newValue) {
    _dropDownFacility = newValue;
    // print(_dropDownFacility);
    notifyListeners();
  }

  void getAllFacilities() async {
    DataModel data = await auth.getFacilities();
    if (data.error == 'success') {
      _allFacilities = allFacilitiesFromJson(data.data).facilities;
      notifyListeners();
    } else {
      log('Cannot get facilities now  + ${data.data.toString()}');
    }
  }
  // validators

  bool _viewPass = false;
  get viewPass => _viewPass;
  void passVisibility() {
    _viewPass = !_viewPass;
    notifyListeners();
  }

// VALIDATORS
  String? _passCheck;
  get passCheck => _passCheck;
  void passValid() {
    if (newPass1Controller.text.isEmpty && passwordController.text.length < 4) {
      _passCheck = 'password should be more than 6 characters';
      notifyListeners();
    } else if (newPass1Controller.text.length < 5 &&
        passwordController.text.isEmpty) {
      _passCheck = 'password should be more than 6 characters';
      notifyListeners();
    } else {
      _passCheck = null;
      notifyListeners();
    }
  }

  String? _nameCheck;
  get nameCheck => _nameCheck;
  void namesValid() {
    if (firstnameController.text.isEmpty || lastnameController.text.isEmpty) {
      _nameCheck = 'Names should not be empty';
      notifyListeners();
    } else {
      _nameCheck = null;
      notifyListeners();
    }
  }

  String? _emailValid;
  get emailValid => _emailValid;
  String? emailValidate() {
    String val = emailController.text;

    if (_checked) {
      if (val.isEmpty) {
        return 'Email cannot be empty';
      }

      return !_userExist ? 'Staff not Found' : null;
    }

    return _emailValid;
  }

  void clearChecks() {
    _passCheck = null;
    _emailValid = null;
    notifyListeners();
  }

  // !PROFILE PICTURE
  File? _profilepicture;
  String? _path;
  get path => _path;

  get profilepicture => _profilepicture;
  final _picker = ImagePicker();
  Future<void> openImagePicker() async {
    final XFile? pickedImage =
        await _picker.pickImage(source: ImageSource.gallery, imageQuality: 25);
    if (pickedImage != null) {
      _profilepicture = File(pickedImage.path);
      _path = pickedImage.path;
      notifyListeners();
    }
  }

  bool _isloading = false;
  get isloading => _isloading;
  toggleloading(bool loadvalue) {
    _isloading = loadvalue;
    if (_isloading) {
      FocusManager.instance.primaryFocus?.unfocus();
      notifyListeners();
    }
    notifyListeners();
  }

  // !VARIABLES
  bool _userExist = false;
  bool get userExist => _userExist;
  bool _checked = false;
  bool get checked => _checked;
  // !EMAIL CHECK IF EXISTS

  void checkIfMailExist(context) async {
    _checked = false;
    if (emailController.text.isEmpty) {
      emailValidate();
    }
    toggleloading(true);
    DataModel data = await auth.emailValid(emailController.text.trim());
    if (data.error == 'success') {
      final emailValidationResponse =
          emailValidationResponseFromJson(data.data);

      _userExist = emailValidationResponse.userExist;
      log('This email exist  $_userExist');

      notifyListeners();
      if (_userExist) {
        Navigator.of(context)
            .pushReplacement(createRoute(page: const PassWordScreen()));
      }
    } else {
      log('Unable to log in now  + ${data.data.toString()}');
    }
    _checked = true;
    toggleloading(false);
  }

  // ! SIGN UP STAFF
  User _user = User(
    email: '',
    id: 0,
    firstName: '',
    lastName: '',
    // isStaff: false,
    // isSuperuser: false
  );
  get user => _user;

  // };

  // !Update profile
  ProfileUpdateResponse? _profileUpdateResponse;
  ProfileUpdateResponse? get profileUpdateResponse => _profileUpdateResponse;

  // void updateProfile(context) async {
  //   print('Updating profile');
  //   toggleloading(true);
  //   DataModel dataModel = await auth.updateProfile(
  //       email: emailController.text,
  //       first_name: firstnameController.text,
  //       last_name: lastnameController.text,
  //       gender: _dropDownVal,
  //       picture: _path,
  //       facility: _dropDownFacility!.id.toString());

  //   Map<String, dynamic> pmap = jsonDecode(dataModel.data);
  //   if (pmap.containsKey('profile')) {
  //     log('Updating profile');
  //     _profile = profileFromJson(dataModel.data);

  //     _user = _profile!.user!;
  //     Navigator.of(context)
  //         .pushReplacement(createRoute(page: const ProSuccessScreen()));
  //     getProfile();
  //     notifyListeners();
  //   } else {
  //     showSnack('Failed to update profile', context);
  //   }
  //   toggleloading(false);
  //   clearCredentials();
  // }

  void updateProfile(context) async {
    print('Updating profile');
    toggleloading(true);

    // Prepare the payload
    final payload = {
      'email': emailController.text.trim(),
      'first_name': firstnameController.text.trim(),
      'last_name': lastnameController.text.trim(),
      'password': passwordController.text.trim(),
    };

    log(payload.toString());

    try {
      // Make the API call
      final response = await http.post(
        Uri.parse(baseUrl + 'staff/profile/create'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(payload),
      );

      log(response.body.toString());

      // Handle the response
      if (response.statusCode == 202) {
        final responseData = jsonDecode(response.body);

        if (responseData['status'] == 'success') {
          log('Profile updated successfully');
          showSnack('Profile updated successfully', context);

          // Save the token in storage
          StorageUtil.putString(key: 'token', value: responseData['token']);

          log(response.body.toString());
          // Update profile and user information
          _profile = profileFromJson(response.body);
          log(_profile.toString());
          _user = _profile!.user!;

          Navigator.of(context).pushReplacement(
            createRoute(page: const ProSuccessScreen()),
          );

          notifyListeners();
        } else {
          showSnack('Unknown response from server', context);
        }
      } else if (response.statusCode == 400) {
        showSnack('Invalid data', context);
      } else {
        showSnack('Failed to update profile', context);
      }
    } catch (e) {
      log('Error: $e');
      showSnack('An error occurred: $e', context);
    }

    toggleloading(false);
    clearCredentials();
  }

  void updateDetailsFromProfile(context) async {
    print('Updating profile');
    toggleloading(true);
    String token = StorageUtil.getString(key: 'token');

    // Prepare the headers
    var headers = {'Authorization': 'token $token'};

    // Prepare the request
    var request =
        http.MultipartRequest('POST', Uri.parse(baseUrl + 'auth/update'));
    request.fields.addAll({
      'first_name': firstnameController.text.trim(),
      'last_name': lastnameController.text.trim()
    });

    request.headers.addAll(headers);

    try {
      // Make the API call
      http.StreamedResponse response = await request.send();

      // Handle the response
      if (response.statusCode == 200) {
        String responseBody = await response.stream.bytesToString();
        final responseData = jsonDecode(responseBody);

        if (responseData['status'] == 'success') {
          log('Profile updated successfully');
          showSnack('Profile updated successfully', context);

          log(responseBody.toString());
          _profile = profileFromJson(responseBody);
          log('Reaching here...');
          _user = _profile!.user!;

          Navigator.of(context).pushReplacement(
            createRoute(page: const ProSuccessScreen()),
          );

          notifyListeners();
        } else {
          showSnack('Unknown response from server', context);
        }
      } else if (response.statusCode == 400) {
        showSnack('Invalid data', context);
      } else {
        showSnack('Failed to update profile', context);
      }
    } catch (e) {
      log('Error: $e');
      showSnack('An error occurred: $e', context);
    }

    toggleloading(false);
    // clearCredentials();
  }

  // void updateDetailsFromProfile(context) async {
  //   print('Updating profile');
  //   toggleloading(true);
  //   String token = StorageUtil.getString(key: 'token');
  //   // Prepare the payload
  //   final payload = {
  //     'first_name': firstnameController.text.trim(),
  //     'last_name': lastnameController.text.trim()
  //   };

  //   log(payload.toString());

  //   try {
  //     log(token);
  //     // Make the API call
  //     final response = await http.post(
  //       Uri.parse(baseUrl + 'auth/update'),
  //       headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': 'token $token'
  //       },
  //       body: jsonEncode(payload),
  //     );

  //     log(response.statusCode.toString());
  //     print(response.body.toString());

  //     // Handle the response
  //     if (response.statusCode == 200) {
  //       final responseData = jsonDecode(response.body);

  //       if (responseData['status'] == 'success') {
  //         log('Profile updated successfully');
  //         showSnack('Profile updated successfully', context);

  //         log(response.body.toString());
  //         // Update profile and user information
  //         _profile = profileFromJson(response.body);
  //         log(_profile.toString());
  //         _user = _profile!.user!;

  //         Navigator.of(context).pushReplacement(
  //           createRoute(page: const ProSuccessScreen()),
  //         );

  //         notifyListeners();
  //       } else {
  //         showSnack('Unknown response from server', context);
  //       }
  //     } else if (response.statusCode == 400) {
  //       showSnack('Invalid data', context);
  //     } else {
  //       showSnack('Failed to update profile', context);
  //     }
  //   } catch (e) {
  //     log('Error: $e');
  //     showSnack('An error occurred: $e', context);
  //   }

  //   toggleloading(false);
  //   // clearCredentials();
  // }

  SignUpStaffResponse? _signUpStaffResponse;
  SignUpStaffResponse? get signUpStaffResponse => _signUpStaffResponse;

  Future acceptInvite(context) async {
    toggleloading(true);
    // Prepare the payload
    final payload = {
      'email': emailController.text.trim(),
      'code': codeController.text.trim(),
    };

    try {
      // Make the API call
      final response = await http.post(
        Uri.parse(baseUrl + 'staff/accept-invitation'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(payload),
      );

      // Handle the response
      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);

        if (responseData.containsKey('invalid_post_data') &&
            responseData['invalid_post_data']) {
          showErrorSnack('Invalid data', context);
        } else if (responseData.containsKey('facility') &&
            responseData.containsKey('shift')) {
          log('User created successfully');
          showSnack('Account created successfully', context);

          // Save user details in storage
          StorageUtil.putString(
              key: 'facility_id',
              value: responseData['facility']['id'].toString());
          StorageUtil.putString(
              key: 'facility_name',
              value: responseData['facility']['name'].toString());
          StorageUtil.putString(
              key: 'shift_id', value: responseData['shift']['id'].toString());

          toggleloading(false);
          Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => UpdateProfile(
                    isFirst: true,
                  )));

          notifyListeners();
        } else if (responseData.containsKey('invitation_not_foud') &&
            responseData['invitation_not_foud']) {
          showErrorSnack('Invitation not found', context);
        } else {
          showErrorSnack('Unknown response from server', context);
        }
      } else if (response.statusCode == 404) {
        showErrorSnack('Invitation not found', context);
      } else {
        showErrorSnack('Unable to create account now', context);
      }
    } catch (e) {
      log('Error: $e');
      showErrorSnack('An error occurred: $e', context);
    }

    toggleloading(false);
  }

  Future createStaff(context) async {
    if (newPass1Controller.text.trim() != newPassController.text.trim()) {
      _passCheck = 'Password did not match';
    }
    toggleloading(true);
    DataModel data1 = await auth.createUser(
        email: emailController.text.trim(),
        first_name: firstnameController.text.trim(),
        last_name: lastnameController.text.trim(),
        password: newPass1Controller.text.trim());
    if (data1.error == 'success') {
      Map<String, dynamic> map = jsonDecode(data1.data);

      if (map.containsKey("error")) {
        showSnack('Invalid data', context);
      }

      if (map["status"] == "success") {
        log('User created successfully');
        _signUpStaffResponse = signUpStaffResponseFromJson(data1.data);

        showSnack('Account created successfully', context);
        StorageUtil.putString(key: 'token', value: 'token goes here');
        StorageUtil.putString(
            key: 'id', value: _signUpStaffResponse!.user!.id.toString());
        _user = _signUpStaffResponse!.user!;

        toggleloading(false);
        showSnack('Account created successfully', context);
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => UpdateProfile(
                  isFirst: true,
                )));

        notifyListeners();
      } else if (map["email_already_exist"] = true) {
        showSnack('User already have an account please login', context);
      }
    } else {
      log('Unable to create accout now  + ${data1.data.toString()}');
      showSnack(
          'Unable to create accout now  + ${data1.data.toString()}', context);
    }
    toggleloading(false);
  }

  // ! LOGIN STAFF
  LoginResponse? _loginResponse;
  get loginResponse => _loginResponse;

  void loginStaff(context) async {
    toggleloading(true);
    DataModel data = await auth.loginUser(
        email: emailController.text.trim(),
        password: passwordController.text.trim());
    Map<String, dynamic> map = jsonDecode(data.data);

    if (data.error == 'success') {
      if (map.containsKey("wrong_credentials")) {
        _passCheck = 'Invalid Password';
      }

      if (map.containsKey('token')) {
        _loginResponse = loginResponseFromJson(data.data);
        StorageUtil.putString(
            key: 'token', value: _loginResponse!.token.toString());
        StorageUtil.putString(
            key: 'id', value: _loginResponse!.user!.id.toString());

        if (map.containsKey('profile_updated') &&
            map['profile_updated'] == true) {
          _profile = Profile(
            user: _loginResponse!.user!, status: 'success',
            token: _loginResponse!.token.toString(),
            // You can add other profile details here if necessary
          );
        }
        _user = _loginResponse!.user!;
        notifyListeners();

        showSnack('Login Successfull', context);
        getProfile();
        Navigator.of(context)
            .pushReplacement(createRoute(page: const Navigation()));
      } else {
        log('Unable to log in now ');
        showSnack(
            'Unable to login check your password and try again ', context);
      }

      clearCredentials();
      notifyListeners();
    } else {
      showSnack(
          'Unable to create account now  + ${data.data.toString()}', context);
      notifyListeners();
    }
    toggleloading(false);
    notifyListeners();
  }

  Profile? _profile;
  Profile? get profile => _profile;
  void getProfile() async {
    toggleloading(true);
    DataModel data = await auth.getStaffProfile();
    print("${data.data} Profile3");
    if (data.error == 'success') {
      try {
        final profile = profileFromJson(data.data);
        _profile = profile;
        _user = profile.user;
        notifyListeners();
      } catch (e) {
        print('Error parsing profile: $e');
        if (jsonDecode(data.data)['detail'] == "Invalid token.") {
          Get.to(const ContinueWithEmailScreen());
        }
      }
    }
    toggleloading(false);
    notifyListeners();
  }


  PasswordChange? _passwordChange;
  get passwordChange => _passwordChange;

  // void forgotPassword(context) async {
  //   toggleloading(true);
  //   _passCheck = null;
  //   DataModel data =
  //       await auth.forgotPassword(email: emailController.text.trim());
  //   if (data.error == 'success') {
  //     _passwordChange = passwordChangeFromJson(data.data);

  //     if (_passwordChange!.status == 'success') {
  //       showSnack('Verification code sent to your email ', context);
  //       Navigator.of(context)
  //           .pushReplacement(createRoute(page: const OtpScreen()));
  //     } else {
  //       toggleloading(false);
  //       log('Unable Change your password ');
  //       showSnack('Unable Change your password ', context);
  //     }

  //     clearCredentials();
  //     toggleloading(false);
  //     notifyListeners();
  //   } else {
  //     showSnack(
  //         'Unable to create accout now  + ${data.data.toString()}', context);
  //     toggleloading(false);
  //     notifyListeners();
  //   }
  // }

  void forgotPassword(context) async {
    toggleloading(true);
    _passCheck = null;

    // Make the API call
    DataModel data =
        await auth.forgotPassword(email: emailController.text.trim());

    // Parse the response
    if (data.error == 'success') {
      Map<String, dynamic> map = jsonDecode(data.data);

      // Handle the 202 response
      if (map.containsKey('status') && map['status'] == 'success') {
        _passwordChange = passwordChangeFromJson(data.data);

        showSnack('Verification code sent to your email', context);
        Navigator.of(context).pushReplacement(
          createRoute(page: const OtpScreen()),
        );
      }
      // Handle the 404 response
      else if (map.containsKey('user') && map['user'] == false) {
        showErrorSnack('User not found', context);
      }
      // Handle any other unexpected responses
      else {
        log('Unable to change your password');
        showErrorSnack('Unable to change your password', context);
      }

      clearCredentials();
    } else {
      showErrorSnack(
          'Unable to process request now + ${data.data.toString()}', context);
    }

    toggleloading(false);
    notifyListeners();
  }

  String _pin = '';
  get pin => _pin;
  void setPin(String pin) {
    _pin = pin;

    notifyListeners();
  }

  void checkOtp(context) {
    if (_pin.length < 6) {
      showErrorSnack('Verification code is incomplete', context);
    }
    if (_pin == _passwordChange!.the6Digits.toString()) {
      Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const NewPasswordScreen()));
    } else {
      showErrorSnack('Otp did not match', context);
    }
  }
  // ! Password change request

  void changePassword(context) async {
    if (newPass1Controller.text.trim() != newPassController.text.trim()) {
      _passCheck = 'Password did not match';
    }
    toggleloading(true);
    DataModel data = await auth.changePassword(
        email: emailController.text.trim(),
        password: newPass1Controller.text.trim(),
        code: _pin.toString().trim());
    log(data.data + ' Password change');

    if (data.error == 'success') {
      Map<String, dynamic> map = jsonDecode(data.data);
      if (map['success'] == true) {
        Navigator.of(context)
            .pushReplacement(createRoute(page: const SuccessScreen()));
        showSnack('Password Changed successfully ', context);
      } else {
        showErrorSnack(
            'Unable Change your password \n Try again later ', context);
      }

      clearCredentials();
      toggleloading(false);
      notifyListeners();
    } else {
      toggleloading(false);
      showErrorSnack(
          'Unable to create accout now  + ${data.data.toString()}', context);

      notifyListeners();
    }
  }

  void clearCredentials() {
    // emailController.text = '';
    firstnameController.text = '';
    lastnameController.text = '';
    passwordController.text = '';
  }

// LOG out
  void logOutStaff(context) {
    clearCredentials();
    Provider.of<ShiftModel>(context, listen: false).cleanStuff();
    log('${StorageUtil.getString(key: 'token')} Tokkken');
    _profilepicture = null;
    emailController.text = '';
    _pin = '';

    // _user = null;
    StorageUtil.resetpreferencedata(key: 'id');
    StorageUtil.resetpreferencedata(key: 'token');

    Navigator.of(context)
        .pushReplacement(createRoute(page: const ContinueWithEmailScreen()));
  }

  Future<String> deleteAccount(String id) async {
    try {
      // Fetch token from storage
      String token = StorageUtil.getString(key: 'token');

      // Send a POST request
      var response = await http.post(
        Uri.parse("https://shift-api.brackins.net/auth/user/delete"),
        headers: {
          "Authorization": "token $token",
          "Content-Type": "application/json", // Set content type to JSON
        },
        body: jsonEncode({'id': id}), // Send ID as JSON payload
      );

      print(response.body);

      // Check for successful response
      if (response.statusCode == 200 || response.statusCode == 201) {
        return "Account Deleted";
      } else {
        throw Exception(response.reasonPhrase);
      }
    } on HttpException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('An error occurred: $e');
    }
  }
}
