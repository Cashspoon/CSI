import 'package:flutter/material.dart';

class Tag extends StatelessWidget
{
  final Color? color;
  final Text? text;

  const Tag({
    super.key,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      elevation: 0,
      child: Padding(padding: EdgeInsets.fromLTRB(16, 4, 16, 4),
        child: text,
      )
    );
  }
}