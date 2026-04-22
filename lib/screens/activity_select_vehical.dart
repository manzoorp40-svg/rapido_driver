import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rapido_driver/screens/activity_rapidocaptain.dart';

class ActivitySelectvehical extends StatefulWidget {
   ActivitySelectvehical({super.key});

  @override
  State<ActivitySelectvehical> createState() => _ActivitySelectvehicalState();
}

class _ActivitySelectvehicalState extends State<ActivitySelectvehical> {
var listVehical = ["Bike", "Auto", "Cab"];
var selectedIndex = -1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Select Vehical"),
        centerTitle: true,
        backgroundColor: Colors.yellow,

      ),
      body: Column(
        children: [
          Text("Which type of vehicle do you use"),
          Expanded(child: ListView.builder(itemBuilder: (context, index){
            return ListTile(
              title: Text(listVehical[index]),
              leading: Icon(selectedIndex == index ? Icons.radio_button_on_sharp:Icons.radio_button_off_sharp),
              trailing: Icon(Icons.arrow_forward_ios_rounded),
              onTap: (){
                setState(() {
                  selectedIndex=index;
                });
              },
            );
          },
            itemCount: listVehical.length,
          )),


          ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow, foregroundColor: Colors.black),onPressed: (){
            Get.to((ActivityRapidocaptain()));
          },
              child: Text("Confirm Vehicle")


          )
        ],
      ),
    );
  }
}
