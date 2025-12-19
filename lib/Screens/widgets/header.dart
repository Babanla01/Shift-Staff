import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../utils/colors.dart';
import '../../utils/constant_helper.dart';

class Header extends StatefulWidget {
  //const Header({Key? key}) : super(key: key);
  String? pageTitle;
  int? formerPageIndex;
  bool? color;
  Color? backgroundColor;
  Widget? more;
  Header(
      {this.pageTitle,
      this.formerPageIndex,
      this.color,
      this.more,
      this.backgroundColor});

  @override
  _HeaderState createState() => _HeaderState();
}

class _HeaderState extends State<Header> {
  ShiftyColor shiftyColor = ShiftyColor();
  @override
  Widget build(BuildContext context) {
    var text = widget.pageTitle;
    return Container(
      height: 80,
      width: double.infinity,
      color: white,
      padding: universalPadding.copyWith(bottom: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // text == "Attendance Details"
          //     ?
          //     : const SizedBox(),
          Row(
            children: [
              Text(
                text!,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                style: TextStyle(
                    color: darkgreen,
                    fontFamily: "Helvetica Bold",
                    fontSize: 22,
                    fontWeight: FontWeight.bold),
              ),
              const Expanded(child: SizedBox()),
              widget.more!,
            ],
          )
        ],
      ),
    );
  }
}

class EditHeader extends StatefulWidget {
  //const EditHeader({Key? key}) : super(key: key);
  String? title;
  int? linkId;
  bool? color;
  String? shiftId;
  EditHeader(
      {this.title, this.linkId, this.color, this.shiftId});
  @override
  State<EditHeader> createState() => _EditHeaderState();
}

class _EditHeaderState extends State<EditHeader> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      height: 70,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          InkWell(
              onTap: () {
                // Provider.of<NavigationProvider>(context,
                //         listen: false)
                //     .parseName(
                //         widget.linkId, widget.shiftId, "");
              },
              child: widget.color != true
                  ? SvgPicture.asset(
                      "assets/backbutton.svg")
                  : SvgPicture.asset(
                      "assets/white_backbutton.svg")),
          const SizedBox(width: 35),
          Text(widget.title!,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: "Helvetica Bold",
                  fontSize: 23,
                  color: widget.color == true
                      ? Colors.white
                      : Colors.black)),
        ],
      ),
    );
  }
}
