import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/staff/profile.dart';
import 'package:shifty_app/Screens/staff/shift.dart';

import '../../components/alerts/exit.dart';
import '../../components/bottom_nav.dart';
import '../../state/navigation_utiliy.dart';
import 'home.dart';

class Navigation extends StatefulWidget {
  const Navigation({Key? key}) : super(key: key);

  @override
  State<Navigation> createState() => _NavigationState();
}

class _NavigationState extends State<Navigation> {
 
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        if (context.read<BasicUtilityProvider>().index ==
            0) {
          return showExitPopup(context);
        } else {
          Provider.of<BasicUtilityProvider>(context,
                  listen: false)
              .setRouteIndex(0);
          context
              .read<BasicUtilityProvider>()
              .setprofileindextoview(0);
          return Future(() => false);
        }
      },
      child: Stack(
        children: [
          Scaffold(
            body: IndexedStack(
              index: context
                  .watch<BasicUtilityProvider>()
                  .index,
              children: [
                const HomeScreen(),
                const ShiftScreen(),
                ProfileScreen(),
              ],
            ),
            bottomNavigationBar: const ButtomNavBar(),
          ),
          // const AppProgressIndicator(),
        ],
      ),
    );
  }
}
