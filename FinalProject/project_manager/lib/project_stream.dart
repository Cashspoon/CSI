import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:project_manager/add_project.dart';
import 'package:project_manager/project_list.dart';

class ProjectStream extends StatefulWidget {
  const ProjectStream({super.key, required this.email, required this.uid});
  final String uid;
  final String email;

  @override
  State<StatefulWidget> createState() => ProjectStreamState();
}

class ProjectStreamState extends State<ProjectStream> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _offsetAnimation;

  @override
  void initState()
  {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _offsetAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0,-2),
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      )
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder( //Project list
      stream: FirebaseFirestore.instance
      .collection("projects")
      .where("users", arrayContains: widget.uid)
      .snapshots(), 
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.hasData && asyncSnapshot.data != null) {
          return Column(
            children: [
              SlideTransition(
                position: _offsetAnimation,
                child: Text(
                  "My Projects",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ProjectList(
                projects: asyncSnapshot.data!.docs.map(
                  (doc) => Project(
                    projectid: doc.id,
                    name: doc['name'] ?? 'No Name',
                    desc: doc['desc'] ?? 'No Description',
                  )
                ).toList(), 
                uid: widget.uid
              ),
              AddProject(uid: widget.uid)
            ]
          );
        }
        return Text(
          "No projects found.",
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary
          ),
        );
      }
    );
  }
}