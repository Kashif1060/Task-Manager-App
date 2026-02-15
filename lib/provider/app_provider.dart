import 'package:flutter/material.dart';
import '../models/task_model.dart';

class AppProvider extends ChangeNotifier {
  List<Task> tasks = [
    Task(title: "Buy Groceries"),
    Task(title: "Walk the Dog"),
    Task(title: "Complete Homework"),
  ];

  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void addTask(Task task) {
    tasks.add(task);
    notifyListeners();
  }

  void toggleTaskCompletion(int index) {
    tasks[index].isCompleted = !tasks[index].isCompleted;
    notifyListeners();
  }

  void toggleFavorite(int index) {
    tasks[index].isFavorite = !tasks[index].isFavorite;
    notifyListeners();
  }

  void deleteTask(int index) {
    tasks.removeAt(index);
    notifyListeners();
  }

  int get totalTasks => tasks.length;
  int get completedTasks => tasks.where((t) => t.isCompleted).length;
  int get remainingTasks => tasks.where((t) => !t.isCompleted).length;
}
