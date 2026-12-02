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
          (task) => ListTile(
            key: ValueKey(task.taskid),
            title: Text(task.name),
            subtitle: Text(task.desc),
            trailing: Column(
              children: [
                ElevatedButton(
                  onPressed: () {
                    FirebaseFirestore.instance
                      .collection('projects')
                      .doc(task.projectid)
                      .collection('tasks')
                      .doc(task.taskid)
                      .delete();
                  },
                  child: Icon(Icons.delete)
                ),
              ],
            )
          )
        ),
      ],
    );
  }
}