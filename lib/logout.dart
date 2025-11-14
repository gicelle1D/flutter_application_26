import 'package:flutter/material.dart';
import 'package:flutter_application_26/auth.dart';
import 'main.dart'; // For LoginScreen

class LogoutScreen extends StatelessWidget {
  const LogoutScreen({super.key});

  // Function to remove "@gmail.com" or any domain
  String _extractUsername(String email) {
    if (email.contains('@')) {
      return email.split('@')[0];
    }
    return email;
  }

  Future<void> _signOut(BuildContext context) async {
    try {
      await Auth().signOut(); // Firebase logout
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        (route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Logout failed: $e")),
      );
    }
  }

  // 🔹 Confirmation dialog before logout
  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        title: const Text(
          "Confirm Logout",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text("Are you sure you want to log out?"),
        actions: [
          // ❌ Cancel button
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close the dialog
            },
            child: const Text(
              "CANCEL",
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
            ),
          ),

          // ✅ OK button
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close the dialog
              _signOut(context); // Proceed with logout
            },
            child: const Text(
              "OK",
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = Auth().currentUser;
    final username = user != null ? _extractUsername(user.email ?? '') : 'Guest';

    return Scaffold(
      backgroundColor: const Color(0xFFF7FFF3),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 👤 User icon
            const Icon(
              Icons.person,
              size: 200,
              color: Colors.black,
            ),
            const SizedBox(height: 20),

            // 🧾 Username
            Text(
              "$username ",
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 40),

            // 🚪 Logout button
            OutlinedButton(
              onPressed: () => _showLogoutConfirmation(context),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.black),
                padding: const EdgeInsets.symmetric(
                  horizontal: 100,
                  vertical: 14,
                ),
              ),
              child: const Text(
                "LOG OUT",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
