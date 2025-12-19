import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/widgets/loading.dart';
import 'package:shifty_app/Screens/widgets/top_part.dart';
import 'package:shifty_app/state/authentication_model.dart';
import 'package:shifty_app/utils/colors.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../../components/custom_input.dart';
import '../../components/custombtn.dart';

class NewPasswordScreen extends StatelessWidget {
  const NewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      body: Consumer<AuthenticationViewModel>(builder: (context, value, child) {
        return Padding(
          padding: universalPadding,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TopPart(),
                Text(
                  'Enter new password',
                  // textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                      color: darkgreen,
                      fontSize: 28,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: 10.h,
                ),
                Center(
                  child: ctext(
                      text: 'Enter your new preferred password ',
                      color: lightgreen),
                ),
                SizedBox(
                  height: 10.h,
                ),
                ctext(text: 'New password', color: weird),
                CustomInputPassword(
                  controller: value.newPassController,
                ),
                SizedBox(
                  height: 20.h,
                ),
                ctext(text: 'Retype new password', color: weird),
                CustomInputPassword(
                  controller: value.newPass1Controller,
                ),
                SizedBox(
                  height: 10.h,
                ),
                const Flexible(fit: FlexFit.loose, child: SizedBox()),
                SizedBox(
                  height: 100.h,
                  child: value.isloading ? const LoadingProgress() : null,
                ),
                GreenSubButton(
                  pressedFunction: () {
                    if (value.newPassController.text == '' ||
                        value.newPass1Controller.text == '') {
                      showErrorSnack('All fields are required', context);
                    } else {
                      value.changePassword(context);
                    }
                  },
                ),
                SizedBox(
                  height: 50.h,
                ),
              ],
            ),
          ),
        );
      }),
    ));
  }
}
