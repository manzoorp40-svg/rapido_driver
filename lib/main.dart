import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rapido_driver/screens/activity_registration.dart';

import 'screens/activity_language.dart';
import 'screens/activity_rapidocaptain.dart';
import 'screens/activity_select_city.dart';
import 'screens/activity_splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: ActivitySplash(),
    );
  }
}