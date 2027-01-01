import 'package:flutter/material.dart';

import '../brand.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Fond blanc dans les deux thèmes, comme le logo.
    return Theme(
      data: ThemeData(brightness: Brightness.light),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                children: [
                  Image.asset('assets/logo.png', height: 240),
                  const SizedBox(height: 16),
                  const Text(
                    'Bienvenue dans SamaSuccess, là où tes ambitions peuvent devenir des réussites, inchallah !',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontFamily: 'Poppins', fontSize: 17, color: navy),
                  ),
                  const SizedBox(height: 16),
                  const Slogan(size: 16),
                  const SizedBox(height: 24),
                  const CircularProgressIndicator(color: green),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
