import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../Widget/background_image.dart';
import 'dart:async';
import 'package:flutter/material.dart';


class PinVerification extends StatefulWidget {
  const PinVerification({super.key});



  @override
  State<PinVerification> createState() => _PinVerificationState();
}

class _PinVerificationState extends State<PinVerification> {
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
                  'Pin Varification',
                  style: Theme
                      .of(context)
                      .textTheme
                      .titleLarge,
                ),

                Text(
                  'A 6 digit varification OTP will sent to your email address',
                  style: Theme.of(context).textTheme.labelMedium,
                ),

                PinCodeTextField(
                  appContext: context,
                  length: 6,
                  obscureText: false,
                  animationType: AnimationType.fade,
                  keyboardType: TextInputType.number,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(5),
                    fieldHeight: 50,
                    fieldWidth: 40,
                    activeFillColor: Colors.white,
                    inactiveFillColor: Colors.white,
                    selectedFillColor: Colors.white
                  ),
                  animationDuration: const Duration(milliseconds: 300),
                  enableActiveFill: true,
                  onCompleted: (v) {
                    print("Completed");
                  },
                  onChanged: (value) {
                    print(value);
                    setState(() {
                      var currentText = value;
                    });
                  },
                  beforeTextPaste: (text) {
                    print("Allowing to paste $text");
                    return true;
                  },
                ),




                const SizedBox(height: 20,),
                FilledButton(

                  onPressed: _onTapResetPasswordButton,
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
  void _onTapResetPasswordButton() {
    Navigator.pushNamed(context, '/set-pass');
  }
}





