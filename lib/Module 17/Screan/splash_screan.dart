import 'package:first_ui_project/Module%2017/Screan/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../Utils/assets_paths.dart';

class Splash_screan extends StatefulWidget {
  const Splash_screan({super.key});

  @override
  State<Splash_screan> createState() => _Splash_screanState();
}

class _Splash_screanState extends State<Splash_screan> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _movetonextscrean();
  }

  Future<void> _movetonextscrean() async{
    await Future.delayed(Duration(seconds: 2));
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignIn() ));
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Stack(children: [

        Center(
          child: SvgPicture.asset(
              Assetpaths.logosvg,
            width: 120,
          ),
        ),

      ]
      ),
    );
  }
}
