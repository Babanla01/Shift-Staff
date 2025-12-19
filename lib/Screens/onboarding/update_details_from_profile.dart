import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/widgets/label_text.dart';
import 'package:shifty_app/Screens/widgets/loading.dart';
import 'package:shifty_app/models/all_facilities_res.dart';
import 'package:shifty_app/state/authentication_model.dart';
import 'package:shifty_app/utils/colors.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../../components/custom_input.dart';
import '../../components/custombtn.dart';
import '../../components/green_back_btn.dart';

class UpdateDetailsFromProfile extends StatelessWidget {
  bool isFirst;
  UpdateDetailsFromProfile({super.key, this.isFirst = true});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: Padding(
        padding: universalPadding,
        child:
            Consumer<AuthenticationViewModel>(builder: (context, value, child) {
          if (value.isloading) {
            return const LoadingProgress();
          }

          return SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 20,
                ),
                GreenBackButton(),
                const SizedBox(
                  height: 20,
                ),
                bigText(text: 'Update Profile'),
                SizedBox(
                  height: 20.h,
                ),
                SizedBox(
                  height: 10.h,
                ),
                labelText('First Name'),
                SizedBox(
                  height: 10.h,
                ),
                CustomInput(
                  hint: '',
                  controller: value.firstnameController,
                ),
                SizedBox(
                  height: 10.h,
                ),
                labelText('Last Name'),
                SizedBox(
                  height: 10.h,
                ),
                CustomInput(
                  hint: '',
                  controller: value.lastnameController,
                ),
                SizedBox(
                  height: 10.h,
                ),
                const Flexible(fit: FlexFit.loose, child: SizedBox()),
                GreenSubButton(
                  pressedFunction: () {
                    value.namesValid();

                    if (value.nameCheck == null) {
                      value.updateDetailsFromProfile(context);
                    } else {
                      showErrorSnack('All fields are required', context);
                    }
                  },
                ),
                SizedBox(
                  height: 50.h,
                ),
              ],
            ),
          );
        }),
      ),
    ));
  }
}
