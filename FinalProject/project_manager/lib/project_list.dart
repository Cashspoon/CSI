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
            minTileHeight: 100,
            visualDensity: const VisualDensity(vertical: 2),
            key: ValueKey(project.projectid),
            title: Text(project.name),
            subtitle: Text(project.desc),
            textColor: Theme.of(context).colorScheme.primary,
            trailing: Column(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                    foregroundColor: Theme.of(context).colorScheme.primary,
                  ),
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
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                    foregroundColor: Theme.of(context).colorScheme.primary,
                  ),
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