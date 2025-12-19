import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/widgets/loading.dart';
import 'package:shifty_app/components/custom_appbar.dart';
import 'package:shifty_app/components/custombtn.dart';
import 'package:shifty_app/models/upcoming_response.dart';
import 'package:shifty_app/state/authentication_model.dart';
import 'package:shifty_app/state/shift_model.dart';
import 'package:shifty_app/utils/colors.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../widgets/current_shift.dart';
import '../widgets/empty_dashboard.dart';
import '../widgets/next_shift.dart';
import '../widgets/single_shift.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var dateFormat = DateFormat("hh:mm aa");
    return SafeArea(
        child: Scaffold(
      backgroundColor: white,
      // appBar: customAppBar(),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child:
            Consumer2<ShiftModel, AuthenticationViewModel>(
                builder: (context, shift, auth, child) {
          if (shift.currentAttendance == null &&
              shift.isloading) {
            return const Center(
              child: LoadingProgress(),
            );
          }

          if (shift.nextAttendance == null) {
            return emptyDashboard(context);
          } else {
            List<dynamic> listPer =
                shift.listPer ?? [0, 0, 0, 0];

            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                newAppBar(
                    text:
                        "Welcome back, ${auth.profile == null ? "..." : auth.profile!.user!.firstName}!"),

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
                      borderRadius:
                          BorderRadius.circular(20),
                      gradient: LinearGradient(
                          colors: [green, darkgreen])),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: universalPadding,
                        child: ctext(
                            text:
                                "Time before the next shift",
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

                SizedBox(
                  height: 30.h,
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
                  height: 10.h,
                ),
                shift.upComingRes != null
                    ? shift.upComingRes!
                                .upcomingAttendance !=
                            null
                        ? Column(
                            children: shift.upComingRes!
                                .upcomingAttendance!
                                .map((e) {
                            return Padding(
                              padding: universalPadding,
                              child: SingleShift(
                                id: e.id ?? 0,
                                day: capitalizeFirst(
                                    e.day.toString()),
                                time:
                                    "${dateFormat.format(e.startDateTime!)} - ${dateFormat.format(e.endDateTime!)}",
                                date:
                                    " ${dateTimeGetter(e.startDateTime)}",
                                shift: e.shift,
                              ),
                            );
                          }).toList())
                        : const SizedBox()
                    : const SizedBox(),

                SizedBox(
                  height: 50.h,
                ),
              ],
            );
          }
        }),
      ),
    ));
  }
}

List<Widget>? upcomingHome(
    {List<UpcomingAttendance>? list}) {
  var dateFormat = DateFormat("hh:mm aa");
  if (list!.isEmpty) {
    return null;
  }
  return list.map((e) {
    return Padding(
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
  }).toList();
}
