import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final a1 = TextEditingController();
  final a2 = TextEditingController();
  List addresses = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    String user = prefs.getString('current_user') ?? '';
    addresses = jsonDecode(prefs.getString('addresses_$user') ?? '[]');
    setState(() {});
  }

  Future<void> _add() async {
    final prefs = await SharedPreferences.getInstance();
    String user = prefs.getString('current_user') ?? '';

    addresses.add({"line1": a1.text, "line2": a2.text});
    await prefs.setString('addresses_$user', jsonEncode(addresses));

    a1.clear();
    a2.clear();
    setState(() {});
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          IconButton(onPressed: _logout, icon: const Icon(Icons.logout))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: a1, decoration: const InputDecoration(labelText: "Address Line 1")),
            TextField(controller: a2, decoration: const InputDecoration(labelText: "Address Line 2")),
            ElevatedButton(onPressed: _add, child: const Text("Done")),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: addresses.length,
                itemBuilder: (_, i) => ListTile(
                  title: Text(addresses[i]['line1']),
                  subtitle: Text(addresses[i]['line2']),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
