import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/widgets/label_text.dart';
import 'package:shifty_app/models/all_facilities_res.dart';
import 'package:shifty_app/state/authentication_model.dart';
import 'package:shifty_app/utils/colors.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../../components/custom_input.dart';
import '../../components/custombtn.dart';
import '../../components/green_back_btn.dart';

class UpdateProfile1 extends StatelessWidget {
  bool isFirst;
  UpdateProfile1({super.key, this.isFirst = true});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: Padding(
        padding: universalPadding,
        child: Consumer<AuthenticationViewModel>(
            builder: (context, value, child) {
          return SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 20,
                ),
                GreenBackButton(),
                const SizedBox(
                  height: 20,
                ),
                bigText(text: 'Update Profile'),
                SizedBox(
                  height: 20.h,
                ),
                Align(
                  alignment: Alignment.center,
                  child: GestureDetector(
                    onTap: () => value.openImagePicker(),
                    child: Container(
                      height: 120.w,
                      width: 120.w,
                      decoration: BoxDecoration(
                        color: faintfill1,
                        shape: BoxShape.circle,
                        image: DecorationImage(
                            image: value.profilepicture !=
                                    null
                                ? Image.file(value
                                        .profilepicture)
                                    .image
                                : const AssetImage(
                                    'assets/images/addimage.png')),
                      ),
                      child: const Center(
                        child: SizedBox(
                            // width: 40.w,
                            // height: 40.w,
                            // child: SvgPicture.asset(
                            //   'assets/svgicon/add_image.svg',
                            // ),
                            ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10.h,
                ),
                labelText('First Name'),
                SizedBox(
                  height: 10.h,
                ),
                CustomInput(
                  hint: '',
                  controller: value.firstnameController,
                ),
                SizedBox(
                  height: 10.h,
                ),
                labelText('Last Name'),
                SizedBox(
                  height: 10.h,
                ),
                CustomInput(
                  hint: '',
                  controller: value.lastnameController,
                ),
                SizedBox(
                  height: 10.h,
                ),
                labelText('Gender'),
                SizedBox(
                  height: 10.h,
                ),
                DropdownButtonFormField<String>(
                  // value: value.dropdownValue,
                  onChanged: ((newvalue) {
                    value.onchanged(newvalue);
                  }),
                  decoration: InputDecoration(
                    isDense: true,
                    errorStyle: GoogleFonts.montserrat(
                        color: Colors.red.withOpacity(0.75),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w300),
                    hintText: 'Select Gender',
                    hintStyle: GoogleFonts.montserrat(
                        color: darkgreen.withOpacity(0.75),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: lightgreen, width: 1),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: lightgreen, width: 1),
                    ),
                    errorBorder: const OutlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.redAccent,
                          width: 1),
                    ),
                  ),
                  items: <String>[
                    'Male',
                    'Female',
                  ].map<DropdownMenuItem<String>>(
                      (String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: ctext(text: value),
                    );
                  }).toList(),
                ),
                SizedBox(
                  height: 10.h,
                ),
                labelText('Facility'),
                SizedBox(
                  height: 10.h,
                ),
                DropdownButtonFormField<Facility>(
                  // value: value.dropdownValue,

                  onChanged: ((newvalue) {
                    value.onchangedFacility(newvalue!);
                  }),
                  decoration: InputDecoration(
                    prefixIcon: Padding(
                      padding:
                          const EdgeInsetsDirectional.only(
                              start: 10.0, end: 10),
                      child: SvgPicture.asset(
                        '${svgPath}facility.svg',
                      ),
                    ),
                    isDense: true,
                    errorStyle: GoogleFonts.montserrat(
                        color: Colors.red.withOpacity(0.75),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w300),
                    hintText: 'Select Facility',
                    hintStyle: GoogleFonts.montserrat(
                        color: darkgreen.withOpacity(0.75),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: lightgreen, width: 1),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: lightgreen, width: 1),
                    ),
                    errorBorder: const OutlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.redAccent,
                          width: 1),
                    ),
                  ),
                  items: value.allFacilities!
                      .map<DropdownMenuItem<Facility>>(
                          (Facility value) {
                    return DropdownMenuItem<Facility>(
                      value: value,
                      child: ctext(text: value.name),
                    );
                  }).toList(),
                ),
                const SizedBox(
                  height: 20,
                ),
                const Flexible(
                    fit: FlexFit.loose, child: SizedBox()),
                GreenSubButton(
                  pressedFunction: () async {
                    value.namesValid();
                    if (value.nameCheck == null) {
                      await value
                          .createStaff(context)
                          .then((val) {
                        value.updateProfile(context);
                      });
                    }
                  },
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
