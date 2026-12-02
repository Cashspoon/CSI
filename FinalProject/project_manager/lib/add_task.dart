import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddTask extends StatefulWidget {
  const AddTask({super.key, required this.projectid});
  final String projectid;

  @override
  State<StatefulWidget> createState() => AddTaskState();
}

class AddTaskState extends State<AddTask> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  String? errorMessage;

  void _addTask() async {
    if (_nameController.text == '')
    {
      errorMessage = "Name cannot be empty.";
      return;
    }

    errorMessage = '';
    FirebaseFirestore.instance
      .collection('projects')
      .doc(widget.projectid)
      .collection('tasks')
      .add({
        'name': _nameController.text,
        'desc': _descController.text,
      });

    _nameController.clear();
    _descController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _nameController,
          decoration: InputDecoration(
            labelText: "Task Name",
            errorText: errorMessage,
          ),
        ),
        TextField(
          controller: _descController,
          decoration: InputDecoration(
            labelText: "Task Description",
          ),
        ),
        ElevatedButton(
          onPressed: _addTask,
          child: Icon(Icons.add)
        ),
      ],
    );
  }
}