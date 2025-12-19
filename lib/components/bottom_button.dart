import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shifty_app/utils/colors.dart';

class CustomIconButton2 extends StatelessWidget {
  const CustomIconButton2({
    this.mainfocus = false,
    required this.svglink,
    required this.onTap,
    this.iconsize,
    this.backgroundcolor,
    this.iconcolor,
    this.icon,
    Key? key,
  }) : super(key: key);

  final bool mainfocus;
  final String svglink;
  final Function() onTap;
  final Widget? icon;
  final double? iconsize;
  final Color? backgroundcolor;
  final Color? iconcolor;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Container(
      margin: EdgeInsets.only(bottom: height * 0.01),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(35),
        child: Material(
          color: white,
          child: InkWell(
            onTap: onTap,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: icon ??
                      SvgPicture.asset(
                        svglink,
                        color: mainfocus
                            ? green
                            : bottomdisabled,
                        width: iconsize ?? 20,
                      ),
                ),
                mainfocus
                    ? Container(
                        margin:
                            const EdgeInsets.only(top: 0.5),
                        color: bottomdisabled,
                        width: 8,
                        height: 2,
                      )
                    : const SizedBox(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
