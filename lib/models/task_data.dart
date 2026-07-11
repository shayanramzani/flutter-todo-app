import 'dart:collection';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'task.dart';


class TaskData extends ChangeNotifier {

  List<Task> _tasks = [];


  TaskData() {
    loadTasks();
  }


  UnmodifiableListView<Task> get tasks {
    return UnmodifiableListView(_tasks);
  }


  void addTask(
      String newTaskTitle,
      DateTime selectedDate,
      ) {

    final task = Task(
      name: newTaskTitle,
      taskDate: selectedDate,
    );

    _tasks.add(task);

    saveTasks();

    notifyListeners();
  }



  List<Task> tasksForDate(DateTime date) {

    return _tasks.where((task) {

      return task.taskDate.year == date.year &&
          task.taskDate.month == date.month &&
          task.taskDate.day == date.day;

    }).toList();

  }



  void toggleTask(Task task) {

    task.toggleDone();

    saveTasks();

    notifyListeners();
  }



  void deleteTask(Task task) {

    _tasks.remove(task);

    saveTasks();

    notifyListeners();
  }



  Future<void> saveTasks() async {

    final prefs = await SharedPreferences.getInstance();


    List<String> taskList = _tasks.map((task) {

      return jsonEncode({

        'name': task.name,

        'isDone': task.isDone,

        'date': task.taskDate.toIso8601String(),

      });

    }).toList();



    await prefs.setStringList(
      'tasks',
      taskList,
    );

  }





  Future<void> loadTasks() async {

    final prefs = await SharedPreferences.getInstance();


    final savedTasks =
    prefs.getStringList('tasks');



    if(savedTasks != null){

      _tasks = savedTasks.map((item){

        final data = jsonDecode(item);


        return Task(

          name: data['name'],

          isDone: data['isDone'],

          taskDate:
          DateTime.parse(data['date']),

        );

      }).toList();


      notifyListeners();

    }

  }


}