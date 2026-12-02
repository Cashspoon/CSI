import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:project_manager/project_page.dart';

class Project {
  Project({required this.name, required this.desc, required this.projectid});

  final String name;
  final String desc;
  final String projectid;
}

class ProjectList extends StatelessWidget {
  const ProjectList({super.key, required this.projects, required this.uid});
  final List<Project> projects;
  final String uid;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...projects.map(
          (project) => ListTile(
            key: ValueKey(project.projectid),
            title: Text(project.name),
            subtitle: Text(project.desc),
            trailing: Column(
              children: [
                ElevatedButton(
                  onPressed: () async {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => ProjectPage(projectid: project.projectid)
                      )
                    );
                  },
                  child: Text("Open"),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final snapshot = await FirebaseFirestore.instance.collection('projects').doc(project.projectid).get();
                    final data = snapshot.data() as Map<String, dynamic>;
                    if (uid == data['owner'])
                    {
                      FirebaseFirestore.instance.collection('projects').doc(project.projectid).delete().then((_)
                      {

                      })
                      .catchError((error)
                      {

                      });
                    }
                    else
                    {
                      FirebaseFirestore.instance.collection('projects').doc(project.projectid).update({
                        'users': FieldValue.arrayRemove([uid])
                      });
                    }
                  },
                  child: Icon(Icons.delete)
                ),
              ],
            )
          )
        ),
      ],
    );
  }
}