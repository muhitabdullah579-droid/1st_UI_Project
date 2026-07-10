import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../Widget/background_image.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  static const String name = '/sign-up';

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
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
                    'Join With Us',
                    style:Theme.of(context).textTheme.titleLarge
                ),
                const SizedBox(height: 20),
                TextFormField(decoration: InputDecoration(hintText: 'Email')),
                const SizedBox(height: 20),
                TextFormField(decoration: InputDecoration(hintText: 'First'),),
                const SizedBox(height: 20),
                TextFormField(decoration: InputDecoration(hintText: 'Last name'),),
                const SizedBox(height: 20),
                TextFormField(decoration: InputDecoration(hintText: 'Mobile'),),
                const SizedBox(height: 20),
                TextFormField(decoration: InputDecoration(hintText: 'Password'),),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () {},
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
                              color: Colors.black, fontWeight: FontWeight.w400
                          ),
                          children: [TextSpan(text: 'Sign In',
                              style: TextStyle(color: Colors.green),
                              recognizer: TapGestureRecognizer()
                                ..onTap = _onTapSignInButton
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
  void _onTapSignInButton() {
    Navigator.pushNamed(context, '/sign-in');
  }

}
