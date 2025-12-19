// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/state/shift_model.dart';

import 'package:shifty_app/utils/constant_helper.dart';

import '../../components/custom_appbar.dart';
import '../../components/custombtn.dart';
import '../../models/dash2.dart';
import '../../models/upcoming_response.dart';
import '../../utils/colors.dart';
import '../alert.dart';

// ignore: must_be_immutable
class ShiftDetails extends StatelessWidget {
  Shift1 shift;
  String day;
  int id;
  String time;
  ShiftDetails({
    Key? key,
    required this.shift,
    required this.day,
    required this.id,
    required this.time,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<UpcomingAttendance>? upcomings =
        Provider.of<ShiftModel>(context, listen: false)
            .upComingRes!
            .upcomingAttendance;
    final List<UpcomingAttendance>? pastAttendance =
        Provider.of<ShiftModel>(context, listen: false)
            .pastShift?.pastShift;
    final List<UpcomingAttendance> allAttendance = [...?upcomings, ...?pastAttendance];
    UpcomingAttendance? thisAttendance;
    try {
      thisAttendance = allAttendance
          .where((element) => element.id == id)
          .first;
    } catch (e) {
      thisAttendance = null;
    }
    bool unavail = thisAttendance?.isUnavailable ?? false;
    String timeOfD(String? ftime) {
      if (ftime == null) {
        return "...";
      } else {
        var lst = ftime.split(":");

        TimeOfDay timeOfDay = TimeOfDay(
            hour: int.tryParse(lst[0]) ?? 0,
            minute: int.tryParse(lst[0]) ?? 0);
        return timeOfDay.format(context);
      }
    }

    ShiftyColor shiftyColor = ShiftyColor();
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: green,
          elevation: 0.0,
          leading: Container(
            height: 20,
            width: 30,
            decoration:
                const BoxDecoration(shape: BoxShape.circle),
            margin: EdgeInsets.only(
                left: 4, top: 20.h, bottom: 5),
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
                  color: white,
                  height: 20,
                ),
              ),
            ),
          ),
          title: newAppBar(text: "Attendance Details"),
        ),
        body: Padding(
          padding: universalPadding,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 15,
                ),
                Container(
                  width: 368,
                  height: 300,
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                      color: detColor,
                      borderRadius:
                          BorderRadius.circular(7),
                      border: Border.all(
                          color: Colors.transparent)),
                  // child:
                  child: Column(
                    children: [
                      SizedBox(
                        height: 100,
                        child: Row(
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(
                                  bottom: 12.0),
                              child: Icon(
                                  Icons.calendar_today,
                                  size: 34),
                            ),
                            const SizedBox(
                              width: 20,
                              height: 20,
                            ),
                            Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              mainAxisAlignment:
                                  MainAxisAlignment
                                      .spaceEvenly,
                              children: [
                                const Text('Date & Time',
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontFamily:
                                            "Poppins Bold",
                                        fontWeight:
                                            FontWeight
                                                .w600)),
                                const SizedBox(height: 3),
                                Text(day,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontFamily:
                                          "Poppins Light",
                                    )),
                                const SizedBox(height: 2),
                                Text(time,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontFamily:
                                          "Poppins Light",
                                    )),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      const Divider(),
                      const SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        height: 100,
                        child: Row(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.only(
                                      top: 12,
                                      bottom: 12.0),
                              child: SvgPicture.asset(
                                  '${svgPath}arrow_swap.svg'),
                            ),
                            const SizedBox(
                              width: 20,
                              height: 20,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,  // Changed to take minimum space needed
                              children: [
                                const Text('Shift Type',
                                    style: TextStyle(
                                        fontSize: 15,  // Slightly reduced font size
                                        fontFamily: "Poppins Bold",
                                        fontWeight: FontWeight.w600)),
                                const SizedBox(height: 4),  // Reduced spacing
                                Text(shift.period,
                                    style: GoogleFonts.roboto(
                                        fontSize: 15,  // Slightly reduced font size
                                        color: const Color(0xff888185),
                                        fontWeight: FontWeight.w400))
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  height: 130,  // Increased from 120 to 130 to accommodate content
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),  // Reduced vertical padding
                  decoration: BoxDecoration(
                      color: detColor,
                      borderRadius:
                          BorderRadius.circular(7),
                      border: Border.all(
                          color: Colors.transparent)),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceAround,
                    children: [
                      singleColumn(
                          title: "Clocked in",
                          time: thisAttendance != null ? timeOfD(
                              thisAttendance.clockInTime) : "..."),
                      singleColumn(
                          title: "Clocked out",
                          time: thisAttendance != null ? timeOfD(
                              thisAttendance.clockOutTime) : "..."),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,  // Reduced from 30 to 20 to maintain similar spacing
                ),
                Consumer(builder: (context, shift, child) {
                  return Center(
                    child: GestureDetector(
                      onTap: () {
                        !unavail
                            ? showShiftWarning(
                                context, "nota",
                                id: id.toString())
                            : showSnack(
                                "Shift Already marked unavailable",
                                context);
                      },
                      child: Container(
                        height: 40,
                        width: 282.w,
                        margin: const EdgeInsets.only(
                            top: 15, bottom: 25),
                        decoration: BoxDecoration(
                          color: unavail
                              ? red.withOpacity(0.4)
                              : red,
                          borderRadius:
                              BorderRadius.circular(50),
                        ),
                        child: Center(
                            child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            ctext(
                                text: 'I Am Not Available',
                                color: white,
                                fontWeight:
                                    FontWeight.w600),
                          ],
                        )),
                      ),
                    ),
                  );
                })
              ],
            ),
          ),
        ),
      ),
    );
  }

  Column singleColumn({String? title, String? time}) {
    return Column(
      children: [
        Text(title!,
            style: GoogleFonts.montserrat(
                fontSize: 16,
                color: const Color(0xff888185),
                fontWeight: FontWeight.w600)),
        const SizedBox(
          height: 15,
        ),
        Row(
          children: [
            Text(time.toString(),
                style: GoogleFonts.montserrat(
                    fontSize: 16,
                    color: const Color(0xff131313),
                    fontWeight: FontWeight.w600)),
          ],
        )
      ],
    );
  }
}
