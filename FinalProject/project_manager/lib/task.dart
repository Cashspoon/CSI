import 'package:flutter/material.dart';

class Task extends StatelessWidget
{
  final Text name;
  final Text? description;
  final List<Widget>? tags;
  final Function(Task) deleteFunc;

  const Task({
    super.key,
    required this.name,
    this.description,
    this.tags,
    required this.deleteFunc,
  });

  void pressedCallback()
  {
    deleteFunc(this);
  }

  @override
  Widget build(BuildContext context)
  {
    return Card(
      child: Padding(padding: EdgeInsetsGeometry.fromLTRB(8, 8, 8, 8),
        child: Column(
          mainAxisAlignment: .start,
          children: [
            name,
            description ?? Row(),
            Row(
              mainAxisAlignment: .center,
              spacing: 5,
              children: tags ?? [],
            ),
            ElevatedButton(onPressed: pressedCallback, child: Icon(Icons.delete))
          ],
        ),
      )
    );
  }
}