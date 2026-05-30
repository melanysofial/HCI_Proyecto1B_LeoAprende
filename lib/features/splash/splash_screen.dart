import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/owl_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        context.go('/home');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3A7BD5),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            const OwlWidget(size: 220),
            const SizedBox(height: 24),
            const Text('Leo+', style: TextStyle(fontSize: 48, color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Aprende Español', style: TextStyle(fontSize: 20, color: Colors.white70)),
            const Spacer(flex: 2),
            Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: CircularProgressIndicator(color: Colors.white),
            )
          ],
        ),
      ),
    );
  }
}


