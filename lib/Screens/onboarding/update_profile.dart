import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/widgets/label_text.dart';
import 'package:shifty_app/Screens/widgets/loading.dart';
import 'package:shifty_app/models/all_facilities_res.dart';
import 'package:shifty_app/state/authentication_model.dart';
import 'package:shifty_app/utils/colors.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../../components/custom_input.dart';
import '../../components/custombtn.dart';
import '../../components/green_back_btn.dart';

class UpdateProfile extends StatelessWidget {
  bool isFirst;
  UpdateProfile({super.key, this.isFirst = true});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: Padding(
        padding: universalPadding,
        child:
            Consumer<AuthenticationViewModel>(builder: (context, value, child) {
          if (value.isloading) {
            return const LoadingProgress();
          }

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
                // Align(
                //   alignment: Alignment.center,
                //   child: GestureDetector(
                //     onTap: () => value.openImagePicker(),
                //     child: Container(
                //       height: 120.w,
                //       width: 120.w,
                //       decoration: BoxDecoration(
                //         color: faintfill1,
                //         shape: BoxShape.circle,
                //         image: DecorationImage(
                //             image: value.profilepicture != null
                //                 ? Image.file(value.profilepicture).image
                //                 : const AssetImage(
                //                     'assets/images/addimage.png')),
                //       ),
                //       child: const Center(
                //         child: SizedBox(
                //             // width: 40.w,
                //             // height: 40.w,
                //             // child: SvgPicture.asset(
                //             //   'assets/svgicon/add_image.svg',
                //             // ),
                //             ),
                //       ),
                //     ),
                //   ),
                // ),

                labelText('Email'),
                SizedBox(
                  height: 10.h,
                ),
                CustomInputMail(
                  hint: '',
                  controller: value.emailController,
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
                labelText('Password'),
                SizedBox(
                  height: 10.h,
                ),
                CustomInputPassword(
                  hint: '',
                  controller: value.passwordController,
                ),
                SizedBox(
                  height: 10.h,
                ),
                const Flexible(fit: FlexFit.loose, child: SizedBox()),
                GreenSubButton(
                  pressedFunction: () {
                    value.namesValid();

                    if (value.nameCheck == null) {
                      value.updateProfile(context);
                    } else {
                      showErrorSnack('All fields are required', context);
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
