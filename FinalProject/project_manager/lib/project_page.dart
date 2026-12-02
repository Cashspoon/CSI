import 'package:flutter/material.dart';
import 'package:project_manager/task_list.dart';
import 'package:project_manager/task_stream.dart';

class ProjectPage extends StatefulWidget
{
  const ProjectPage({super.key, required this.projectid});
  final String projectid;

  @override
  State<StatefulWidget> createState() => ProjectPageState();
}

class ProjectPageState extends State<ProjectPage>
{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: null, //Replace with something if I want to gain manual control of drawer
        // title: ElevatedButton(
        //   onPressed: () {
        //     Navigator.of(context).pop();
        //   },
        //   child: Text("Back")
        // )
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: TaskStream(projectid: widget.projectid),
        )
      )
    );
  }
}

// drawer: Drawer(
//   child: Column(
//     children: [
//       TextField(
//         decoration: InputDecoration(
//           hintText: "Task Name",
//         ),
//       ),
//       TextField(
//         decoration: InputDecoration(
//           hintText: "Task Description",
//         ),
//       ),
//       ElevatedButton(onPressed: addTask, child: Icon(Icons.add)),
//     ],
//   )
// ),