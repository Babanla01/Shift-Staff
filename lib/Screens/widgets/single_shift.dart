import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/staff/shift_detail.dart';
import 'package:shifty_app/models/dash2.dart';

import '../../components/custombtn.dart';
import '../../models/upcoming_response.dart';
import '../../state/shift_model.dart';
import '../../utils/colors.dart';

class SingleShift extends StatelessWidget {
  String day;
  int id;
  final String time;
  final String date;
  Shift1? shift;

  SingleShift({
    Key? key,
    required this.day,
    required this.id,
    required this.time,
    required this.date,
    required this.shift,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ShiftyColor shiftyColor = ShiftyColor();
    final List<UpcomingAttendance>? upcomings =
        Provider.of<ShiftModel>(context, listen: false)
            .upComingRes!
            .upcomingAttendance;
    final List<UpcomingAttendance>? upcoming2 =
        Provider.of<ShiftModel>(context, listen: false).pastShift?.pastShift;
    final List<UpcomingAttendance> upcoming3 = [...?upcoming2, ...?upcomings];
    UpcomingAttendance? thisAttendance;
    try {
      thisAttendance = upcoming3.firstWhere((element) => element.id == id);
    } catch (e) {
      // Attendance not found in the list, create a default one or return empty
      thisAttendance = null;
    }
    bool unavail = thisAttendance?.isUnavailable ?? false;
    day = day.substring(0, 3);
    return InkWell(
      splashColor: darkgreen,
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => ShiftDetails(
                      id: id,
                      shift: shift!,
                      day: "$day, $date",
                      time: time,
                    )));
      },
      child: SizedBox(
        height: 94,
        width: 328,
        child: Padding(
          padding: const EdgeInsets.only(left: 0.0, top: 14.0, bottom: 14.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Icon(Icons.timelapse_rounded, color: Color(shiftyColor.colors["submit"])),
              CircleAvatar(
                radius: 27,
                backgroundColor: Color(shiftyColor.colors["submit"]),
                child: const Icon(
                  Icons.calendar_month,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              const SizedBox(
                width: 25,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 6.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ctext(
                            text: day,
                            fontWeight: FontWeight.bold,
                            fontsize: 20),
                        ctext(text: ", $date", fontsize: 20),
                      ],
                    ),
                    ctext(text: time, fontsize: 14),
                  ],
                ),
              ),
              const Expanded(child: SizedBox()),
              unavail
                  ? Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                              color: red, shape: BoxShape.circle)))
                  : const SizedBox()
            ],
          ),
        ),
      ),
    );
  }
}

Widget smallColumn({
  bool isLast = false,
  String text = '',
  String type = '',
  Color? color,
}) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      ctext(
          color: color ?? white,
          text: !isLast ? '$text : ' : text,
          fontWeight: FontWeight.bold,
          fontsize: 36),
      ctext(
          color: color ?? white,
          text: type,
          fontWeight: FontWeight.w400,
          fontsize: 8)
    ],
  );
}
