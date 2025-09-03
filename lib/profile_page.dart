import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            ListTile(title: Text("Name: Arghya")),
            ListTile(title: Text("Email: chakraborty@gmail.com")),
            ListTile(title: Text("Age: 22")),
          ],
        ),
      ),
    );
  }
}
