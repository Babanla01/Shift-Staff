import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/colors.dart';

class GreenSubButton extends StatelessWidget {
  final Function()? pressedFunction;
  String? text;
  Color? color;
  GreenSubButton({
    Key? key,
    this.text,
    this.color,
    required this.pressedFunction,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: GestureDetector(
        onTap: pressedFunction,
        child: Container(
          width: 300.w,
          height: 45.w,
          decoration: BoxDecoration(
            color: color ?? green,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Center(
              //  borderRadius: BorderRadius.circular(50),
              //   style: ElevatedButton.styleFrom(

              //     backgroundColor:
              //     minimumSize: Size(180.w, 45.h),
              //     maximumSize: Size(180.w, 45.h),
              //   ),

              child: ctext(
                  color: white,
                  text: text ?? 'Submit',
                  fontWeight: FontWeight.w500,
                  fontsize: 17)
              // Text(text ?? 'Submit'),
              ),
        ),
      ),
    );
  }
}

Widget bigText({String? text}) {
  return Text(
    text!,
    // textAlign: TextAlign.center,
    style: GoogleFonts.montserrat(
        color: darkgreen, fontSize: 22, fontWeight: FontWeight.bold),
  );
}

Widget ctext({
  String? text,
  Color? color,
  double? fontsize,
  FontWeight? fontWeight,
}) {
  return Text(
    text ?? '',
    // overflow: TextOverflow.ellipsis,

    style: TextStyle(
        fontFamily: 'Helvetica',
        color: color ?? darkgreen,
        fontSize: fontsize ?? 17.sm,
        fontWeight: fontWeight ?? FontWeight.normal),
  );
}
