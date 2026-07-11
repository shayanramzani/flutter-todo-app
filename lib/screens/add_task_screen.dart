import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todoey_flutter/models/task_data.dart';
class AddTaskScreen extends StatelessWidget {
  final DateTime selectedDate;

  AddTaskScreen({
    super.key,
    required this.selectedDate,
  });

  String newTaskTitle = '';

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 30),
          const Text(
            'Add Task',
            style: TextStyle(
              color: Colors.lightBlueAccent,
              fontSize: 40,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(
            width: 300,
            child: TextField(
              textAlign: TextAlign.center,
              cursorColor: Colors.lightBlueAccent,
              onChanged: (value) {
                newTaskTitle = value;
              },
              decoration: const InputDecoration(
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide:
                  BorderSide(color: Colors.lightBlueAccent),
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.lightBlueAccent,
              fixedSize: const Size(200, 50),
            ),
            onPressed: () {
              Provider.of<TaskData>(
                context,
                listen: false,
              ).addTask(
                newTaskTitle,
                selectedDate,
              );

              Navigator.pop(context);
            },
            child: const Text(
              'Add',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}