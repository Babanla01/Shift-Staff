import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/widgets/loading.dart';
import 'package:shifty_app/Screens/widgets/single_shift.dart';
import 'package:shifty_app/components/custombtn.dart';
import 'package:shifty_app/state/shift_model.dart';

import '../../models/upcoming_response.dart';
import '../../utils/constant_helper.dart';

class UpcommingList extends StatelessWidget {
  const UpcommingList({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ShiftModel>(
        builder: (context, shift, child) {
      List<UpcomingAttendance>? shifts;
      if (shift.upComingRes != null) {
        shifts = shift.upComingRes!.upcomingAttendance;
      } else {
        shifts = [];
      }
      if (shift.isloading) {
        return const Center(
          child: LoadingProgress(),
        );
      }
      if (shifts != null) {
        return Padding(
          padding: universalPadding.copyWith(bottom: 40),
          child: SizedBox(
            height: designSize.height.h - 80,
            child: ListView.builder(
                itemCount: shifts.length,
                itemBuilder: (context, index) {
                  UpcomingAttendance shift = shifts![index];
                  var dateFormat = DateFormat("hh:mm aa");

                  return SingleShift(
                    id: shift.id??0,
                    day: capitalizeFirst(shift.day.toString()),
                    time:
                        "${dateFormat.format(shift.startDateTime!)} - ${dateFormat.format(shift.endDateTime!)}",
                    date:
                        " ${dateTimeGetter(shift.startDateTime)}",
                    shift: shift.shift,
                  );
                }),
          ),
        );
      }
      return Center(
        child: ctext(text: "No Upcomming shifts"),
      );
    });
  }
}
