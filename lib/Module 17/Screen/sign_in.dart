import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../Widget/background_image.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  static const String name = '/sign-in';

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundImage(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Get Start With',
                  style: Theme
                      .of(context)
                      .textTheme
                      .titleLarge,
                ),
                const SizedBox(height: 20,),
                TextFormField(
                    decoration: InputDecoration(hintText: 'Email')
                ),
                const SizedBox(height: 20,),
                TextFormField(
                  decoration: InputDecoration(hintText: 'Password'),
                ),
                const SizedBox(height: 20,),
                FilledButton(

                  onPressed: _onTapMainBottomNevScreenButton,
                  child: Icon(Icons.arrow_circle_right_outlined),
                ),
                const SizedBox(height: 20,),
                Center(
                  child: Column(
                    children: [
                      TextButton(
                        onPressed: _onTapForgotPasswordButton,
                        child: Text('Forget Password?'),
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'Donot have an account?',
                          style: TextStyle(
                              color: Colors.black, fontWeight: FontWeight.w400
                          ),
                          children: [TextSpan(text: 'Sign up',
                              style: TextStyle(color: Colors.green),
                              recognizer: TapGestureRecognizer()
                                ..onTap = _onTapSignupButton
                          )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
  void _onTapMainBottomNevScreenButton() {
    Navigator.pushNamed(context, '/main_bottom_nev_screen');
  }
  void _onTapSignupButton() {
    Navigator.pushNamed(context, '/sign-up');
  }
  void _onTapForgotPasswordButton() {
    Navigator.pushNamed(context, '/forgot-password');
  }
}


