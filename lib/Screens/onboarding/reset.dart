import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/widgets/top_part.dart';
import 'package:shifty_app/state/authentication_model.dart';
import 'package:shifty_app/utils/colors.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../../components/custom_input.dart';
import '../../components/custombtn.dart';
import '../widgets/loading.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({Key? key}) : super(key: key);

  @override
  _ResetPasswordScreenState createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: universalPadding,
            child: Consumer<AuthenticationViewModel>(
              builder: (context, value, child) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TopPart(),
                    Center(child: bigText(text: 'Reset password')),
                    SizedBox(height: 10.h),
                    Text(
                      'We will send an email with verification code. Enter the code in the next step',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.montserrat(
                        color: darkgreen,
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    SizedBox(height: 30.h),
                    CustomInput(
                      hint: 'Enter email address',
                      controller: value.emailController,
                    ),
                    // SizedBox(height: 30.h), // Add spacing before the button
                    SizedBox(
                      height: 100.h,
                      child: value.isloading ? const LoadingProgress() : null,
                    ),
                    GreenSubButton(
                      text: 'Send Code',
                      pressedFunction: () {
                        setState(() {
                          isLoading = true;
                        });
                        value.forgotPassword(context);
                      },
                    ),
                    SizedBox(height: 50.h), // Add spacing after the button
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
