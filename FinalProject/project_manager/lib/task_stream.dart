import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:project_manager/add_task.dart';
import 'package:project_manager/task.dart';
import 'package:project_manager/task_list.dart';

class TaskStream extends StatefulWidget {
  const TaskStream({super.key, required this.projectid});
  final String projectid;

  @override
  State<StatefulWidget> createState() => TaskStreamState();
}

class TaskStreamState extends State<TaskStream> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder( //Project list
      stream: FirebaseFirestore.instance
      .collection("projects")
      .doc(widget.projectid)
      .collection("tasks")
      .snapshots(), 
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.hasData && asyncSnapshot.data != null) {
          return Column(
            children: [
              Text(
                "To-Do",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TaskList(
                tasks: asyncSnapshot.data!.docs.map(
                  (doc) => Task(
                    projectid: widget.projectid,
                    taskid: doc.id,
                    name: doc['name'] ?? 'No Name',
                    desc: doc['desc'] ?? 'No Description',
                  )
                ).toList(), 
                uid: widget.projectid
              ),
              AddTask(projectid: widget.projectid),
              Image.asset("images/manSquare.jpg"),
            ]
          );
        }
        return Text(
          "No tasks found.",
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary
          ),
        );
      }
    );
  }
}