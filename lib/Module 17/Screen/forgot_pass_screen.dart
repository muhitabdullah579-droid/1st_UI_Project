import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../Widget/background_image.dart';

class Forgot_Password_Screen extends StatefulWidget {
  const Forgot_Password_Screen({super.key});

  @override
  State<Forgot_Password_Screen> createState() => _Forgot_Password_ScreenState();
}

class _Forgot_Password_ScreenState extends State<Forgot_Password_Screen> {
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
                  'Your Email Address',
                  style: Theme.of(context).textTheme.titleLarge,
                ),

                Text(
                  'A 6 digit varification OTP will sent to your email address',
                  style: Theme.of(context).textTheme.labelMedium,
                ),

                const SizedBox(height: 20),
                TextFormField(decoration: InputDecoration(hintText: 'Email')),


                const SizedBox(height: 20),
                FilledButton(
                  onPressed: _onTapPinVarificationButton,
                  child: Icon(Icons.arrow_circle_right_outlined),
                ),


                const SizedBox(height: 20),
                Center(
                  child: Column(
                    children: [
                      RichText(
                        text: TextSpan(
                          text: 'Have an account?',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                          children: [
                            TextSpan(
                              text: 'Sign In',
                              style: TextStyle(color: Colors.green),
                              recognizer: TapGestureRecognizer()
                                ..onTap = _onTapSignInButton,
                            ),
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

  void _onTapSignInButton() {
    Navigator.pushNamed(context, '/sign-in');
  }

  void _onTapPinVarificationButton() {
    Navigator.pushNamed(context, '/pin-verify');
  }
}
