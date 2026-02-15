import 'package:flutter/material.dart';
import '../models/task_model.dart';

class DetailScreen extends StatelessWidget {
  final Task task;
  const DetailScreen({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task Details")),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 6,
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(task.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                if (task.description.isNotEmpty)
                  Text("Description: ${task.description}", style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 10),
                if (task.date != null)
                  Text("Date: ${task.date!.toLocal()}".split(' ')[0], style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 20),
                Row(
                  children: [
                    const Text("Completed: ", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                    Icon(task.isCompleted ? Icons.check_circle : Icons.pending_actions,
                        color: task.isCompleted ? Colors.green : Colors.orange),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
