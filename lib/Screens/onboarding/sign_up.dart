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

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      body: Consumer<AuthenticationViewModel>(builder: (context, value, child) {
        if (value.isloading) {
          return const LoadingProgress();
        }
        return Padding(
          padding: universalPadding,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TopPart(),
                Text(
                  'Create your account',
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
                      text: 'Signup with an invitation code below',
                      color: lightgreen),
                ),
                SizedBox(
                  height: 10.h,
                ),
                SizedBox(
                  height: 10.h,
                ),
                ctext(text: 'Email', color: weird),
                CustomInputMail(
                  controller: value.emailController,
                ),
                SizedBox(
                  height: 20.h,
                ),
                ctext(text: 'Invitation Code', color: weird),
                CustomInput(
                  hint: '',
                  controller: value.codeController,
                ),
                SizedBox(
                  height: 20.h,
                ),
                Flexible(
                    fit: FlexFit.loose,
                    child: SizedBox(
                      height: 20,
                      child: value.isloading ? const LoadingProgress() : null,
                    )),
                GreenSubButton(
                  pressedFunction: () {
                    if (value.emailController.text == '' ||
                        value.codeController.text == '') {
                      showErrorSnack('All fields are required', context);
                    } else {
                      value.acceptInvite(context);
                    }
                  },
                ),
                SizedBox(
                  height: 40.h,
                ),
              ],
            ),
          ),
        );
      }),
    ));
  }
}
