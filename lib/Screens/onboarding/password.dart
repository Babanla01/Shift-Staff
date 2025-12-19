import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/onboarding/reset.dart';
import 'package:shifty_app/utils/colors.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../../components/custom_input.dart';
import '../../components/custombtn.dart';
import '../../state/authentication_model.dart';
import '../route_build.dart';
import '../widgets/loading.dart';
import '../widgets/top_part.dart';

class PassWordScreen extends StatefulWidget {
  const PassWordScreen({super.key});

  @override
  State<PassWordScreen> createState() => _PassWordScreenState();
}

class _PassWordScreenState extends State<PassWordScreen> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      // resizeToAvoidBottomInset: false,
      body: Padding(
        padding: universalPadding,
        child:
            Consumer<AuthenticationViewModel>(builder: (context, value, child) {
          return SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TopPart(),
                Center(child: bigText(text: 'Enter password')),
                SizedBox(
                  height: 10.h,
                ),
                Center(
                  child: Text(
                    'Enter your password  to continue',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.montserrat(
                        color: darkgreen,
                        fontSize: 17,
                        fontWeight: FontWeight.w300),
                  ),
                ),
                SizedBox(
                  height: 30.h,
                ),
                Form(
                  key: _formKey,
                  child: CustomInputPassword(
                    hint: 'Password',
                    controller: value.passwordController,
                  ),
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
                value.isloading
                    ? SizedBox(
                        height: 300.h,
                        child: value.isloading ? const LoadingProgress() : null,
                      )
                    : SizedBox(
                        height: 300.h,
                      ),
                GreenSubButton(
                  pressedFunction: () async {
                    value.passValid();

                    bool? newUser = Provider.of<AuthenticationViewModel>(
                            context,
                            listen: false)
                        .userExist;
                    if (value.passCheck == null && newUser) {
                      value.loginStaff(context);
                    }
                  },
                ),
                value.isloading
                    ? const SizedBox()
                    : SizedBox(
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
