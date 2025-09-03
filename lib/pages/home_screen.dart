import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_application_3/pages/profile_screen.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();
  bool isLoading = false;
  String? _errorText;
  Future<void> searchUser() async {
    setState(() {
      isLoading = true;
      _errorText = null;
    });
    final username = _controller.text.trim();
    if (username.isEmpty) {
      setState(() {
        isLoading = false;
        _errorText = "Please enter a username";
      });
      return;
    }
    final url = Uri.parse('https://api.github.com/users/$username');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // final user=User.fromJson(data);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProfileScreen(user: data)),
        );
      } else if (response.statusCode == 404) {
        setState(() {
          _errorText = "User not found";
        });
      } else {
        setState(() {
          _errorText = "Something went wrong. Please try again.";
        });
      }
    } catch (e) {
      setState(() {
        _errorText =
            "An error occurred. Please check your internet connection and try again.";
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GitHub Username Search')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Username',
                errorText: _errorText,
              ),
            ),
            const SizedBox(height: 16.0),
            ElevatedButton(onPressed: searchUser, child: const Text('Search')),
          ],
        ),
      ),
    );
  }
}
