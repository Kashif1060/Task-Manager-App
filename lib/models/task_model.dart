class Task {
  String title;
  String description;
  DateTime? date;
  bool isCompleted;
  bool isFavorite;

  Task({
    required this.title,
    this.description = '',
    this.date,
    this.isCompleted = false,
    this.isFavorite = false,
  });
}
