import 'package:flutter/material.dart';
import 'package:gsflutter_space/navigation/app_navigation.dart';
import 'package:gsflutter_space/navigation/app_routes.dart';

void main() {
  runApp(const SpaceTrashApp());
}

class SpaceTrashApp extends StatelessWidget {
  const SpaceTrashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpaceTrash',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppNavigation.generateRoute,
    );
  }
}