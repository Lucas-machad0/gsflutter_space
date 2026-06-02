import 'package:flutter/material.dart';
import 'package:gsflutter_space/navigation/app_routes.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 6), () {
      if (mounted) Navigator.pushReplacementNamed(context, AppRoutes.intro);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Lottie.asset('assets/animations/animation.json'),
            SizedBox(height: 16),
            Text(
              'SpaceTrash',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('O espaço também precisa de cuidado'),
          ],
        ),
      ),
    );
  }
}
