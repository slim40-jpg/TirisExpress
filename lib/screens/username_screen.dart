import 'package:flutter/material.dart';
import 'restaurant_owner_screen.dart';
import 'home_screen.dart';
import '../widgets/logo_widget.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController();
  String _selectedLanguage = 'English'; // Default language

  void _login() {
    final username = _usernameController.text.trim();

    if (username.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a username')),
      );
      return;
    }

    if (username == 'CoFfeETime2004') {
      // Admins
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const RestaurantOwnerScreen()),
      );
    } else {
      // Normal users
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MyHomePage(username: username , language: _selectedLanguage),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Login"),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Language selection
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Choose your language: '),
                const SizedBox(width: 10),
                DropdownButton<String>(
                  value: _selectedLanguage,
                  items: const [
                    DropdownMenuItem(value: 'English', child: Text('English')),
                    DropdownMenuItem(value: 'Arabic', child: Text('Arabic')),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedLanguage = value!;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Username field
            TextField(
              controller: _usernameController,
              decoration: InputDecoration(
                labelText: _selectedLanguage == 'Arabic' ? 'اسم المستخدم' : 'Username',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _login,
              child: Text(_selectedLanguage == 'Arabic' ? 'تسجيل الدخول' : 'Login'),
            ),
          ],
        ),
      ),
    );
  }
}
