import 'package:demo/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app/theme/theme_helper.dart';
import 'core/utils/pref_utils.dart';
import 'core/utils/size_utils.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefUtils.init();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder:
          (
            BuildContext context,
            Orientation orientation,
            DeviceType deviceType,
          ) {
            return MaterialApp(
              theme: theme,
              debugShowCheckedModeBanner: false,
              title: "Demo",
              initialRoute: AppRoutes.splashScreen,
              onGenerateRoute: AppRoutes.onGenerateRoute,
            );
          },
    );
  }
}
