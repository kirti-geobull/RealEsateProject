import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:practice/Contact_Controller.dart';
import 'package:get/get.dart';

import 'Book_Controller.dart';

class ContactInfo  extends StatefulWidget{
  @override
  State<ContactInfo> createState() =>_ContactInfoState();

}
    class _ContactInfoState extends State<ContactInfo>{
  final ContactController controller=Get.put(ContactController());

  final TextEditingController contactNameController=TextEditingController();
  final TextEditingController addressController=TextEditingController();
  final TextEditingController mobnoController=TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F7FB),
      appBar: AppBar(
        title: Text("Contact Info"),
        centerTitle: true,
        backgroundColor: Colors.cyan,
        foregroundColor: Colors.white,

      ),
      body: 
      Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Container(
            height: 300,
            width: 400,
            color: Colors.cyanAccent,
            child: Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(

                children: [
                  TextField(
                      controller: contactNameController,
                      decoration: InputDecoration(
                    hintText: "Contact Name",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15),
                  ),
                    prefixIcon:Icon(Icons.person))
                  ),
                  SizedBox(height: 15,),


                  TextField(
                    controller: mobnoController,

                    decoration: InputDecoration(
                      hintText: "Mob No",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                    prefixIcon: Icon(Icons.call)
                  ),),
                  SizedBox(height: 15,),

                  TextField(
                    controller: addressController,
                    decoration: InputDecoration(
                    hintText: "Address",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                    prefixIcon: Icon(Icons.location_city)
                  ),),
                  SizedBox(height: 20,),

          ),
        ),
      ),
    ),
    ),
    );

  }


  }

