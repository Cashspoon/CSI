import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
// import 'package:project_manager/task.dart';
// import 'package:project_manager/tag.dart';
import 'package:project_manager/taskList.dart';

// Your web app's Firebase configuration
// For Firebase JS SDK v7.20.0 and later, measurementId is optional
const Map<String, String> firebaseConfig = {
  "apiKey": "AIzaSyAcTCF90TuyuRL90Xn2yUA5n2nWv1XE2Ng",
  "authDomain": "csi-project-manager.firebaseapp.com",
  "projectId": "csi-project-manager",
  "storageBucket": "csi-project-manager.firebasestorage.app",
  "messagingSenderId": "516701754312",
  "appId": "1:516701754312:web:619696bafcee3af82de6fd",
  "measurementId": "G-GD6RRSLMRR"
};

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: firebaseConfig.isNotEmpty
      ? FirebaseOptions(
        apiKey: firebaseConfig['apiKey']!,
        authDomain: firebaseConfig['authDomain']!,
        projectId: firebaseConfig['projectId']!,
        storageBucket: firebaseConfig['storageBucket']!,
        messagingSenderId: firebaseConfig['messagingSenderId']!,
        appId: firebaseConfig["appId"]!,
        measurementId: firebaseConfig['measurementId']!,
      )
    : null,
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomePage()
    );
  }
}

class HomePage extends StatelessWidget
{
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Row(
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
          ],
        )
      ),
    );
  }
}

class ProjectPage extends StatefulWidget
{
  const ProjectPage({super.key});

  @override
  State<StatefulWidget> createState() => ProjectPageState();
}

class ProjectPageState extends State<ProjectPage>
{
  TaskList? projectTasks;
  bool isSetup = false;
  void taskUpdate()
  {
    setState(() {
      
    });
  }

  void addTask()
  {
    //projectTasks?._tasks.add();
  }

  void setup()
  {
    isSetup = true;
    projectTasks = TaskList(updateCallback: taskUpdate);
  }

  @override
  Widget build(BuildContext context) {
    if (!isSetup)
    {
      setup();
    }
    return Scaffold(
      appBar: AppBar(
        leading: null, //Replace with something if I want to gain manual control of drawer
        title: ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text("Back")
        )
      ),
      drawer: Drawer(
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Task Name",
              ),
            ),
            TextField(
              decoration: InputDecoration(
                hintText: "Task Description",
              ),
            ),
            ElevatedButton(onPressed: addTask, child: Icon(Icons.add)),
          ],
        )
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: projectTasks,
        )
      )
    );
  }
}