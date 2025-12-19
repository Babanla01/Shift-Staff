import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/onboarding/update_details_from_profile.dart';
import 'package:shifty_app/Screens/onboarding/update_profile.dart';
import 'package:shifty_app/Screens/widgets/loading.dart';
import 'package:shifty_app/components/custombtn.dart';
import 'package:shifty_app/state/authentication_model.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../../models/sign_up_response.dart';
import '../../utils/colors.dart';
import '../../utils/storage_util.dart';
import '../onboarding/continue_with_mail.dart';
import '../route_build.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  ShiftyColor shiftyColor = ShiftyColor();

  Widget deleteBody() => AlertDialog(
        title: const Text("Delete Account"),
        content: const Text("Are you sure you want to delete your account?"),
        actions: [
          OutlinedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                "Cancel",
                style: TextStyle(color: black),
              )),
          ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: red,
              ),
              onPressed: () async {
                showDialog(
                  context: context,
                  builder: (context) => const AlertDialog(
                    content: Row(
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(
                          width: 10,
                        ),
                        Text("Deleting Account")
                      ],
                    ),
                  ),
                );
                String id = StorageUtil.getString(key: 'id');
                Provider.of<AuthenticationViewModel>(context, listen: false)
                    .deleteAccount(id)
                    .then((value) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(value)));
                  Navigator.pop(context);
                  Navigator.pop(context);
                  StorageUtil.resetpreferencedata(key: 'id');
                  StorageUtil.resetpreferencedata(key: 'token');

                  Navigator.of(context).pushAndRemoveUntil(
                      createRoute(page: const ContinueWithEmailScreen()),
                      (route) => false);
                }).onError((error, stackTrace) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(error.toString().substring(0, 9))));
                });
              },
              child: const Text("Delete")),
        ],
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomSheet: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 219,
            height: 47,
            // padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ElevatedButton(
                style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color(0xFFFF715B)),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => deleteBody(),
                  );
                },
                child: const Text("Delete account")),
          ),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Consumer<AuthenticationViewModel>(
          builder: (context, value, child) {
            if (value.isloading) {
              return const LoadingProgress();
            }

            return Column(
              children: [
                Container(
                    decoration: const BoxDecoration(
                        gradient: LinearGradient(
                            colors: [Color(0xFF3EB489), Color(0xFF3E5641)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter)),
                    width: MediaQuery.of(context).size.width,
                    height: 350,
                    child: Center(
                        child: Column(
                      children: [
                        const SizedBox(height: 50),
                        SizedBox(
                          width: 120,
                          height: 120,
                          child: Stack(
                            children: [
                              // GestureDetector(
                              //   onTap: () {
                              //     value.openImagePicker();
                              //   },
                              //   child: value.profile == null
                              //       ? Container(
                              //           decoration: BoxDecoration(
                              //             border: Border.all(
                              //               color: white.withGreen(240),
                              //             ),
                              //             shape: BoxShape.circle,
                              //           ),
                              //           child: Center(
                              //             child: ctext(
                              //               text: value.user.firstName
                              //                   .toString()
                              //                   .characters
                              //                   .first,
                              //               color: white,
                              //               fontsize: 45,
                              //             ),
                              //           ),
                              //         )
                              //       : Container(
                              //           decoration: BoxDecoration(
                              //               shape: BoxShape.circle,
                              //               image: DecorationImage(
                              //                   image: (value.profile!.profile!
                              //                                   .picture !=
                              //                               null
                              //                           ? NetworkImage(value
                              //                               .profile!
                              //                               .profile!
                              //                               .picture)
                              //                           : const AssetImage(
                              //                               "assets/realAvatar.jpg"))
                              //                       as ImageProvider,
                              //                   fit: BoxFit.fill)),
                              //         ),
                              // ),
                              Container(
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                        image: (const AssetImage(
                                                "assets/realAvatar.jpg"))
                                            as ImageProvider,
                                        fit: BoxFit.fill)),
                              ),
                              // Positioned(
                              //   top: 85,
                              //   right: 0,
                              //   child: SizedBox(
                              //     height: 30,
                              //     width: 30,
                              //     child: SvgPicture.asset(
                              //         "${svgPath}ph_camera-light.svg"),
                              //   ),
                              // )
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        ctext(
                            text:
                                "${value.user.firstName} ${value.user.lastName}",
                            color: Colors.white,
                            fontsize: 20),
                        const SizedBox(
                          height: 6,
                        ),
                        const Text("Staff",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontFamily: "Poppins Light")),
                        GestureDetector(
                          onTap: () {
                            User? user = value.user;
                            value.firstnameController.text = user!.firstName;
                            value.lastnameController.text = user.lastName;
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) =>
                                    UpdateDetailsFromProfile(isFirst: false)));
                          },
                          child: Container(
                            height: 40,
                            width: 160,
                            margin: const EdgeInsets.only(top: 15, bottom: 10),
                            decoration: BoxDecoration(
                              color: white,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Center(
                                child: ctext(
                                    text: 'Edit Profile', color: darkgreen)),
                          ),
                        )
                      ],
                    ))),
                Container(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 35),
                        child: Column(
                          children: [
                            const SizedBox(height: 30),
                            Align(
                                alignment: Alignment.topLeft,
                                child: ctext(
                                    text: 'Full name',
                                    fontsize: 14,
                                    color:
                                        Color(shiftyColor.colors["sub-head"]))),
                            const SizedBox(height: 10),
                            Container(
                                height: 50,
                                decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    border: Border(
                                        bottom: BorderSide(
                                      color:
                                          Color(shiftyColor.colors["sub-head"]),
                                    ))),
                                margin: const EdgeInsets.only(bottom: 0),
                                width: MediaQuery.of(context).size.height / 1.5,
                                child: ctext(
                                  text:
                                      "${value.user.firstName} ${value.user.lastName}" ??
                                          '',
                                  fontWeight: FontWeight.bold,
                                  color: black1,
                                  fontsize: 15,
                                )),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 35),
                        child: Column(
                          children: [
                            const SizedBox(height: 18),
                            Align(
                                alignment: Alignment.topLeft,
                                child: ctext(
                                    text: 'Email:',
                                    fontsize: 14,
                                    color:
                                        Color(shiftyColor.colors["sub-head"]))),
                            const SizedBox(height: 10),
                            Container(
                              height: 50,
                              decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  border: Border(
                                      bottom: BorderSide(
                                    color:
                                        Color(shiftyColor.colors["sub-head"]),
                                  ))),
                              margin: const EdgeInsets.only(bottom: 0),
                              width: MediaQuery.of(context).size.height / 1.5,
                              child: ctext(
                                text: value.user.email ?? '',
                                fontWeight: FontWeight.bold,
                                color: black1,
                                fontsize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height / 9,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10.0),
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: SizedBox(
                            width: 219,
                            height: 47,
                            child: TextButton(
                                onPressed: () {
                                  value.logOutStaff(context);
                                },
                                style: TextButton.styleFrom(
                                    foregroundColor: Colors.white,
                                    backgroundColor: const Color(0xFFFF715B)),
                                child: ctext(
                                  text: 'LogOut',
                                  fontsize: 16,
                                  color: white,
                                )),
                          ),
                        ),
                      ),
                      const SizedBox(height: 50)
                    ],
                  ),
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
