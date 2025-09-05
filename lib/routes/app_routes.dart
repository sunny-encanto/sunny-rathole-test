import 'package:flutter/cupertino.dart';

class AppRoutes {
  static const String splashScreen = '/splash_screen';


  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // User Screens
      // case splashScreen:
      //   return CupertinoPageRoute(
      //       builder: (context) => BlocProvider(
      //             create: (context) => SplashBloc()..add(SplashStarted()),
      //             child: const SplashScreen(),
      //           ));
      // case introScreen:
      //   return CupertinoPageRoute(builder: (context) => const IntroScreen());
      //
      default:
        return null;
    }
  }
}
