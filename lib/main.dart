import 'package:flutter/material.dart';
import 'package:multi_vendor_app/features/splash_screen/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Guptodhon', // আপনার অ্যাপের নাম
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white, // হোম পেজের সাদা ব্যাকগ্রাউন্ড
        fontFamily: 'Roboto', 
      ),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(), // অ্যাপটি SplashScreen দিয়ে শুরু হবে
    );
  }
}