import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todoey_flutter/models/task_data.dart';
import 'package:todoey_flutter/screens/add_task_screen.dart';
import 'package:todoey_flutter/services/date_service.dart';
import 'package:todoey_flutter/widgets/tasks_list.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  int selectedDay = 0;

  String get pageTitle {
    switch (selectedDay) {
      case -1:
        return 'Yesterdid';
      case 1:
        return 'Tomorrowill';
      default:
        return 'Todoey';
    }
  }

  DateTime get currentDate {
    return DateTime.now().add(Duration(days: selectedDay));
  }

  @override
  Widget build(BuildContext context) {
    final tasks =
    Provider.of<TaskData>(context).tasksForDate(currentDate);

    return Scaffold(
      backgroundColor: Colors.lightBlueAccent,
      bottomNavigationBar: Container(
        height: 20,
        color: Colors.white,
      ),
      floatingActionButton: Theme(
        data: Theme.of(context).copyWith(
          floatingActionButtonTheme:
          const FloatingActionButtonThemeData(
            shape: CircleBorder(),
          ),
        ),
        child: FloatingActionButton(
          backgroundColor: Colors.lightBlueAccent,
          child: const Icon(
            Icons.add,
            color: Colors.white,
          ),
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (context) => AddTaskScreen(
                selectedDate: currentDate,
              ),
            );
          },
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                40,
                50,
                20,
                20,
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            shape:
                            const RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.vertical(
                                top: Radius.circular(25),
                              ),
                            ),
                            builder: (context) {
                              return SizedBox(
                                height: 180,
                                child: Center(
                                  child: Text(
                                    DateService.toShamsi(
                                        currentDate),
                                    style:
                                    const TextStyle(
                                      fontSize: 32,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        child: const CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 50,
                          child: Icon(
                            Icons.list,
                            color:
                            Colors.lightBlueAccent,
                            size: 50,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onHorizontalDragEnd: (details) {
                      setState(() {
                        if (details.primaryVelocity! <
                            0 &&
                            selectedDay < 1) {
                          selectedDay++;
                        }

                        if (details.primaryVelocity! >
                            0 &&
                            selectedDay > -1) {
                          selectedDay--;
                        }
                      });
                    },
                    child: AnimatedSwitcher(
                      duration: const Duration(
                        milliseconds: 300,
                      ),
                      transitionBuilder:
                          (child, animation) {
                        return SlideTransition(
                          position:
                          Tween<Offset>(
                            begin: const Offset(
                                0.3, 0),
                            end: Offset.zero,
                          ).animate(animation),
                          child: FadeTransition(
                            opacity: animation,
                            child: child,
                          ),
                        );
                      },
                      child: Text(
                        pageTitle,
                        key: ValueKey(pageTitle),
                        style:
                        const TextStyle(
                          fontSize: 45,
                          color: Colors.white,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Text(
                    '${tasks.length} Tasks',
                    style: const TextStyle(
                      fontWeight:
                      FontWeight.w400,
                      color: Colors.white,
                      fontSize: 25,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration:
                const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.only(
                    topLeft:
                    Radius.circular(20),
                    topRight:
                    Radius.circular(20),
                  ),
                ),
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 30,
                  ),
                  child: TaskList(
                    tasks: tasks,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}