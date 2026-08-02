import 'package:flutter/material.dart';

import '../Widget/background_image.dart';
import '../Widget/photo_picker.dart';

class UpdateProfile extends StatefulWidget {
  const UpdateProfile({super.key});

  @override
  State<UpdateProfile> createState() => _UpdateProfileState();
}

class _UpdateProfileState extends State<UpdateProfile> {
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
                    'Update Your Profile',
                    style:Theme.of(context).textTheme.titleLarge
                ),
                const SizedBox(height: 20),
                photo_picker(),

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

              ],
            ),
          ),
        ),
      ),
    );
  }
}

