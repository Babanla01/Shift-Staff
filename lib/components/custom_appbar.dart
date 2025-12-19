import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shifty_app/Screens/widgets/filter_dialogue.dart';

import '../utils/colors.dart';
import '../utils/constant_helper.dart';

AppBar customAppBar() {
  return AppBar(
    backgroundColor: green,
    elevation: 0.0,
  );
}

Container newAppBar({String? text, BuildContext? context}) {
  return Container(
    height: 80,
    width: double.infinity,
    color: green,
    padding: universalPadding.copyWith(bottom: 20),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // text == "Attendance Details"
        //     ?
        //     : const SizedBox(),
        text == "Attendance"
            ? Row(
                children: [
                  Text(
                    text!,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: GoogleFonts.montserrat(
                        color: white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  const Expanded(child: SizedBox()),
                  GestureDetector(
                    onTap: () {
                      // showfilterdialog(context!);
                      Navigator.push(context!,
                          MaterialPageRoute(builder: (context) => Filter()));
                    },
                    child: Icon(
                      Icons.tune,
                      color: white,
                    ),
                  ),
                ],
              )
            : Text(
                text!,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                style: GoogleFonts.montserrat(
                    color: white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
      ],
    ),
  );
}
