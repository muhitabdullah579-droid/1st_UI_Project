import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../Widget/background_image.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});



  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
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
                  'Set Password',
                  style: Theme
                      .of(context)
                      .textTheme
                      .titleLarge,
                ),
                const SizedBox(height: 20,),
                Text(
                  'Minimum length of password should be more than 8 letters',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                const SizedBox(height: 20,),
                TextFormField(
                    decoration: InputDecoration(hintText: 'Enter new password')
                ),
                const SizedBox(height: 20,),
                TextFormField(
                  decoration: InputDecoration(hintText: 'Confirm Password'),
                ),
                const SizedBox(height: 20,),
                FilledButton(

                  onPressed: (){},
                  child: Icon(Icons.arrow_circle_right_outlined),
                ),
                const SizedBox(height: 20,),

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


