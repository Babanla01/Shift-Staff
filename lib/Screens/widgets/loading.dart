import 'package:flutter/material.dart';

import '../../utils/colors.dart';

class LoadingProgress extends StatelessWidget {
  const LoadingProgress({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    FocusNode(canRequestFocus: true);
    return Container(
      width: double.maxFinite,
      height: MediaQuery.of(context).size.height,
      color: Colors.white.withOpacity(0.5),
      child: Center(
        child: CircularProgressIndicator(
          strokeWidth: 5,
          backgroundColor: green,
          color: lightgreen,
        ),
      ),
    );
  }
}
