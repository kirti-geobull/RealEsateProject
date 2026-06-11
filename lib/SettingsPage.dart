import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart%20';

class SettingsPage  extends StatefulWidget{
  @override
  State<SettingsPage> createState()=>_SettingsPage(); 
  
  }
  class _SettingsPage extends State<SettingsPage>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
      ),
      body: Center(
        child: Text("Settings",style: TextStyle(fontSize: 22),),
      ),
    );
  }
  
}