import 'package:flutter/material.dart';

import '../Widget/tmappbar.dart';

class AddNewTaskScreen extends StatefulWidget {
  const AddNewTaskScreen({super.key});

  @override
  State<AddNewTaskScreen> createState() => _AddNewTaskScreenState();
}

class _AddNewTaskScreenState extends State<AddNewTaskScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TMAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text('Add New Task', style: TextTheme.of(context).titleLarge),
            const SizedBox(height: 10,),

            TextFormField(
              decoration: InputDecoration(
                hintText: 'Title'
              ),
            ),
            const SizedBox(height: 10,),
            TextFormField(
              maxLines: 6,
              decoration: InputDecoration(
                  hintText: 'Description'
              ),
            ),
            const SizedBox(height: 10,),
            FilledButton(onPressed: (){}, child: Icon(Icons.arrow_circle_right_outlined))




          ],
        ),
      ),
    );
  }
}
