import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/widgets/loading.dart';
import 'package:shifty_app/components/custom_appbar.dart';
import 'package:shifty_app/models/upcoming_response.dart';
import 'package:shifty_app/state/shift_model.dart';
import 'package:shifty_app/utils/colors.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../../components/custombtn.dart';
import '../widgets/current_shift.dart';
import '../widgets/next_shift.dart';
import '../widgets/shift_top_dialogue.dart';
import '../widgets/single_shift.dart';

class ShiftScreen extends StatelessWidget {
  const ShiftScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: green,
        elevation: 0.0,
        title: newAppBar(text: "Attendance", context: context),
      ),
      backgroundColor: white,
      body: Padding(
        padding: universalPadding.copyWith(left: 10, right: 10),
        child: SingleChildScrollView(
          child: Consumer<ShiftModel>(builder: (context, value, child) {
            var dateFormat = DateFormat("hh:mm aa");
            if (value.isloading) {
              return const Center(child: LoadingProgress());
            }

            // List<UpcomingAttendance>? shifts = value.past
            //     ? value.pastShift != null
            //         ? value.pastShift!.pastShift
            //         : []
            //     : value.upComingRes == null
            //         ? []
            //         : value.upComingRes!.upcomingAttendance;
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 10.h,
                ),
                SizedBox(
                  height: 10.h,
                ),
                const TopDialogue(),
                const SizedBox(
                  height: 15,
                ),
                SizedBox(
                  height: 10.h,
                ),
                value.currentAttendance != null
                    ? value.hasStarted
                        ? const CurrentShift()
                        : const NextShiftWidget()
                    : const SizedBox(),
                Consumer<ShiftModel>(builder: (context, shift, child) {
                  if (shift.upComingRes == null ||
                      shift.pastShift == null && !shift.isloading) {
                    return Center(
                      child: ctext(text: "No shifts Yet"),
                    );
                  }
                  List<UpcomingAttendance> upcoming =
                      shift.upComingRes!.upcomingAttendance ?? [];

                  List<UpcomingAttendance> past =
                      shift.pastShift!.pastShift ?? [];

                  List<UpcomingAttendance>? shifts =
                      value.past ? past : upcoming;

                  return shifts.isNotEmpty
                      ? Column(
                          children: shifts.map((e) {
                          return
                              // ...List.generate(shifts.length, (index) {
                              //   index = index + 1;
                              //   final e = shifts[index];
                              Padding(
                            padding: universalPadding,
                            child: SingleShift(
                              id: e.id ?? 0,
                              day: capitalizeFirst(e.day.toString()),
                              time:
                                  "${dateFormat.format(e.startDateTime!)} - ${dateFormat.format(e.endDateTime!)}",
                              date: " ${dateTimeGetter(e.startDateTime)}",
                              shift: e.shift,
                            ),
                          );
                        }).toList())
                      : Center(
                          child: Column(
                            children: [
                              const SizedBox(
                                height: 30,
                              ),
                              value.filtered
                                  ? ctext(text: "No Matching Shifts")
                                  : ctext(text: "No shifts here"),
                              const SizedBox(
                                height: 20,
                              ),
                              value.filtered
                                  ? InkWell(
                                      splashColor: green,
                                      onTap: () {
                                        value.fetchUpcoming();
                                      },
                                      child: Container(
                                        height: 35,
                                        width: 200.w,
                                        decoration: BoxDecoration(
                                            border: Border.all(color: green)),
                                        child: Center(
                                          child: ctext(
                                              text: "Reset Filters",
                                              color: green),
                                        ),
                                      ),
                                    )
                                  : const SizedBox(),
                            ],
                          ),
                        );
                }),
                const SizedBox(
                  height: 40,
                ),
              ],
            );
          }),
        ),
      ),
    ));
  }
}
