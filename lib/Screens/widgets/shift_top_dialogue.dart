import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../components/custombtn.dart';
import '../../state/shift_model.dart';
import '../../utils/colors.dart';

class TopDialogue extends StatelessWidget {
  const TopDialogue({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ShiftModel>(
        builder: (context, val, child) {
      return !val.past
          ? Container(
              height: 45,
              decoration: BoxDecoration(
                border: Border.all(color: shiftborder),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    splashColor: white,
                    radius: 40,
                    onTap: () {
                      val.viewPast(false);
                    },
                    child: Container(
                      width: 200.w,
                      height: 45,
                      decoration: BoxDecoration(
                          color: green.withOpacity(0.05),
                          borderRadius:
                              const BorderRadius.only(
                                  bottomLeft:
                                      Radius.circular(8),
                                  topLeft:
                                      Radius.circular(8)),
                          border: Border.all(
                              color:
                                  green.withOpacity(0.5))),
                      child: Center(
                        child: ctext(
                            text: "Upcoming",
                            fontWeight: FontWeight.w600,
                            fontsize: 14,
                            color: green),
                      ),
                    ),
                  ),
                  InkWell(
                    splashColor: white,
                    radius: 40,
                    onTap: () {
                      val.viewPast(true);
                    },
                    child: SizedBox(
                      width: 160.w,
                      height: 45,
                      // decoration: BoxDecoration(
                      //     color: white,
                      //     borderRadius:
                      //         BorderRadius.circular(50)),
                      child: Center(
                        child: ctext(
                            text: "Past",
                            fontWeight: FontWeight.w600,
                            fontsize: 14,
                            color: border.withOpacity(0.6)),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : Container(
              height: 45,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: shiftborder),
              ),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    splashColor: white,
                    radius: 40,
                    onTap: () {
                      val.viewPast(false);
                    },
                    child: SizedBox(
                      width: 160.w,
                      height: 45,
                      child: Center(
                        child: ctext(
                            text: "Upcoming",
                            fontWeight: FontWeight.w600,
                            fontsize: 14,
                            color: border.withOpacity(0.6)),
                      ),
                    ),
                  ),
                  InkWell(
                    splashColor: white,
                    radius: 40,
                    onTap: () {
                      val.viewPast(true);
                    },
                    child: Container(
                      width: 200.w,
                      height: 45,
                      decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.only(
                                  bottomRight:
                                      Radius.circular(8),
                                  topRight:
                                      Radius.circular(8)),
                          color: green.withOpacity(0.05),
                          border: Border.all(
                              color:
                                  green.withOpacity(0.5))),
                      child: Center(
                        child: ctext(
                            text: "Past",
                            fontWeight: FontWeight.w600,
                            fontsize: 14,
                            color: green),
                      ),
                    ),
                  ),
                ],
              ),
            );
    });
  }
}
