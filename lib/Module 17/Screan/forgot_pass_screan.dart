import 'package:flutter/material.dart';
import '../Widget/background_image.dart';

class Forgot_Pssword_Email extends StatefulWidget {
  const Forgot_Pssword_Email({super.key});

  static const String name = '/forgot-password/email-verify';

  @override
  State<Forgot_Pssword_Email> createState() => _Forgot_Pssword_EmailState();
}

class _Forgot_Pssword_EmailState extends State<Forgot_Pssword_Email> {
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
                const SizedBox(height: 20),
                TextFormField(decoration: InputDecoration(hintText: 'Email')),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () {},
                  child: Icon(Icons.arrow_circle_right_outlined),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
