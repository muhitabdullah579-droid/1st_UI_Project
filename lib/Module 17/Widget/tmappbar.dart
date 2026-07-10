import 'package:flutter/material.dart';

class TMAppBar extends StatelessWidget implements PreferredSizeWidget{
  const TMAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.green,
      title: Row(
        children: [
          CircleAvatar(),
          Column(
            children: [
              Text('Toji Zenin', style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
              Text('toji@gmail.com',style: TextStyle(fontSize: 20),
              )
            ],
          ),
        ],
      ),

    );
  }

  @override

  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
