import 'package:flutter/material.dart';
import '../models/user_models.dart';

class DisplayScreen extends StatelessWidget {
  final UserModel? user;

  const DisplayScreen({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Profile"),
        backgroundColor: const Color(0xFF4B3FE4),
      ),
      body: Center(
        child: user == null
            ? const Text("No user data found!")
            : Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Welcome, ${user!.name}",
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Text("Email: ${user!.email}", style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 10),
              Text("Age: ${user!.age}", style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 10),
              Text("Phone: ${user!.phone}", style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 10),
              // Note: Displaying the password is not recommended in a real app
              Text("Password: ${user!.password}",
                  style: const TextStyle(fontSize: 18, color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}
