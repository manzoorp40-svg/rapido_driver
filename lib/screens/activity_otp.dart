import 'package:flutter/material.dart';

class ActivityOtp extends StatelessWidget {
  const ActivityOtp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(""),
      ),
      body:
        GestureDetector(
        onTap: () {},
    child: SizedBox(
    height: MediaQuery.of(context).size.height,
    width: MediaQuery.of(context).size.width,
    child: ListView(
    children: <Widget>[
    const SizedBox(height: 30),

        ],
      ),
    ),
        )
    );

  }
}
