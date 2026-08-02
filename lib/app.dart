import 'package:first_ui_project/Module%2017/Screen/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'Module 17/Screen/add_newtask_screen.dart';
import 'Module 17/Screen/forgot_pass_screen.dart';
import 'Module 17/Screen/main_bottom_nev_screen.dart';
import 'Module 17/Screen/pin_verification_screen.dart';
import 'Module 17/Screen/reset_password_screen.dart';
import 'Module 17/Screen/sign_up.dart';
import 'Module 17/Screen/splash_screan.dart';
import 'Module 17/Screen/update_profile.dart';

class MyUIApp extends StatelessWidget {
  MyUIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      builder: (_, child) {
        return MaterialApp(
          theme: ThemeData(
            colorSchemeSeed: Color(0xFF2196F3),
            //Color(0xFF)


            inputDecorationTheme: InputDecorationTheme(
              fillColor: Colors.white,
              filled: true,
              contentPadding: EdgeInsetsGeometry.symmetric(horizontal: 20),

              hintStyle: TextStyle(fontSize: 20),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.greenAccent),
                borderRadius: BorderRadius.circular(5),
              ),

              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.greenAccent),
                borderRadius: BorderRadius.circular(5),
              ),
              disabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.greenAccent),
                borderRadius: BorderRadius.circular(5),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.greenAccent),
                borderRadius: BorderRadius.circular(5),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.greenAccent),
                borderRadius: BorderRadius.circular(5),
              ),
            ),


            filledButtonTheme: FilledButtonThemeData(
              style: FilledButton.styleFrom(
                fixedSize: Size.fromWidth(double.maxFinite),
                padding: EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(0),
                ),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
            ),


            textTheme: TextTheme(
              titleLarge: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              labelMedium: TextStyle(fontSize: 12, color: Colors.grey)
            )

          ),
          title: 'Arise Schedule',
          routes: <String, WidgetBuilder>{
            '/': (_) => Splash_screen(),
            '/sign-in': (_) => SignIn(),
            '/sign-up': (_) => Signup(),
            '/forgot-password': (_) => Forgot_Password_Screen(),
            '/pin-verify': (_) => PinVerification(),
            '/set-pass': (_) => ResetPassword(),
            '/main_bottom_nev_screen': (_) => MainBottomNevScreen(),
            '/add_new_task': (_) => AddNewTaskScreen(),
            '/update_profiles': (_) => UpdateProfile(),


          },
          initialRoute: '/',
        );
      },
    );
  }
}
