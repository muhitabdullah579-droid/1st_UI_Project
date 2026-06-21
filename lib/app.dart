import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'Module 17/Screan/splash_screan.dart';


class MyUIApp extends StatelessWidget {
 MyUIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        builder: (_ , child) {
          return MaterialApp(
            title: 'Arise Schedule',
            home: Splash_screan(),

          );
        }
    );
  }
}


