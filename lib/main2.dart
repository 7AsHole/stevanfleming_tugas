import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  // Emulator Android -> 10.0.2.2 | Web/iOS simulator/desktop -> localhost
  // HP fisik: ganti dengan IP laptop kamu, mis. http://192.168.1.10:5000
  String get _baseUrl {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:5050';
    }
    return 'http://localhost:5050';
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color.fromARGB(255, 49, 48, 48),
      ),
    );
  }

  Future<void> _login() async {
    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    if (username.isEmpty || password.isEmpty) {
      _showMessage('Username dan password harus diisi');
      return;
    }

    setState(() => _isLoading = true);
    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/api/users/login'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'nama_user': username, 'pass_user': password}),
          )
          .timeout(const Duration(seconds: 10));

      final body = jsonDecode(response.body) as Map<String, dynamic>;
      if (!mounted) return;

      if (response.statusCode == 200) {
        Navigator.pushNamed(context, '/profile');
      } else {
        _showMessage(body['message'] ?? 'Login gagal');
      }
    } catch (e) {
      debugPrint('Login error: $e');
      if (!mounted) return;
      _showMessage('Tidak dapat terhubung ke server: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  InputDecoration _inputDecoration(String hint, int focusedAlpha) {
    return InputDecoration(
      filled: true,
      fillColor: const Color.fromARGB(255, 45, 54, 53),
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      border: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Color.fromARGB(129, 255, 255, 255),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Color.fromARGB(127, 255, 255, 255),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Color.fromARGB(focusedAlpha, 255, 255, 255),
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final fieldWidth = MediaQuery.sizeOf(context).width * 0.8;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(0, 25, 32, 36),
        foregroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 5),
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color.fromARGB(136, 8, 8, 8),
                    width: 2,
                  ),
                ),
                child: ClipOval(
                  child: Image.asset(
                    "assets/Layer 1.png",
                    fit: BoxFit.cover,
                    alignment: Alignment(-1, -0.75),
                    width: 125,
                    height: 125,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 37, 44, 48),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10,
                      spreadRadius: 2,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Stevan Fleming",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const Row(
                      children: [
                        Text(
                          "Username :",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: fieldWidth,
                      height: 60,
                      child: TextField(
                        controller: _usernameController,
                        decoration: _inputDecoration(
                          "Isi Username Anda....",
                          176,
                        ),
                        style: const TextStyle(color: Colors.white),
                        cursorColor: Colors.white,
                        maxLength: 50,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Row(
                      children: [
                        Text(
                          "Password :",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: fieldWidth,
                      height: 60,
                      child: TextField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: _inputDecoration(
                          "Isi Password Anda...",
                          172,
                        ),
                        style: const TextStyle(color: Colors.white),
                        cursorColor: Colors.white,
                        maxLength: 10,
                      ),
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: fieldWidth,
                      height: 50,
                      child: FloatingActionButton.extended(
                        onPressed: _isLoading ? null : _login,
                        label: _isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text('Login'),
                        backgroundColor: const Color.fromARGB(
                          124,
                          111,
                          143,
                          136,
                        ),
                        foregroundColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 15),
                    SizedBox(
                      width: fieldWidth,
                      height: 50,
                      child: FloatingActionButton.extended(
                        onPressed: () =>
                            Navigator.pushNamed(context, '/profile'),
                        label: const Text('Tombol Apa Pak?'),
                        backgroundColor: const Color.fromARGB(
                          124,
                          111,
                          143,
                          136,
                        ),
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
