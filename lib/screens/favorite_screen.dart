import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/app_provider.dart';
import 'details_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final favoriteTasks = provider.tasks.where((task) => task.isFavorite).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Tasks"),
        backgroundColor: const Color(0xff5E60CE),
      ),
      body: favoriteTasks.isEmpty
          ? const Center(child: Text("No favorite tasks yet!"))
          : ListView.builder(
        itemCount: favoriteTasks.length,
        itemBuilder: (context, index) {
          final task = favoriteTasks[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              title: Text(task.title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                  )),
              subtitle: task.description.isNotEmpty ? Text(task.description) : null,
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  int originalIndex = provider.tasks.indexOf(task);
                  provider.deleteTask(originalIndex);
                },
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DetailScreen(task: task)),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
