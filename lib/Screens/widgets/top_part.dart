import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';

import '../../components/green_back_btn.dart';
import '../../utils/constant_helper.dart';

class TopPart extends StatelessWidget {
  const TopPart({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          child: Column(
            children: [
              GreenBackButton(),
            ],
          ),
        ),
        Center(child: SvgPicture.asset("${svgPath}lock.svg")),
        const SizedBox(
          height: 15,
        ),
      ],
    );
  }
}
