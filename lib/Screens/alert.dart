import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/staff/landing.dart';
import 'package:shifty_app/components/custombtn.dart';
import 'package:shifty_app/state/shift_model.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../state/navigation_utiliy.dart';
import '../utils/colors.dart';

Future<bool> showShiftWarning(
    BuildContext context, String action,{
      String ?id
    }
    ) async {
  return await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset("${svgPath}caution.svg"),
            ctext(
              text: 'Are You Sure?',
              fontWeight: FontWeight.w700,
              fontsize: 20,
            )
          ],
        ),
        content: SizedBox(
          height: 130,
          child: Column(
            children: [
              ctext(
                text: action != "nota"
                    ? 'Are you sure you want to $action your shift?'
                    : "Are you sure you are NOT AVAILABLE for this shift?",
                fontWeight: FontWeight.w500,
                fontsize: 20,
              ),
              const Expanded(
                child: SizedBox(
                  height: 10,
                ),
              ),
              Consumer<ShiftModel>(
                  builder: (context, value, child) {
                return Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 100,
                      child: GreenSubButton(
                        color: red,
                        text: 'Cancel',
                        pressedFunction: () {
                          Navigator.of(context).pop(true);
                        },
                      ),
                    ),
                    SizedBox(
                      width: 100,
                      child: GreenSubButton(
                        pressedFunction: () {
                          if (action == "start") {
                            value.startShift(value
                                .currentAttendance!.id
                                .toString());
                            Navigator.of(context)
                                .pop(false);
                          }
                          if (action == "stop") {
                            Navigator.of(context)
                                .pop(false);
                            value.stopShift(value
                                .currentAttendance!.id
                                .toString());
                          }
                          if (action == 'nota') {
                            Navigator.of(context)
                                .pop(false);
                              Provider.of<BasicUtilityProvider>(
                                    context,
                                    listen: false)
                                .setRouteIndex(1);
                            Navigator.of(context)
                                .pushReplacement(
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const Navigation()));
                                             Provider.of<ShiftModel>(context,
                                    listen: false)
                                .markUnavailable(
                                    id.toString(),context);
                                     showSnack(
                                "Shift Successfully  marked unavailable",
                                context);
                                            

                          }
                        },
                        text: action == "nota"
                            ? "Yes"
                            : 'Continue',
                      ),
                    ),
                  ],
                );
              })
            ],
          ),
        ),
      );
    },
  );
}
