import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/staff/landing.dart';
import 'package:shifty_app/state/shift_model.dart';

import '../../state/navigation_utiliy.dart';
import '../../utils/colors.dart';
import '../../utils/constant_helper.dart';
import 'header.dart';

class Filter extends StatefulWidget {
  const Filter({Key? key}) : super(key: key);

  @override
  _FilterState createState() => _FilterState();
}

class _FilterState extends State<Filter> {
  ShiftyColor shiftyColor = ShiftyColor();

  // AttendanceData attendanceData = new AttendanceData();
  final List<String> _months = [
    'Jan',
    'Feb',
    'March',
    'April',
    'May',
    'June',
    'July',
    'Aug',
    'Sept',
    'Oct',
    'Nov',
    'Dec'
  ];
  final List<String> _days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  TimeOfDay? selectedTime;
  Future<String> _selectTime(
      BuildContext context, bool isData) async {
    selectedTime = TimeOfDay.now();
    final TimeOfDay? pickedS = await showTimePicker(
        context: context,
        initialTime: selectedTime!,
        builder: ((context, child) {
          return MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(alwaysUse24HourFormat: false),
              child: child!);
        }));
    if (pickedS != null && pickedS != selectedTime) {
      setState(() {
        print(pickedS);
        selectedTime = pickedS;
      });
    }
    if (isData != true) {
      return "${selectedTime!.hour}:${selectedTime!.minute} ${selectedTime!.period.name}";
    } else {
      return "${selectedTime!.hourOfPeriod}:${selectedTime!.minute < 10 ? '0${selectedTime!.minute}' : selectedTime!.minute}";
    }
  }

  String endWith = "";
  String startWith = "";

  String dataStart = 'Start Time';
  String dataEnd = 'End Time';
  var myStartTime = "";
  startTimeDesign() async {
    dataStart = await _selectTime(context, true);
    print(dataStart);
    startWith = selectedTime!.period.name.toString();
    myStartTime = "$dataStart $startWith";
    setState(() {});
  }

  var myEndTime = "";
  endTimeDesign() async {
    dataEnd = await _selectTime(context, true);
    endWith = selectedTime!.period.name.toString();
    setState(() {});
    myEndTime = '$dataEnd $endWith';
  }

  DateTime? selectedDate;

  var date = "";
  pickDate() async {
    date = await _selectDate(context, true);

    setState(() {});
    date = date;
  }

  Future<String> _selectDate(
      BuildContext context, bool isData) async {
    selectedDate = DateTime.now();
    final DateTime? pickedS = await showDatePicker(
      
        context: context,
        lastDate: DateTime(2050),
        initialDate: selectedDate!,
        firstDate: DateTime(2020),
        builder: ((context, child) {
          return MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(alwaysUse24HourFormat: false),
              child: child!);
        }));
    if (pickedS != null && pickedS != selectedDate) {
      setState(() {
        print(pickedS);
        selectedDate = pickedS;
      });
    }
    if (isData == true) {
      return "${selectedDate!.year}-${selectedDate!.month}-${selectedDate!.day}";
    } else {
      return "";
    }
  }

  int selected = -1;
  String dateTimeGetter(DateTime dateTime) {
    String formattedDay = DateFormat('dd').format(dateTime);
    String formattedMonth =
        DateFormat('MM').format(dateTime);
    String formattedYear =
        DateFormat('yy').format(dateTime);
    String formattedTime =
        DateFormat('hh:mm a').format(dateTime);
    return '$formattedDay ${_months[int.parse(formattedMonth) - 1]} $formattedYear';
  }

  List<bool> selectMode = [true, true];
  bool first = true;

  @override
  void initState() {
    super.initState();
  }

  int numOfAttendance = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: white,
        leading: Container(
          height: 20,
          width: 30,
          decoration:
              const BoxDecoration(shape: BoxShape.circle),
          margin: const EdgeInsets.only(
              left: 4, top: 0, bottom: 5),
          child: InkWell(
            radius: 60,
            splashColor: darkgreen,
            onTap: () {
              Navigator.of(context).pop();
            },
            child: Padding(
              padding: const EdgeInsetsDirectional.only(
                  start: 20, end: 20),
              child: SvgPicture.asset(
                '${svgPath}back.svg',
                color: darkgreen,
                height: 20,
              ),
            ),
          ),
        ),
        title: Center(
          child: Header(
              pageTitle: "Filter",
              formerPageIndex: 3,
              more: TextButton(
                  child: Text(
                    'Done',
                    style: TextStyle(
                        fontSize: 20,
                        color: Color(
                            shiftyColor.colors["submit"])),
                  ),
                  onPressed: () async {
                    print("Filtering");
                    String dDay = "";

                    if (selected == -1) {
                      dDay = "";
                    } else {
                      dDay = _days[selected];
                    }

                    String? filt;
                    if (dDay != '') {
                      filt = "day=$dDay";
                      log("${filt}1");
                    }
                    if (date != "") {
                      filt = filt == null
                          ? "date=$date"
                          : "$filt&date=$date";
                    }
                    if (myStartTime != "") {
                      filt = filt == null
                          ? "time=${myStartTime.toUpperCase()}"
                          : "$filt&time=${myStartTime.toUpperCase()}";
                      log("${filt}3");
                    }
                    if (filt != null) {
                      Provider.of<BasicUtilityProvider>(
                              context,
                              listen: false)
                          .setRouteIndex(1);
                      Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                              builder: (context) =>
                                  const Navigation()));
                      Provider.of<ShiftModel>(context,
                              listen: false)
                          .fetchFiltered(filt: filt);
                      setState(() {
                        filt = null;
                      });
                    }
                  })),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              physics: const ScrollPhysics(),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 30, left: 14.0, right: 14.0),
                    child: Column(
                      children: [
                        Column(
                          children: [
                            const Align(
                                alignment:
                                    Alignment.topLeft,
                                child: Text(
                                  'Days',
                                  style: TextStyle(
                                      fontWeight:
                                          FontWeight.bold,
                                      fontFamily:
                                          "Helvetica Bold",
                                      fontSize: 18,
                                      color: Colors.black),
                                )),
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 50,
                              width: double.infinity,
                              child: ListView.builder(
                                  itemCount: _days.length,
                                  scrollDirection:
                                      Axis.horizontal,
                                  itemBuilder: (c, i) {
                                    return GestureDetector(
                                      onTap: () {
                                        if (selected == i) {
                                          setState(() {
                                            selected = -1;
                                          });
                                        } else {
                                          setState(() {
                                            selected = i;
                                          });
                                        }
                                      },
                                      child: Container(
                                        height: 49,
                                        width: 100,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius
                                                    .circular(
                                                        5),
                                            color: Colors
                                                .transparent,
                                            border: Border.all(
                                                color: selected ==
                                                        i
                                                    ? Color(shiftyColor.colors[
                                                        "submit"])
                                                    : Colors
                                                        .grey,
                                                width: 2)),
                                        margin:
                                            const EdgeInsets
                                                .only(
                                          right: 4,
                                          bottom: 5,
                                        ),
                                        child: Padding(
                                          padding:
                                              const EdgeInsets
                                                      .only(
                                                  left:
                                                      12.0,
                                                  right:
                                                      12.0),
                                          child: Center(
                                              child: Text(
                                            '${_days[i]} ',
                                            style:
                                                const TextStyle(),
                                          )),
                                        ),
                                      ),
                                    );
                                  }),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        const Divider(),
                        const SizedBox(
                          height: 10,
                        ),
                        Column(
                          children: [
                            const Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Date',
                                style: TextStyle(
                                    fontWeight:
                                        FontWeight.bold,
                                    fontFamily:
                                        "Helvetica Bold",
                                    fontSize: 18,
                                    color: Colors.black),
                              ),
                            ),
                            const SizedBox(height: 8),
                            GestureDetector(
                              onTap: () {
                                pickDate();
                              },
                              child: Container(
                                height: 49,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius
                                            .circular(10),
                                    color:
                                        Colors.transparent,
                                    border: Border.all(
                                        color: Colors.grey,
                                        width: 1.5)),
                                margin:
                                    const EdgeInsets.only(
                                        bottom: 5),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(
                                          left: 12.0,
                                          right: 12.0),
                                  child: Row(
                                    children: [
                                      const Icon(Icons
                                          .calendar_month),
                                      const SizedBox(
                                          width: 10),
                                      Text(date != ""
                                          ? date
                                          : "Select Date"),
                                      const Spacer(),
                                      const Icon(Icons
                                          .keyboard_arrow_down)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        const Divider(),
                        const SizedBox(
                          height: 10,
                        ),
                        Column(
                          children: [
                            const Align(
                                alignment:
                                    Alignment.topLeft,
                                child: Text(
                                  'Time',
                                  style: TextStyle(
                                      fontWeight:
                                          FontWeight.bold,
                                      fontFamily:
                                          "Helvetica Bold",
                                      fontSize: 18,
                                      color: Colors.black),
                                )),
                            const SizedBox(height: 8),
                            GestureDetector(
                              onTap: () {
                                startTimeDesign();
                              },
                              child: Container(
                                height: 49,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius
                                            .circular(10),
                                    color:
                                        Colors.transparent,
                                    border: Border.all(
                                        color: Colors.grey,
                                        width: 1.5)),
                                margin:
                                    const EdgeInsets.only(
                                        bottom: 5),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(
                                          left: 12.0,
                                          right: 12.0),
                                  child: Row(
                                    children: [
                                      const Icon(Icons
                                          .access_time),
                                      const SizedBox(
                                          width: 10),
                                      Text(myStartTime != ""
                                          ? myStartTime
                                          : "Select Time"),
                                      const Spacer(),
                                      const Icon(Icons
                                          .keyboard_arrow_down)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
