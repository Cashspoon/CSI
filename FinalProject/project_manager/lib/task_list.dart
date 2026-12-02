import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:project_manager/task.dart';

class TaskList extends StatelessWidget {
  const TaskList({super.key, required this.tasks, required this.uid});
  final List<Task> tasks;
  final String uid;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...tasks.map(
          (task) => Card(
            child: Padding(padding: EdgeInsetsGeometry.fromLTRB(8, 8, 8, 8),
              child: Column(
                mainAxisAlignment: .start,
                children: [
                  Text(task.name),
                  Text(task.desc),
                  // Row(
                  //   mainAxisAlignment: .center,
                  //   spacing: 5,
                  //   children: tags ?? [],
                  // ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                      foregroundColor: Theme.of(context).colorScheme.primary,
                    ),
                    onPressed: () {
                      FirebaseFirestore.instance
                        .collection('projects')
                        .doc(task.projectid)
                        .collection('tasks')
                        .doc(task.taskid)
                        .delete();
                  },
                  child: Icon(Icons.delete))
                ],
              ),
            )
          )
        ),
      ],
    );
  }
}