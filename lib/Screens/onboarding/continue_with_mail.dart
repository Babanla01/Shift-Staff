import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/onboarding/reset.dart';
import 'package:shifty_app/Screens/onboarding/sign_up.dart';
import 'package:shifty_app/Screens/route_build.dart';
import 'package:shifty_app/Screens/widgets/loading.dart';
import 'package:shifty_app/state/authentication_model.dart';
import 'package:shifty_app/utils/colors.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../../components/custom_input.dart';
import '../../components/custombtn.dart';

class ContinueWithEmailScreen extends StatefulWidget {
  const ContinueWithEmailScreen({super.key});

  @override
  State<ContinueWithEmailScreen> createState() =>
      _ContinueWithEmailScreenState();
}

class _ContinueWithEmailScreenState extends State<ContinueWithEmailScreen> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: Padding(
        padding: universalPadding,
        child:
            Consumer<AuthenticationViewModel>(builder: (context, state, child) {
          return SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 100.h,
                ),
                Center(child: SvgPicture.asset("${svgPath}lock.svg")),
                const SizedBox(
                  height: 15,
                ),
                Center(child: bigText(text: 'Signin to start a session')),
                SizedBox(
                  height: 10.h,
                ),
                Center(
                  child: Text(
                    'Enter your details to continue',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.montserrat(
                        color: darkgreen,
                        fontSize: 15,
                        fontWeight: FontWeight.w300),
                  ),
                ),
                SizedBox(
                  height: 40.h,
                ),
                CustomInputMail(
                  hint: 'Enter email address',
                  controller: state.emailController,
                ),
                SizedBox(
                  height: 25.h,
                ),
                CustomInputPassword(
                  hint: 'Password',
                  controller: state.passwordController,
                ),
                SizedBox(
                  height: 10.h,
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: InkWell(
                    splashColor: blue.withOpacity(0.5),
                    radius: 80.r,
                    onTap: () {
                      Navigator.of(context)
                          .push(createRoute(page: const ResetPasswordScreen()));
                    },
                    child: ctext(text: 'Forgot Password?', color: blue),
                  ),
                ),
                SizedBox(
                  height: 180.h,
                  child: state.isloading ? const LoadingProgress() : null,
                ),
                GreenSubButton(
                  text: 'Login',
                  pressedFunction: () {
                    final auth = Provider.of<AuthenticationViewModel>(context,
                        listen: false);
                    auth.emailValidate();

                    if (state.emailController.text == '' ||
                        state.passwordController.text == '') {
                      // auth.checkIfMailExist(context);
                      showErrorSnack('All fields are required', context);
                    } else {
                      state.loginStaff(context);
                    }
                  },
                ),
                const SizedBox(
                  height: 15,
                ),
                Center(
                  child: Wrap(
                    children: [
                      ctext(
                          text: "Don’t have an account?  ",
                          fontsize: 14,
                          color: weird),
                      GestureDetector(
                        onTap: () {
                          state.clearChecks();
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => const SignUpScreen()));
                        },
                        child:
                            ctext(text: "Sign Up", fontsize: 14, color: green),
                      ),
                    ],
                  ),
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
