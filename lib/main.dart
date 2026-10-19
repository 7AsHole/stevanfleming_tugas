import 'package:flutter/material.dart';

import 'dart:async';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 209, 208, 252),
        ),
      ),
      home: const MyHomePage(title: ''),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _buttonText = "Login";
  Timer? _resetTimer;
  @override
  void dispose() {
    _resetTimer?.cancel();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed() {
    setState(() {
      _buttonText =
          "Username: ${_usernameController.text}  Password: ${_passwordController.text}";
    });

    _resetTimer?.cancel();
    _resetTimer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      setState(() {
        _buttonText = "Login";
      });
    });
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
        title: Text(widget.title),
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
                        onPressed: _onLoginPressed,
                        label: Text(
                          _buttonText,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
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
