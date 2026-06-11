import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart%20';

class SearchPage extends StatefulWidget{
  @override
  State<SearchPage> createState()=>_SearchPageState();
  
  }
  class _SearchPageState extends State<SearchPage>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search"),
      ),
      body: Center(
        child: Text("Search Page", style: TextStyle(fontSize: 25),),
      ),
      
    );
  }
  
}