import 'package:flutter/material.dart';
import 'package:shifty_app/components/custombtn.dart';

Future<bool> showExitPopup(BuildContext context) async {
  return await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text(
          'Quit',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        content: const Text(
          'Are you sure you want to exit the application ?',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 20,
          ),
        ),
        actions: [
          GreenSubButton(
            pressedFunction: () {
              Navigator.of(context).pop(false);
            },
            text: 'No',
          ),
          const SizedBox(
            height: 20,
          ),
          GreenSubButton(
            pressedFunction: () {
              Navigator.of(context).pop(true);
            },
            text: 'Yes',
          ),
        ],
      );
    },
  );
}
