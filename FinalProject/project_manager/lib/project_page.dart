import 'package:flutter/material.dart';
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
      backgroundColor: Theme.of(context).colorScheme.primaryFixedDim,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
        foregroundColor: Theme.of(context).colorScheme.secondary,
        leading: null, //Replace with something if I want to gain manual control of drawer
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