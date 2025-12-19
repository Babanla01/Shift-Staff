import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/state/shift_model.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../../components/custombtn.dart';
import '../../utils/colors.dart';
import '../alert.dart';

class NextShiftWidget extends StatelessWidget {
  const NextShiftWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 235,
        margin: universalPadding,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            color: lightblue,
            borderRadius: BorderRadius.circular(20)),
        child: Consumer<ShiftModel>(
            builder: (context, shift, child) {
          return Column(
            children: [
              ctext(
                  text: "Current shift",
                  fontsize: 22,
                  color: black,
                  fontWeight: FontWeight.bold),
              const SizedBox(
                height: 10,
              ),
              ctext(
                  text:
                      "${capitalizeFirst(shift.currentAttendance!.day)}, ${dateTimeGetter(shift.currentAttendance!.startDateTime)}",
                  color: black,
                  fontsize: 20,
                  fontWeight: FontWeight.w400),
              const SizedBox(
                height: 10,
              ),
              Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    startsStops(
                      name: "Start Time",
                      time: DateFormat("h:mma").format(
                        shift.currentAttendance!
                                .startDateTime ??
                            DateTime(0, 0, 0, 0),
                      ),
                    ),
                    const SizedBox(
                      width: 30,
                    ),
                    startsStops(
                      name: "End Time",
                      time: DateFormat("h:mma").format(
                        shift.currentAttendance!
                                .endDateTime ??
                            DateTime(0, 0, 0, 0),
                      ),
                    )
                  ]),
              const Expanded(child: SizedBox()),
              GestureDetector(
                onTap: () {
                  // if (shift.currentAttendance!.isAttended) {
                  //   showSnack("Shift is Already Attended",
                  //       context);
                  // } else {
                  showShiftWarning(context, "start");
                  // }
                },
                child: Container(
                  height: 40,
                  width: 282.w,
                  margin: const EdgeInsets.only(
                      top: 15, bottom: 25),
                  decoration: BoxDecoration(
                    color:
                        // shift.currentAttendance!.isAttended
                        // ? green.withOpacity(0.6)
                        // :
                        green,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Center(
                      child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        width: 20,
                      ),
                      ctext(
                          text:
                              //  shift.currentAttendance!
                              //         .isAttended
                              //     ? 'Attended'
                              // :
                              'Clock in',
                          fontWeight: FontWeight.w600,
                          color: white),
                    ],
                  )),
                ),
              )
            ],
          );
        }));
  }

  Widget startsStops({
    String? name,
    String? time,
  }) {
    return Column(
      children: [
        ctext(
            text: name,
            color: black,
            fontsize: 16,
            fontWeight: FontWeight.bold),
        const SizedBox(
          height: 6,
        ),
        ctext(
            text: time ?? '',
            color: black,
            fontsize: 20,
            fontWeight: FontWeight.w400)
      ],
    );
  }
}
