import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../utils/colors.dart';

class GreenBackButton extends StatelessWidget {
  Color? color;
  GreenBackButton({Key? key, this.color}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: const BoxDecoration(shape: BoxShape.circle),
      margin: EdgeInsets.only(left: 4, top: 20.h),
      child: InkWell(
        radius: 60,
        splashColor: darkgreen,
        onTap: () {
          Navigator.of(context).pop();
        },
        child: Icon(Icons.arrow_back_ios),
        // child: SvgPicture.asset(
        //   '${svgPath}back.svg',
        //   color: color,
        //   height: 30,
        // ),
      ),
    );
  }
}
