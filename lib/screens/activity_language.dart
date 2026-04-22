import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rapido_driver/screens/activity_registration.dart';

import 'activity_select_city.dart';

class ActivityLanguage extends StatefulWidget {
  ActivityLanguage({super.key});

  @override
  State<ActivityLanguage> createState() => _ActivityLanguageState();
}

class _ActivityLanguageState extends State<ActivityLanguage> {
  var listLanguage = ["English","हिन्दी", "मराठी","தமிழ்"];
  var selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Language Selection"),
        centerTitle: true,
        backgroundColor: Colors.yellow,
      ),
      body: Column(
        children: [
          Text("Hi Bhava , Select Language"),
          Expanded(child: ListView.builder(itemBuilder: (context, index){
            return ListTile(
              title: Text(listLanguage[index]),
              leading: Icon(selectedIndex == index ? Icons.radio_button_on_sharp:Icons.radio_button_off_sharp),
              trailing: Icon(Icons.arrow_forward_ios_rounded),
              onTap: (){
                setState(() {
                  selectedIndex=index;
                });
              },
            );
          },
            itemCount: listLanguage.length,
          )),

          ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow, foregroundColor: Colors.black),onPressed: () {
            Get.to((ActivitySelectCity()));
          }, child: Text("Proceed"))
        ],
      ),

    );
  }
}
