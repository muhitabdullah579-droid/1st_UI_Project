import 'package:first_ui_project/Module%2017/Screen/progress_screen.dart';
import 'package:flutter/material.dart';

import '../Widget/tmappbar.dart';
import 'cancel_screen.dart';
import 'completed_screen.dart';
import 'newtask_screen.dart';

class MainBottomNevScreen extends StatefulWidget {
  const MainBottomNevScreen({super.key});

  @override
  State<MainBottomNevScreen> createState() => _MainBottomNevScreenState();
}

class _MainBottomNevScreenState extends State<MainBottomNevScreen> {
  int _selectedIndex = 0;
  final List<Widget> _screen =[
    NewTaskScreen(),


  ];
  @override
  Widget build(BuildContext context,) {
    return Scaffold(
    appBar: TMAppBar(),
      body: _screen[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex:  _selectedIndex,
        onDestinationSelected: (int index){
          _selectedIndex = index;
          setState(() {});

        },
        destinations: [
          NavigationDestination(icon: Icon(Icons.new_label_outlined), label: 'New'),
          NavigationDestination(icon: Icon(Icons.more_time_sharp), label: 'Progress'),
          NavigationDestination(icon: Icon(Icons.cancel_outlined), label: 'Cancel'),
          NavigationDestination(icon: Icon(Icons.done), label: 'New'),



        ],
      ),
    );
  }
}
