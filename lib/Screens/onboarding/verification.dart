import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/widgets/loading.dart';
import 'package:shifty_app/Screens/widgets/top_part.dart';
import 'package:shifty_app/state/authentication_model.dart';
import 'package:shifty_app/utils/colors.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../../components/custombtn.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: universalPadding,
          child: Consumer<AuthenticationViewModel>(
            builder: (context, state, child) {
              // User user = state.user;
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TopPart(),
                  Center(child: bigText(text: 'Verificaton')),
                  SizedBox(
                    height: 10.h,
                  ),
                  Text(
                    'A verification code has been sent to your email ${state.emailController.text}',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.montserrat(
                        color: darkgreen,
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w300),
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                  ctext(
                      text: 'Enter verification code',
                      fontsize: 17,
                      color: weird),
                  SizedBox(
                    height: 10.h,
                  ),
                  Container(
                    height: 50,
                    padding: EdgeInsets.all(20.r),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6.0.r),
                        border: Border.all(
                            color: border.withOpacity(0.5), width: 1)),
                    child: Center(
                      child: OTPTextField(
                        controller: state.otpController,
                        length: 6,
                        width: 200,
                        fieldWidth: 30,
                        style: const TextStyle(fontSize: 17),
                        textFieldAlignment: MainAxisAlignment.spaceAround,
                        fieldStyle: FieldStyle.underline,
                        onChanged: ((value) {
                          // otpController.set(['2', '3', '5', '5']);
                          // setState(() {});
                        }),
                        onCompleted: (pin) {
                          state.setPin(pin);
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      ctext(
                          text: 'Didn\'t receive the code ',
                          color: Colors.black),
                      InkWell(
                        splashColor: blue.withOpacity(0.5),
                        radius: 80.r,
                        onTap: () {
                          // state.checkOtp(context);

                          state.forgotPassword(context);
                        },
                        child: ctext(text: 'Resend?', color: blue),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 100.h,
                    child: state.isloading ? const LoadingProgress() : null,
                  ),
                  // const Expanded(child: SizedBox()),
                  GreenSubButton(
                    pressedFunction: () {
                      // Navigator.of(context).push(
                      //   createRoute(
                      //     page: const NewPasswordScreen(),
                      //   ),
                      // );

                      state.checkOtp(context);
                    },
                  ),
                  SizedBox(
                    height: 50.h,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    ));
  }
}
