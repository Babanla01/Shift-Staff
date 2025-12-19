import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/route_manager.dart';
import 'package:intl/intl.dart';
import 'package:shifty_app/Screens/onboarding/continue_with_mail.dart';
import 'package:shifty_app/Screens/repository/shift_servirce.dart';
import 'package:shifty_app/Screens/staff/shift.dart';
import 'package:shifty_app/models/dashboard_response.dart';
import 'package:shifty_app/models/data_model.dart';
import 'package:shifty_app/models/past_shift.dart';
import 'package:shifty_app/models/shift_detail_response.dart';
import 'package:shifty_app/models/start_shiftres.dart';
import 'package:shifty_app/models/unavailable.dart';
import 'package:shifty_app/models/upcoming_response.dart';
import 'package:shifty_app/state/authentication_model.dart';

import '../models/dash2.dart';
import '../utils/constant_helper.dart';

class ShiftModel extends ChangeNotifier {
  AuthenticationViewModel authenticationViewModel = AuthenticationViewModel();
  ShiftModel() {
    fetchCurrentAttendace();
    fetchNextAttendace();
    fetchPastShift();
    fetchUpcoming();
    authenticationViewModel.getProfile();
  }
  // Timers
  Timer? _nextTimer;
  Timer? get nextTimer => _nextTimer;
  Timer? _countDown;
  Timer? get countDown => _countDown;
  final ShiftService _service = ShiftService();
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

  // Get current attendance
  TAttendance1? _currentAttendance;
  TAttendance1? get currentAttendance => _currentAttendance;
  void fetchCurrentAttendace() async {
    if (_currentAttendance == null) {
      toggleloading(true);
    }
    DataModel dataModel = await _service.getCurrentAttendance();
    if (dataModel.error == "success") {
      try {
        if (_countDown != null) {
          _countDown!.cancel();
        }

        final currentResponse = currentResponseFromJson(dataModel.data);

        _currentAttendance = currentResponse.currentAttendance;
        _hasStarted = _currentAttendance!.clockedIn;
        _durationToEnd =
            Duration(seconds: _currentAttendance!.duration!.toInt());
        log(_durationToEnd!.inSeconds.toString());
        getTimeToEnd();
        toggleloading(false);
        notifyListeners();
      } catch (e) {
        toggleloading(false);
        log("Current Attendance error(Try) ${e.toString()}+${dataModel.data.toString()}");
      }
    } else {
      toggleloading(false);

      log("Current Attendance Error(Back)");
    }
    notifyListeners();
  }
// Get nect attendance

  TAttendance1? _nextAttendance;
  TAttendance1? get nextAttendance => _nextAttendance;
  void fetchNextAttendace() async {
    if (_nextAttendance == null) {
      toggleloading(true);
    }

    DataModel dataModel = await _service.getNextAttendance();
    if (dataModel.error == "success") {
      try {
        final nextResponse = nextResponseFromJson(dataModel.data);
        _nextAttendance = nextResponse.nextAttendance;
        if (_nextAttendance != null) {
          //   print("Calling the next shift duration");
          nextShift(nextAttendance!.startDateTime);
        }

        toggleloading(false);
        notifyListeners();
      } catch (e) {
        toggleloading(false);
        log("NextA  error +${e.toString()} ${dataModel.data.toString()}");
      }
    } else {
      log("NextAttendance Error(Else) +${dataModel.data}");
    }
  }

  // Get current attendance Reload
  void fetchCurrentAttendaceReload() async {
    DataModel dataModel = await _service.getCurrentAttendance();
    if (dataModel.error == "success") {
      try {
        if (_countDown != null) {
          _countDown!.cancel();
        }

        final currentResponse = currentResponseFromJson(dataModel.data);

        _hasStarted = _currentAttendance!.clockedIn;
        log("Has Started $hasStarted");
        _currentAttendance = currentResponse.currentAttendance;
        _durationToEnd = Duration(
            seconds: currentResponse.currentAttendance!.duration!.round());
        log(_durationToEnd!.inSeconds.toString());
        getTimeToEnd();
        notifyListeners();
      } catch (e) {
        log("Current Attendance error(Try) +${e.toString()}  \n ${dataModel.data.toString()}");
      }
    } else {
      log("Current Attendace Error(Back) +${dataModel.data}");
    }
    notifyListeners();
  }
// Get nect attendance

  void fetchNextAttendaceReload() async {
    DataModel dataModel = await _service.getNextAttendance();
    if (dataModel.error == "success") {
      try {
        final nextResponse = nextResponseFromJson(dataModel.data);

        if (nextResponse.nextAttendance != null) {
          nextShift(nextResponse.nextAttendance!.startDateTime);
        }
        _nextAttendance = nextResponse.nextAttendance;

        notifyListeners();
      } catch (e) {
        log("Next Attendance error(Try) +${e.toString()}");
      }
    } else {
      log("Next A reload(Backend) +${dataModel.data}");
    }
  }

