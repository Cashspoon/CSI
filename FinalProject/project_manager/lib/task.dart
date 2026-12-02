import 'package:flutter/material.dart';

class Task extends StatelessWidget
{
  final String name;
  final String desc;
  final String projectid;
  final String taskid;
  final List<Widget>? tags;

  const Task({
    super.key,
    required this.name,
    required this.desc,
    required this.projectid,
    required this.taskid,
    this.tags,
  });

  @override
  Widget build(BuildContext context)
  {
    return Card(
      child: Padding(padding: EdgeInsetsGeometry.fromLTRB(8, 8, 8, 8),
        child: Column(
          mainAxisAlignment: .start,
          children: [
            Text(name),
            Text(desc),
            Row(
              mainAxisAlignment: .center,
              spacing: 5,
              children: tags ?? [],
            ),
            ElevatedButton(onPressed: () {

            },
            child: Icon(Icons.delete))
          ],
        ),
      )
    );
  }
}