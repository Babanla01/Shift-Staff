import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/state/authentication_model.dart';

import '../utils/colors.dart';

class CustomInput extends StatelessWidget {
  final String hint;
  TextEditingController? controller;

  CustomInput({Key? key, this.hint = '', this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child:
          Consumer<AuthenticationViewModel>(builder: (context, value, child) {
        return TextFormField(
            controller: controller,
            maxLines: 1,
            cursorColor: darkgreen,
            style: GoogleFonts.montserrat(
                color: darkgreen, fontSize: 17.sp, fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              isDense: true,
              errorStyle: GoogleFonts.montserrat(
                  color: Colors.red.withOpacity(0.75),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w300),
              hintText: hint,
              hintStyle: GoogleFonts.montserrat(
                  color: darkgreen.withOpacity(0.75),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: lightgreen, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: lightgreen, width: 1),
              ),
              errorText: value.nameCheck,
              errorBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.redAccent, width: 1),
              ),
            ));
      }),
    );
  }
}

class CustomInputMail extends StatelessWidget {
  final String hint;
  TextEditingController? controller;

  CustomInputMail({Key? key, this.hint = '', this.controller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthenticationViewModel>(builder: (context, value, child) {
      return TextFormField(
          controller: controller,
          maxLines: 1,
          cursorColor: darkgreen,
          style: GoogleFonts.montserrat(
              color: darkgreen, fontSize: 17.sp, fontWeight: FontWeight.w600),
          decoration: InputDecoration(
            isDense: true,
            errorStyle: GoogleFonts.montserrat(
                color: Colors.red.withOpacity(0.75),
                fontSize: 12.sp,
                fontWeight: FontWeight.w300),
            hintText: hint,
            hintStyle: GoogleFonts.montserrat(
                color: darkgreen.withOpacity(0.75),
                fontSize: 16.sp,
                fontWeight: FontWeight.w600),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: lightgreen, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: lightgreen, width: 1),
            ),
            errorText: value.emailValidate(),
            errorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.redAccent, width: 1),
            ),
          ));
    });
  }
}

class CustomInputPassword extends StatelessWidget {
  final String hint;
  TextEditingController? controller;

  CustomInputPassword({Key? key, this.hint = '', this.controller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: Consumer<AuthenticationViewModel>(builder: (context, val, child) {
        return TextFormField(
          controller: controller,
          maxLines: 1,
          // validator: (){
          //   if()
          // },

          cursorColor: darkgreen,
          style: GoogleFonts.montserrat(
              color: darkgreen, fontSize: 17.sp, fontWeight: FontWeight.w600),
          obscureText: val.viewPass,

          decoration: InputDecoration(
            isDense: true,
            errorText: val.passCheck,

            // 'Invalid credentials please try again',
            suffixIcon: GestureDetector(
              onTap: () => val.passVisibility(),
              child: Icon(
                Icons.remove_red_eye,
                color: weird,
                size: 24.sm,
              ),
            ),
            errorStyle: GoogleFonts.montserrat(
                color: Colors.red.withOpacity(0.75),
                fontSize: 12.sp,
                fontWeight: FontWeight.w300),
            hintText: hint,
            hintStyle: GoogleFonts.montserrat(
                color: darkgreen.withOpacity(0.75),
                fontSize: 16.sp,
                fontWeight: FontWeight.w500),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: lightgreen, width: 1),
            ),

            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: lightgreen, width: 1),
            ),
            errorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.redAccent, width: 1),
            ),
          ),
        );
      }),
    );
  }
}
