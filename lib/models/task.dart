enum Importance {low, medium, high}

class Task{
  const Task({required this.title, required this.importance, required this.isDone, required this.details,});
  final String title;
  final bool isDone;
  final Importance importance;
  final String? details;
}