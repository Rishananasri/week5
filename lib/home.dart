import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import './login.dart';

class HomePage extends StatelessWidget {
  Future<void> logout(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 245, 173, 197),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 250, 102, 151),
        foregroundColor: const Color.fromARGB(255, 217, 215, 215),
        title: Text('Home'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => logout(context),
          ),
        ],
      ),
      body: Center(
        child: Text(
          'Successfully Logged In!',
          style: TextStyle(
            fontSize: 20,
            color: const Color.fromARGB(232, 121, 18, 139),
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(offset: Offset(4, 4), blurRadius: 2, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
