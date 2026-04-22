import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:rapido_driver/screens/activity_language.dart';

class ActivitySplash extends StatefulWidget {
  const ActivitySplash({super.key});

  @override
  State<ActivitySplash> createState() => _ActivitySplashState();
}

class _ActivitySplashState extends State<ActivitySplash> {
  @override

  void initState() {
    splashTimer();
    super.initState();
  }
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: SizedBox(
        height: 100,
        width: 100,
        child:Image.asset("assets/images/rapido.png"),

      ),),
    );
  }
  void splashTimer() {
    Timer(const Duration(seconds: 2),
            () {
          Get.off(ActivityLanguage());
        }


    );
  }




}
