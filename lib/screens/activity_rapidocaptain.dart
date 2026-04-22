import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'activity_otp.dart';

class ActivityRapidocaptain extends StatelessWidget {
  const ActivityRapidocaptain({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(""),
      ),
      body:Column(
        children: [
          Text("Hello User"),
          Text("Please register yourself as a Rapido Captain"),
      TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: 'Enter Your Mobile Number',
          hintText: 'Type something...',
        ),
        onChanged: (text) {
          debugPrint('Text changed to: $text');
        },
        onSubmitted: (text) {
          debugPrint('Submitted: $text');
        },
      ),
      TextButton(onPressed:(){}, child: Text("Have a Referral Code")),

      ElevatedButton(style: ElevatedButton.styleFrom(
          backgroundColor: Colors.yellow, foregroundColor: Colors.black),onPressed: (

          ){
        Get.to((ActivityOtp()));
      }, child: Text("Register as a Captain"))
        ],
      ),
    );
  }
}
