import 'package:flutter/material.dart';
import 'package:project_manager/task.dart';
import 'package:project_manager/tag.dart';

class TaskList extends StatefulWidget
{
  final Function() updateCallback;
  const TaskList({super.key, required this.updateCallback});

  @override
  State<TaskList> createState() => _TaskListState(updateCallback);
}

class _TaskListState extends State<TaskList>
{
  final Function() updateCallback;
  _TaskListState(this.updateCallback);
  List<Task> _tasks = [];

  void addTask()
  {
    setState(() {
      updateCallback();
    });
  }

  void removeTask(Task taskToRemove)
  {
    setState(() {
      if (!_tasks.contains(taskToRemove))
      {
        print("Attempted to remove task that does not exist.");
        return;
      }
      print("Deleting: ${taskToRemove.name}");
      _tasks.remove(taskToRemove);
      if (_tasks.contains(taskToRemove))
      {
        print("Failed to remove.");
      }
      else
      {
        print("Successfully removed.");
      }
      updateCallback();
    });
  }

  void populateTasks()
  {
    _tasks = [
      Task(
          name: Text("Do stuff"),
          description: Text("You need to do stuff"),
          deleteFunc: removeTask,
          tags: [
            Tag(
              color: Color.fromARGB(255, 218, 9, 9),
              text: Text("Red Tag"),
            ),
            Tag(
              color: Color.fromARGB(255, 250, 250, 8),
              text: Text("Yellow Tag"),
            ),
          ],
        ),
        Task(
          name: Text("Do MORE stuff"),
          deleteFunc: removeTask,
          tags: [
            Tag(
              color: Color.fromARGB(255, 218, 9, 9),
              text: Text("Red Fish"),
            ),
            Tag(
              color: Color.fromARGB(255, 250, 250, 8),
              text: Text("Two Fish"),
            ),
          ],
        ),
        Task(name: Text("Do some stuff"),
          deleteFunc: removeTask,
          description: Text("You need to do stuff"),
          tags: [
            Tag(
              color: Color.fromARGB(255, 9, 218, 12),
              text: Text("Green Fish"),
            ),
          ],),
        Task( name: Text("Sleep"), deleteFunc: removeTask,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    print("Building task list.");
    if (_tasks.isEmpty) 
    {
      print("Tasks are empty! Populating...");
      populateTasks();
    }
    return ListView(
      children: _tasks
    );
  }
}