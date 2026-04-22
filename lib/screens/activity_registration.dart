import 'package:flutter/material.dart';
import 'package:get/get.dart';



class ActivityRegistration extends StatelessWidget {
  const ActivityRegistration({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registration"),
      centerTitle: true,
      backgroundColor: Colors.yellow,),
      body: Column(
        children: [
          Text("Enter your Phone Number to Drive"),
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
          Text("Please read our Terms and conditions before proceeding"),

          ElevatedButton(onPressed: (){},
              child:Text("Change registered number") ),
          ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow, foregroundColor: Colors.black),onPressed: (){

          },
              child: Text("Proceed"))
        ],


      ),
    );


  }
}
