import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/widgets/current_shift.dart';
import 'package:shifty_app/Screens/widgets/next_shift.dart';
import 'package:shifty_app/Screens/widgets/single_shift.dart';
import 'package:shifty_app/Screens/widgets/upcommings.dart';
import 'package:shifty_app/state/authentication_model.dart';
import 'package:shifty_app/state/shift_model.dart';

import '../../components/custom_appbar.dart';
import '../../components/custombtn.dart';
import '../../utils/colors.dart';
import '../../utils/constant_helper.dart';

Widget emptyDashboard(context) {
  var prof = Provider.of<AuthenticationViewModel>(context,
          listen: false)
      .profile;
  String username =
      prof == null ? "..." : prof.user!.firstName;
  return Consumer<ShiftModel>(
      builder: (context, shift, child) {
    List<dynamic> listPer = shift.listPer ?? [0, 0, 0, 0];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        newAppBar(text: "Welcome back, $username!"),

        SizedBox(
          height: 30.h,
        ),
        shift.currentAttendance != null
            ? shift.hasStarted
                ? const CurrentShift()
                : const NextShiftWidget()
            : const SizedBox(),
        SizedBox(
          height: 30.h,
        ),

        Container(
          height: 125,
          padding: const EdgeInsets.all(10),
          margin: universalPadding,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                  colors: [green, darkgreen])),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: universalPadding,
                  child: ctext(
                      text: "Time before the next shift",
                      fontWeight: FontWeight.bold,
                      fontsize: 20.sm,
                      color: white),
                ),
                const SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: universalPadding,
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.center,
                    children: [
                      smallColumn(
                          text: listPer[0].toString(),
                          type: '   DAYS'),
                      smallColumn(
                          text: listPer[1].toString(),
                          type: 'HOURS'),
                      smallColumn(
                          text: listPer[2].toString(),
                          type: 'MINUTES'),
                      smallColumn(
                          text: listPer[3].toString(),
                          type: 'SECONDS',
                          isLast: true),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 20.h,
        ),

        SizedBox(
          height: 20.h,
        ),

        // !UPCOMING SHIFTS

        Padding(
          padding: universalPadding,
          child: ctext(
              text: "Upcoming Shifts",
              fontWeight: FontWeight.bold,
              fontsize: 20.sm,
              color: darkgreen),
        ),
        SizedBox(
          height: 40.h,
        ),
        const UpcommingList(),
        SizedBox(
          height: 40.h,
        ),
      ],
    );
  });
}
