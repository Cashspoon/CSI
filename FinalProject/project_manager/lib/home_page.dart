import 'package:flutter/material.dart';
import 'package:project_manager/project_page.dart';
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
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Row(
              mainAxisAlignment: .center,
              children: [  
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const ProjectPage())
                    );
                  },
                  child: Text("Go to project")
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const ProjectPage())
                    );
                  },
                  child: Text("Go to project 2")
                ),
                UserAuth(),
              ],
            ),
          ],
        )
      ),
    );
  }
}