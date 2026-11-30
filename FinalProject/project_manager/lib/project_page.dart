import 'package:flutter/material.dart';
import 'package:project_manager/task_list.dart';

class ProjectPage extends StatefulWidget
{
  const ProjectPage({super.key});

  @override
  State<StatefulWidget> createState() => ProjectPageState();
}

class ProjectPageState extends State<ProjectPage>
{
  TaskList? projectTasks;
  bool isSetup = false;
  void taskUpdate()
  {
    setState(() {
      
    });
  }

  void addTask()
  {
    //projectTasks?._tasks.add();
  }

  void setup()
  {
    isSetup = true;
    projectTasks = TaskList(updateCallback: taskUpdate);
  }

  @override
  Widget build(BuildContext context) {
    if (!isSetup)
    {
      setup();
    }
    return Scaffold(
      appBar: AppBar(
        leading: null, //Replace with something if I want to gain manual control of drawer
        title: ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text("Back")
        )
      ),
      drawer: Drawer(
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Task Name",
              ),
            ),
            TextField(
              decoration: InputDecoration(
                hintText: "Task Description",
              ),
            ),
            ElevatedButton(onPressed: addTask, child: Icon(Icons.add)),
          ],
        )
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: projectTasks,
        )
      )
    );
  }
}