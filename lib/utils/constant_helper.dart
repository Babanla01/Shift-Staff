import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shifty_app/utils/colors.dart';

Size designSize = const Size(428, 982);
EdgeInsets universalPadding = const EdgeInsets.only(left: 20, right: 20);
const String svgPath = 'assets/svgicon/';
const baseUrl = 'https://shift-api.brackins.net/';


void showSnack(String message, BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: green,
    ),
  );
}

void showErrorSnack(String message, BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: Color(0xFFff3333),
    ),
  );
}

List<String> _months = [
  'Jan',
  'Feb',
  'March',
  'April',
  'May',
  'June',
  'July',
  'Aug',
  'Sept',
  'Oct',
  'Nov',
  'Dec'
];

String dateTimeGetter(DateTime? dateTime) {
  String formattedDay = DateFormat('dd').format(dateTime!);
  String formattedMonth = DateFormat('MM').format(dateTime);
  String formattedYear = DateFormat('yy').format(dateTime);
  String formattedTime = DateFormat('hh:mm a').format(dateTime);
  return '$formattedDay  ${_months[int.parse(formattedMonth) - 1]} $formattedYear ';
}

String capitalizeFirst(String s) {
  String f = s[0].toUpperCase();
  String l = s.replaceAll(s[0], f);
  return l;
}

List printDuration(Duration duration) {
  String twoDigits(int n) => n.toString().padLeft(2, "0");
  String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
  String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
  return [twoDigits(duration.inHours), twoDigitMinutes, twoDigitSeconds];
}

List subtractDuration(Duration? d) {
  var seconds = d!.inSeconds;
  final days = seconds ~/ Duration.secondsPerDay;
  seconds -= days * Duration.secondsPerDay;
  final hours = seconds ~/ Duration.secondsPerHour;
  seconds -= hours * Duration.secondsPerHour;
  final minutes = seconds ~/ Duration.secondsPerMinute;
  seconds -= minutes * Duration.secondsPerMinute;
  return [days, hours, minutes, seconds];
}
