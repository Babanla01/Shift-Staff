import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/colors.dart';

Widget labelText(String text) {
  return Text(
   text,
    style: GoogleFonts.montserrat(
        color: darkgreen,
        fontSize: 17.sp,
        fontWeight: FontWeight.w300),
  );
}