  // ShiftResponse? _shiftResponse;
  // ShiftResponse? get shiftResponse => _shiftResponse;
  // void fetchDashboard() async {
  //   toggleloading(true);
  //   DataModel dataModel =
  //       await _service.getStaffDashboard();

  //   if (dataModel.error == 'success') {
  //     try {
  //       if (dataModel.data != null) {
  //         _shiftResponse =
  //             shiftResponseFromJson(dataModel.data);
  //         if (_shiftResponse!
  //             .currentAttendance!.clockedIn) {
  //           _i = 0;
  //           _hasStarted = true;

  //           _durationToEnd = Duration(
  //               seconds: _shiftResponse!
  //                   .currentAttendance!.duration!
  //                   .toInt());
  //           getTimeToEnd(
  //               shiftResponse!
  //                   .currentAttendance!.endDateTime,
  //               _shiftResponse!.currentAttendance!.duration!
  //                   .toInt());
  //           notifyListeners();
  //         } else {
  //           getTimeToEnd(null, _i);
  //           notifyListeners();
  //         }

  //         nextShift(_shiftResponse!
  //             .nextAttendance!.startDateTime);
  //         notifyListeners();
  //       } else {
  //         _shiftResponse = null;
  //         log("Dashboard Null+ ${dataModel.data}");
  //         notifyListeners();
  //       }

  //       toggleloading(false);
  //       notifyListeners();
  //     } catch (e) {
  //       print('Error$e');
  //       toggleloading(false);
  //       notifyListeners();
  //     }
  //   } else {
  //     log("Data error");
  //     toggleloading(false);
  //     notifyListeners();
  //   }
  //   toggleloading(false);
  // }

  ShiftDetailResponse? _shiftDetailResponse;
  get shiftDetailResponse => _shiftDetailResponse;
  void fetchShiftDetail(id) async {
    toggleloading(true);
    DataModel dataModel = await _service.getShiftDetail(id);
    if (dataModel.error == 'success') {
      try {
        _shiftDetailResponse = shiftDetailResponseFromJson(dataModel.data);
        toggleloading(false);
        notifyListeners();
      } catch (e) {
        print('Error$e');
        toggleloading(false);
        notifyListeners();
      }
    } else {
      log(dataModel.data.toString());
      toggleloading(false);
      notifyListeners();
    }
  }

  PastShift? _pastShift;
  PastShift? get pastShift => _pastShift;

  void fetchPastShift() async {
    DataModel dataModel = await _service.getPastShift();
    if (dataModel.error == 'success') {
      try {
        _pastShift = pastShiftFromJson(dataModel.data);
        log('${pastShift!.pastShift!.length}past Shifts');
        toggleloading(false);
        notifyListeners();
      } catch (e) {
        print('Past Shift Error$e');
        toggleloading(false);
        notifyListeners();
      }
    } else {
      print('Past Shift Error');
      // log(dataModel.data.toString());
      toggleloading(false);
      notifyListeners();
    }
  }

  UpcommingResponse? _upcomingResponse;
  UpcommingResponse? get upComingRes => _upcomingResponse;
  void fetchUpcoming() async {
    int i = 1;
    _filtered = false;
    DataModel dataModel = await _service.getUpcomingShift(i);
    Map<String, dynamic> map1 = jsonDecode(dataModel.data);
    if (map1["detail"] == "Invalid token.") {
      Get.to(() => const ContinueWithEmailScreen());
      toggleloading(false);
    }

    if (dataModel.error == 'success') {
      try {
        _upcomingResponse = upcommingResponseFromJson(dataModel.data);

        toggleloading(false);
        notifyListeners();
      } catch (e) {
        print('Upcomming : $e');
        toggleloading(false);
        notifyListeners();
      }
    } else {
      log(dataModel.data.toString());
      toggleloading(false);
      notifyListeners();
    }
  }

  // ignore: prefer_final_fields
  bool _filtered = false;
  bool get filtered => _filtered;
  void fetchFiltered({String? filt}) async {
    if (filt == null) {
      Get.to(() => const ShiftScreen());
    }

    DataModel dataModel = await _service.filterAttendance(filt!);
    Map<String, dynamic> map1 = jsonDecode(dataModel.data);
    if (map1["detail"] == "Invalid token.") {
      Get.to(() => const ContinueWithEmailScreen());
      toggleloading(false);
    }

    if (dataModel.error == 'success') {
      try {
        _upcomingResponse = upcommingResponseFromJson(dataModel.data);

        _filtered = true;
        toggleloading(false);
        notifyListeners();
      } catch (e) {
        print('Filtered : $e');
        toggleloading(false);
        notifyListeners();
      }
    } else {
      log(dataModel.data.toString());
      toggleloading(false);
      notifyListeners();
    }
  }

  bool _past = false;
  get past => _past;
  viewPast(bool val) {
    _past = val;
    notifyListeners();
  }

