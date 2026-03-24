class Task {
  String title;
  bool isDone;

  Task({required this.title, this.isDone = false});
}

enum Filter { all, active, completed }