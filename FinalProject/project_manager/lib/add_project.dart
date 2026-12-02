import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddProject extends StatefulWidget {
  const AddProject({super.key, required this.uid});
  final String uid;

  @override
  State<StatefulWidget> createState() => AddProjectState();
}

class AddProjectState extends State<AddProject> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  String? errorMessage;

  void _addProject() async
  {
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
      FirebaseFirestore.instance.collection('projects').add({
        'name': _nameController.text,
        'desc': _descController.text,
        'owner': widget.uid,
        'users': [widget.uid],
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
              labelText: "Project Name",
              errorText: errorMessage,
            ),
          ),
          TextField(
            controller: _descController,
            decoration: InputDecoration(
              labelText: "Project Description"
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                foregroundColor: Theme.of(context).colorScheme.primary,
              ),
              onPressed: _addProject,
              child: Icon(Icons.add)
            ),
          ),
        ],
      ),
    );
  }
}