import 'package:flutter/material.dart';
import 'package:project_manager/user_auth.dart';

class HomePage extends StatefulWidget
{
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() => HomePageState();
}

class HomePageState extends State<HomePage>
{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primaryFixedDim,
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            UserAuth(),
          ],
        )
      ),
    );
  }
}