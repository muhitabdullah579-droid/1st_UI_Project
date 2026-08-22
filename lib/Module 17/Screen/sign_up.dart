
import 'package:email_validator/email_validator.dart';
import 'package:first_ui_project/Module%2017/Data/Sevice/net_caller.dart';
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
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _firstnameController = TextEditingController();
  final TextEditingController _lastnameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  bool _signupinProgrs = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundImage(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Form(
                key: _formkey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                        'Join With Us',
                        style: Theme
                            .of(context)
                            .textTheme
                            .titleLarge
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                        controller: _emailController,
                        validator: (String? value) {
                          if (value
                              ?.trim()
                              .isEmpty ?? true) {
                            return 'Enter your Email';
                          }
                          if (EmailValidator.validate(value!)) {
                            return 'Enter a valid email';
                          }

                          return null;
                        },
                        decoration: InputDecoration(hintText: 'Email')),
                    const SizedBox(height: 20),
                    TextFormField(
                      decoration: InputDecoration(hintText: 'First'),),
                    const SizedBox(height: 20),
                    TextFormField(
                      decoration: InputDecoration(hintText: 'Last name'),),
                    const SizedBox(height: 20),
                    TextFormField(
                      decoration: InputDecoration(hintText: 'Mobile'),),
                    const SizedBox(height: 20),
                    TextFormField(
                      decoration: InputDecoration(hintText: 'Password'),),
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
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400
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
        ),
      ),
    );
  }

  void _onTapSignInButton() {
    Navigator.pushNamed(context, '/sign-in');
  }

  Future<void> _signup() async {
    _signupinProgrs = true;
    setState(() {

    });
    Map<String, dynamic> requestbody =  {
      "email": _emailController.text.trim(),
      "firstName": _firstnameController.text.trim(),
      "lastName": _lastnameController.text.trim(),
      "mobile": _mobileController.text.trim(),
      "password": _passController.text
     };
    //NetworkResponse response = await NetworkCaller.postrequest(
       // https: //task-manager-api.ostad.live/api/v1/Registration);
    //);
  }

}