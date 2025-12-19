import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Route createRoute({required Widget page}) {
  return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 500),
      reverseTransitionDuration:
          const Duration(milliseconds: 500),
      transitionsBuilder:
          (context, animation, secondaryAnimation, child) {
        const begin = Offset(3.0, 0.0);
        const end = Offset.zero;
        // final tween = Tween(begin: begin, end: end);

        // adding a curve
        var curve = Curves.decelerate;
        var curveTween = CurveTween(curve: curve);
        // Combining the two tweens
        var tween =
            Tween(begin: begin, end: end).chain(curveTween);
        final offsetAnimation = animation.drive(tween);

        return SlideTransition(
          position: offsetAnimation,
          child: child,
        );
      },
      pageBuilder:
          ((context, animation, secondaryAnimation) =>
              page));
}
