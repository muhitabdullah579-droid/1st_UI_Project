import 'package:flutter/material.dart';

import '../Widget/task_card.dart';

class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});

  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          spacing: 30,
          children: [
            const SizedBox(),
            _buildTaskSummery(),
            ListView.separated(
              itemCount: 8,
              primary: false,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return TaskCard();
              },
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: 10);
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: _onTapAddNewTaskScreenButton,
      child: Icon(Icons.add,),),
    );
  }
  void _onTapAddNewTaskScreenButton() {
    Navigator.pushNamed(context, '/add_new_task');
  }
  Widget _buildTaskSummery() {
    return SizedBox(
      height: 60,
      child: ListView.builder(
        itemCount: 7,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Card(
            elevation: 0,
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Text('12', style: TextTheme.of(context).titleMedium),
                  Text('New', style: TextTheme.of(context).titleMedium),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

}


