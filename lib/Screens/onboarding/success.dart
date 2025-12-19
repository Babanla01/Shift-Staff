import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shifty_app/Screens/onboarding/continue_with_mail.dart';
import 'package:shifty_app/Screens/route_build.dart';
import 'package:shifty_app/utils/colors.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../../components/custombtn.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: universalPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 200.h,
            ),
            Center(child: SvgPicture.asset('assets/svgicon/success.svg')),
            ctext(
                text: 'Password Changed',
                color: weird,
                fontWeight: FontWeight.w600,
                fontsize: 28.sm),
            SizedBox(
              height: 20.h,
            ),
            ctext(
                text: 'You have successfully reset your password',
                color: weird),
            SizedBox(
              height: 100,
            ),
            GreenSubButton(
              text: 'Go back to Login',
              pressedFunction: () {
                Navigator.of(context)
                    .push(createRoute(page: const ContinueWithEmailScreen()));
              },
            ),
            SizedBox(
              height: 50.h,
            ),
          ],
        ),
      ),
    ));
  }
}
