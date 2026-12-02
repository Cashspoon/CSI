import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:project_manager/project_stream.dart';

class UserAuth extends StatefulWidget
{
  const UserAuth({super.key});

  @override
  State<StatefulWidget> createState() => UserAuthState();
}

class UserAuthState extends State<UserAuth>
{
  bool isLoading = false;
  String? errorMessage;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void logout() async {
    emailController.clear();
    await FirebaseAuth.instance.signOut();
  }

  void login({bool register = false}) async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });
    try {
      if (register) {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text
        );
      } else {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text
        );
      }
    } catch (e) {
      setState(() {
        errorMessage = "Error: ${e.toString()}";
      });
    } finally {
      passwordController.clear();
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      // Listen to Firebase auth state changes dynamically
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // If Firebase is still checking the login status, show a loading spinner
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        if (!snapshot.hasData) {
          return SizedBox(
            width: 250,
            height: 350,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      errorText: errorMessage,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: TextFormField(
                    controller: passwordController,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      errorText:
                          errorMessage, // Display error message if any
                    ),
                    obscureText: true,
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                    foregroundColor: Theme.of(context).colorScheme.primary,
                  ),
                  onPressed: isLoading ? null : login,
                  child: Text('Login'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                    foregroundColor: Theme.of(context).colorScheme.primary,
                  ),
                  onPressed: isLoading
                      ? null
                      : () => login(register: true),
                  child: Text('Register'),
                ),
                Center(
                  child: Text(
                    'No user is currently logged in.',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary
                    ),
                  )
                ),
              ],
            ),
          );
        }
        return Center(
          child: Column(
            children: [
              ProjectStream(
                email: snapshot.data?.email ?? "None",
                uid: snapshot.data?.uid ?? "NA",
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                  foregroundColor: Theme.of(context).colorScheme.primary,
                ),
                onPressed: logout,
                child: const Text('Logout'),
              ),
              Text(
                "Authenticated user: ${snapshot.data?.email ?? 'None'}",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}