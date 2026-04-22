import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'activity_select_vehical.dart';

class ActivitySelectCity extends StatefulWidget {
  ActivitySelectCity({super.key});

  @override
  State<ActivitySelectCity> createState() => _ActivitySelectCityState();
}

class _ActivitySelectCityState extends State<ActivitySelectCity> {
  var listCity = ["Patna","Dhanbad", "Varanasi","Asansol","Ranchi","Gaya"];

var selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search your City"),
        centerTitle: true,
        backgroundColor: Colors.yellow,
      ),
      body: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Select City',
              hintText: 'Type something...',
            ),
            onChanged: (text) {
              debugPrint('Text changed to: $text');
            },
            onSubmitted: (text) {
              debugPrint('Submitted: $text');
            },
          ),
          Text("Nearest serviceable cities"),
          Expanded(child: ListView.builder(itemBuilder: (context, index){
            return ListTile(
              title: Text(listCity[index]),
              leading: Icon(selectedIndex == index ? Icons.radio_button_on_sharp:Icons.radio_button_off_sharp),
              trailing: Icon(Icons.arrow_forward_ios_rounded),
              onTap: (){
                setState(() {
                  selectedIndex=index;
                });
              },
            );
          },
            itemCount: listCity.length,
          )),

          ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow, foregroundColor: Colors.black),onPressed: (

              ) {
    Get.to((ActivitySelectvehical()));

          }, child: Text("Confirm City"))
        ],
      ),
    );
  }
}
