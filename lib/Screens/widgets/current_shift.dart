import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/widgets/single_shift.dart';
import 'package:shifty_app/state/shift_model.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../../components/custombtn.dart';
import '../../utils/colors.dart';
import '../alert.dart';

class CurrentShift extends StatelessWidget {
  const CurrentShift({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 230,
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
                    SizedBox(
                      width: 20.w,
                    ),
                    // shift.listDTE![0] == "0"
                    //     ?
                    smallColumn(
                        color: green,
                        text: shift.listDTE![0].toString(),
                        type: 'DAYS'),
                    // : const SizedBox(),
                    smallColumn(
                        color: green,
                        text: shift.listDTE![1].toString(),
                        type: 'HOURS'),
                    smallColumn(
                        color: green,
                        text: shift.listDTE![2].toString(),
                        type: 'MINUTES'),
                    smallColumn(
                        color: green,
                        text: shift.listDTE![3].toString(),
                        type: 'SECONDS',
                        isLast: true),
                    const SizedBox(
                      width: 20,
                    ),
                  ]),
              const Expanded(child: SizedBox()),
              GestureDetector(
                onTap: () {
                  
              
                    showShiftWarning(context, "stop");
              
                },
                child: Container(
                  height: 40,
                  width: 282.w,
                  margin: const EdgeInsets.only(
                      top: 15, bottom: 25),
                  decoration: BoxDecoration(
                    color: red,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Center(
                      child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.stop,
                        color: white,
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      ctext(
                          text: 'Clock out',
                          color: white,
                          fontWeight: FontWeight.w600),
                    ],
                  )),
                ),
              )
            ],
          );
        }));
  }
}
