import 'package:flutter/material.dart';
import '../models/fitness.dart';

class EntryTile extends StatelessWidget {
  final Fitness entry;
  final VoidCallback? onDelete;

  const EntryTile({Key? key, required this.entry, this.onDelete}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: ListTile(
        title: Text(entry.date),
        subtitle: Text('Steps: ${entry.steps}  •  Workout: ${entry.workoutMinutes} min  •  Calories: ${entry.calories}'),
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
