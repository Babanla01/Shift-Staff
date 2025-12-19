import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/utils/colors.dart';
import '../state/authentication_model.dart';
import '../state/navigation_utiliy.dart';
import '../state/shift_model.dart';
import 'bottom_button.dart';

class ButtomNavBar extends StatelessWidget {
  const ButtomNavBar({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Container(
      height: 60,
      width: width,
      decoration: BoxDecoration(
          color: white,
          border: const Border(
            top: BorderSide(
                width: 0.5, color: Color(0xffBDBDBD)),
          )),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          CustomIconButton2(
            onTap: () {
              Provider.of<ShiftModel>(context,
                      listen: false)
                  .fetchCurrentAttendaceReload();
              Provider.of<ShiftModel>(context,
                      listen: false)
                  .fetchNextAttendaceReload();
              Provider.of<ShiftModel>(context,
                      listen: false)
                  .fetchUpcoming();
              Provider.of<ShiftModel>(context,
                      listen: false)
                  .fetchPastShift();

              context
                  .read<BasicUtilityProvider>()
                  .setRouteIndex(0);
            },
            mainfocus: context
                        .watch<BasicUtilityProvider>()
                        .index ==
                    0
                ? true
                : false,
            svglink: 'assets/svgicon/home.svg',
            iconsize: 25.r,
          ),
          CustomIconButton2(
            onTap: () {
              // Provider.of<ShiftModel>(context,
              //         listen: false)
              //     .fetchUpcoming();

              context
                  .read<BasicUtilityProvider>()
                  .setRouteIndex(1);
            },
            mainfocus: context
                        .watch<BasicUtilityProvider>()
                        .index ==
                    1
                ? true
                : false,
            svglink: 'assets/svgicon/shift.svg',
            iconsize: 25.r,
          ),
          CustomIconButton2(
            onTap: () {
              if (Provider.of<AuthenticationViewModel>(
                          context,
                          listen: false)
                      .profile ==
                  null) {
                Provider.of<AuthenticationViewModel>(
                        context,
                        listen: false)
                    .getProfile();
              }

              context
                  .read<BasicUtilityProvider>()
                  .setRouteIndex(2);
            },
            mainfocus: context
                        .watch<BasicUtilityProvider>()
                        .index ==
                    2
                ? true
                : false,
            svglink: 'assets/svgicon/profile.svg',
            iconsize: 25.r,
          ),
        ],
      ),
    );
  }
}
