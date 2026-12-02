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
    if (_nameController.text.isEmpty)
    {
      setState(() {
        errorMessage = "Name cannot be empty.";
      });
    }
    else
    {
      setState(() {
        errorMessage = null;
      });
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
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: 250,
      child: Column(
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
          Padding(
            padding: EdgeInsets.all(10),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                foregroundColor: Theme.of(context).colorScheme.primary,
              ),
              onPressed: _addTask,
              child: Icon(Icons.add)
            ),
          ),
        ],
      ),
    );
  }
}