  String formateHMS(String hms) {
    DateTime dt = DateFormat('Hms', 'en_US').parse(hms);
    String time = DateFormat("h:mma").format(dt);
    return time;
  }

  StartShift? _startShift;
  StartShift? get startShiftRes => _startShift;
  bool _hasStarted = false;
  bool get hasStarted => _hasStarted;
  void startShift(String id) async {
    toggleloading(true);
    DataModel dataModel = await _service.startAttendance(id);
    Map<String, dynamic> map = jsonDecode(dataModel.data);
    log(map.toString());
    // try {
    if (dataModel.error == 'success') {
      _startShift = startShiftFromJson(dataModel.data);

      // getTimeToEnd();
      // _hasStarted = true;
      fetchCurrentAttendaceReload();
      fetchNextAttendaceReload();

      toggleloading(false);
      notifyListeners();
    } else if (map.containsKey("not_found")) {
      _hasStarted = false;
      toggleloading(false);
      notifyListeners();
    }

    // } catch (e) {
    //   _hasStarted = false;
    //   toggleloading(false);
    //   notifyListeners();
    // }

    notifyListeners();
    toggleloading(false);
  }

  EndShift? _endShift;
  EndShift? get endShift => _endShift;
  void stopShift(String id) async {
    toggleloading(true);
    DataModel dataModel = await _service.stopAttendance(id);
    Map<String, dynamic> map = jsonDecode(dataModel.data);
    try {
      if (dataModel.error == 'success') {
        _endShift = endShiftFromJson(dataModel.data);
        _hasStarted = false;

        _countDown!.cancel();
        // _nextTimer!.cancel();
        fetchCurrentAttendaceReload();

        log(_hasStarted.toString());
        toggleloading(false);
        notifyListeners();
      }
      if (map.containsKey("not_found")) {
        _hasStarted = true;
        toggleloading(false);
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
      _hasStarted = true;
      toggleloading(false);
      notifyListeners();
    }

    notifyListeners();
    toggleloading(false);
  }

  Unavailable? _unavailable;
  Unavailable? get unavailable => _unavailable;
  void markUnavailable(String id, context) async {
    DataModel dataModel = await _service.unavailable(id);
    Map<String, dynamic> map = jsonDecode(dataModel.data);
    try {
      if (dataModel.error == 'success') {
        _unavailable = unavailableFromJson(dataModel.data);
        log(unavailable!.success.toString());
        fetchUpcoming();
        toggleloading(false);

        notifyListeners();
      }
      if (map.containsKey("not_found")) {
        toggleloading(false);
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());

      toggleloading(false);
      notifyListeners();
    }

    notifyListeners();
    toggleloading(false);
  }

  List<dynamic>? _listPer;
  List<dynamic>? get listPer => _listPer;
  // ignore: prefer_final_fields
  int _i = 0;
  get i => i;
  Duration? _periodrem;
  Duration? get periodrem => _periodrem;
  void nextShift(DateTime? dateTime) {
    print("Next Called");
    DateTime date1 = DateTime.now();

    if (dateTime!.isAfter(date1)) {
      _nextTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        DateTime date = DateTime.now();
        _periodrem = dateTime.difference(date);
        _listPer = subtractDuration(_periodrem);
        // log("${timer.isActive}To next");

        notifyListeners();
      });
      _nextTimer!.tick;
    } else {
      Timer.periodic(const Duration(seconds: 1), (timer) {
        DateTime date = DateTime.now();
        _periodrem = date.difference(dateTime);
        _listPer = subtractDuration(_periodrem);
        // i++;

        // timer.tick;
        _nextTimer = timer;
        notifyListeners();
      });
    }
    notifyListeners();
    if (_periodrem!.inSeconds == 120) {
      fetchCurrentAttendaceReload();
      fetchNextAttendaceReload();
    }
  }

  List<dynamic>? _listDTE = [0, 0, 0, 0];
  List<dynamic>? get listDTE => _listDTE;

  Duration? _durationToEnd;
  Duration? get durationToEnd => _durationToEnd;
  void getTimeToEnd() {
    _durationToEnd ??= const Duration(seconds: 0);

    _countDown = Timer.periodic(const Duration(seconds: 1), (timer) {
      _listDTE = subtractDuration(_durationToEnd);

      _durationToEnd = const Duration(seconds: 1) + _durationToEnd!;

      notifyListeners();
    });
    _countDown!.tick;

    notifyListeners();
  }

  void cleanStuff() {
    log("Cleaning stuff");
    _i = 0;
    _currentAttendance = null;
    _nextAttendance = null;
    _upcomingResponse = null;
    _periodrem = const Duration(seconds: 0);
    _listDTE = [0, 0, 0, 0];
    _listPer = [0, 0, 0, 0];
    _durationToEnd = const Duration(seconds: 0);
    if (_countDown != null) {
      _countDown!.cancel();
    }
    if (_nextTimer != null) {
      _nextTimer!.cancel();
    }

    notifyListeners();
  }
}
