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

class ProjectStreamState extends State<ProjectStream> {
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
              Text("My Projects"),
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
        return Text("No projects found.");
      }
    );
  }
}