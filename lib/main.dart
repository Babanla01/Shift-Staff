import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:provider/provider.dart';
import 'package:shifty_app/Screens/onboarding/continue_with_mail.dart';
import 'package:shifty_app/state/authentication_model.dart';
import 'package:shifty_app/state/navigation_utiliy.dart';
import 'package:shifty_app/state/shift_model.dart';
import 'package:shifty_app/utils/colors.dart';
import 'package:shifty_app/utils/constant_helper.dart';

import 'Screens/staff/landing.dart';
import 'utils/storage_util.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageUtil.getInstance();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarBrightness: Brightness.light,
    // systemNavigationBarColor: green, // navigation bar color
    statusBarColor: green, // status bar color
  ));
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp])
      .then((_) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    String token = StorageUtil.getString(key: 'token');
    print(token);
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: green,
        statusBarIconBrightness: Brightness.light,
      ),
    );
    return NotificationListener<OverscrollIndicatorNotification>(
      onNotification: (overscroll) {
        overscroll.disallowIndicator();
        return true;
      },
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(
              create: (context) => AuthenticationViewModel()),
          ChangeNotifierProvider(create: (context) => ShiftModel()),
          ChangeNotifierProvider(create: (context) => BasicUtilityProvider()),
        ],
        child: ScreenUtilInit(
          designSize: designSize,
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return GetMaterialApp(
              routes: {
                'login': (context) => const ContinueWithEmailScreen(),
              },
              debugShowCheckedModeBanner: false,
              title: 'Shifty App',
              theme: ThemeData(
                scaffoldBackgroundColor: white,
                primaryColor: green,
                primarySwatch: Colors.green,

                //   appBarTheme: AppBarTheme(
                //     systemOverlayStyle: SystemUiOverlayStyle(
                //       // statusBarBrightness: Brightness.dark,
                //       statusBarIconBrightness:
                //           Brightness.dark,
                //       // systemStatusBarContrastEnforced: true,
                //       statusBarColor: green,
                //     ),
                //   ),
              ),
              home: child,
              // onGenerateRoute: RouteManager.generateroute,
            );
          },
          // child: const HomeScreen()
          child: token.isNotEmpty
              ? const Navigation()
              : const ContinueWithEmailScreen(),
        ),
      ),
    );
  }
}
