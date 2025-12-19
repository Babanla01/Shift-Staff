import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import '../../utils/colors.dart';

class ShiftDetails extends StatefulWidget {
  //const ShiftDetails({Key? key}) : super(key: key);

  @override
  _ShiftDetailsState createState() => _ShiftDetailsState();
}

class _ShiftDetailsState extends State<ShiftDetails> {
  ShiftyColor shiftyColor = ShiftyColor();
  bool visible = false;
  List<bool> isClicked = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Container(
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 14.0, right: 14.0),
                child: Container(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 17,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 0.0,
                          right: 0.0,
                        ),
                        child: Container(
                          width: 368,
                          height: 274,
                          decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius:
                                  BorderRadius.circular(7),
                              border: Border.all(
                                  color:
                                      Colors.transparent)),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 28.0,
                                left: 25.0,
                                right: 0.0,
                                bottom: 10.0),
                            child: Column(
                              children: [
                                Row(
                                  // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    const Padding(
                                      padding:
                                          EdgeInsets.only(
                                              bottom: 12.0),
                                      child: Icon(
                                          Icons
                                              .calendar_today,
                                          size: 34),
                                    ),
                                    const SizedBox(
                                      width: 30,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment
                                              .start,
                                      mainAxisAlignment:
                                          MainAxisAlignment
                                              .spaceEvenly,
                                      children: const [
                                        Text('Date & Time',
                                            style: TextStyle(
                                                fontSize:
                                                    18,
                                                fontFamily:
                                                    "Poppins Bold",
                                                fontWeight:
                                                    FontWeight
                                                        .w600)),
                                        SizedBox(height: 3),
                                        Text(
                                            'Wednesday, 02 Jun 21',
                                            style:
                                                TextStyle(
                                              fontSize: 18,
                                              fontFamily:
                                                  "Poppins Light",
                                            )),
                                        SizedBox(height: 2),
                                        Text('07:00 PM',
                                            style:
                                                TextStyle(
                                              fontSize: 18,
                                              fontFamily:
                                                  "Poppins Light",
                                            )),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                const Divider(),
                                const SizedBox(
                                  height: 10,
                                ),
                                SizedBox(
                                  height: 50,
                                  child: Row(children: [
                                    SvgPicture.asset(
                                        '${svgPath}arrow_swap.svg'),
                                    RichText(
                                      text: TextSpan(
                                        style: const TextStyle(
                                            color: Colors
                                                .black,
                                            fontSize: 36),
                                        children: <
                                            TextSpan>[
                                          const TextSpan(
                                              text:
                                                  'Shift Type',
                                              style: TextStyle(
                                                  fontSize:
                                                      16,
                                                  fontFamily:
                                                      "Poppins Bold",
                                                  fontWeight:
                                                      FontWeight
                                                          .w600)),
                                          TextSpan(
                                              text:
                                                  'Night Shift',
                                              style: GoogleFonts.montserrat(
                                                  height:
                                                      25,
                                                  fontSize:
                                                      16,
                                                  fontWeight:
                                                      FontWeight
                                                          .w400))
                                        ],
                                      ),
                                      textScaleFactor: 0.5,
                                    ),
                                  ]),
                                )
                              ],
                            ),
                          ),
                          // SizedBox(height: MediaQuery.of(context).size.height / 5.8),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              width: 187,
              height: 47,
              child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor:
                        Color(shiftyColor.colors["submit"]),
                  ),
                  child: const Text('Start Shift',
                      style: TextStyle(
                          fontFamily: "Poppins Light",
                          fontWeight: FontWeight.bold,
                          fontSize: 15))),
            ),
          ),
          const SizedBox(
            height: 30,
          ),
        ],
      ),
    );
  }
}
