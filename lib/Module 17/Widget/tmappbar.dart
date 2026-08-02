import 'package:flutter/material.dart';

class TMAppBar extends StatelessWidget implements PreferredSizeWidget {
  const TMAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.green,
      title: GestureDetector(
        onTap: () {
          _onTapUpdateProfile(context);
        },
        child: Row(
          children: [
            CircleAvatar(),
            Column(
              children: [
                Text(
                  'Toji Zenin',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                Text('toji@gmail.com', style: TextStyle(fontSize: 20)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _onTapUpdateProfile(BuildContext context) {
    Navigator.pushNamed(context, '/update_profiles');
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
