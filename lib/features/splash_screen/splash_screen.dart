import 'dart:async'; // <-- এখানে 'dart:async' হবে, 'dart.async' নয়
import 'package:flutter/material.dart'; // <-- এখানে 'package:flutter/material.dart' হবে
import 'package:multi_vendor_app/features/home/screens/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // ৩ সেকেন্ড অপেক্ষা করে Home Screen-এ নেভিগেট করবে
    Timer(
      const Duration(seconds: 3),
      () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(
          'assets/images/logo.png', // আপনার লোগো
          width: 250, // সাইজ অ্যাডজাস্ট করতে পারেন
        ),
      ),
    );
  }
}