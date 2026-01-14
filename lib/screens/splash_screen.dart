import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.local_hospital_rounded, size: 120.sp, color: const Color(0xFF0D8BFF)),
            SizedBox(height: 40.h),
            Text('DoctorPoint', style: TextStyle(fontSize: 36.sp, fontWeight: FontWeight.bold, color: const Color(0xFF0D8BFF))),
            SizedBox(height: 20.h),
            Text('Prenez soin de votre santé', style: TextStyle(fontSize: 18.sp, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}