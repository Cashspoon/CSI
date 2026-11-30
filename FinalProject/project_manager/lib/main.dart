import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:project_manager/home_page.dart';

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
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFFFFFFFF)
          ),
      ),
      home: const HomePage()
    );
  }
}

