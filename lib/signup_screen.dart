import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final email = TextEditingController();
  final password = TextEditingController();

  Future<void> _signup() async {
    final prefs = await SharedPreferences.getInstance();
    Map users = jsonDecode(prefs.getString('users') ?? '{}');

    if (users.containsKey(email.text)) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("User already exists")));
      return;
    }

    users[email.text] = password.text;
    await prefs.setString('users', jsonEncode(users));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Signup")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: email, decoration: const InputDecoration(labelText: "Email")),
            TextField(
              controller: password,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _signup, child: const Text("Signup")),
          ],
        ),
      ),
    );
  }
}
