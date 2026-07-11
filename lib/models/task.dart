class Task {
  final String name;
  bool isDone;
  final DateTime taskDate;

  Task({
    required this.name,
    required this.taskDate,
    this.isDone = false,
  });

  void toggleDone() {
    isDone = !isDone;
  }
}