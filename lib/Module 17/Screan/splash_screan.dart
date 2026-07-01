import 'package:first_ui_project/Module%2017/Screan/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../Utils/assets_paths.dart';
import '../Widget/background_image.dart';

class Splash_screen extends StatefulWidget {
  const Splash_screen({super.key});

  static const String name ='/splash-screen';

  @override
  State<Splash_screen> createState() => _Splash_screenState();
}

class _Splash_screenState extends State<Splash_screen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _movetoNextScrean();
  }

  Future<void> _movetoNextScrean() async {
    await Future.delayed(Duration(seconds: 2));
    Navigator.pushReplacementNamed(
      context, '/sign-in'
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundImage(
        child: Center(child: SvgPicture.asset(Assetpaths.logosvg, width: 120)),
      ),
    );
  }
}