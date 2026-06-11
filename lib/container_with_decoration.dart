import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DASHBOARD',
      theme: ThemeData(
        colorScheme:ColorScheme.fromSeed(seedColor: Colors.deepPurple
        ),
      ),

      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
      ),
      // body: Padding(padding: EdgeInsets.only(top: 11,left: 45),
      // body: Padding(padding: EdgeInsets.all(11),
      //     child: Text("Hello World", style: TextStyle(fontSize: 25),\
      body:Container(
        color: Colors.blueGrey ,
        margin: EdgeInsets.all(11),
        child: Padding(padding: const EdgeInsets.all(11),
            child:Text("Hello World", style: TextStyle(fontSize: 25,color: Colors.white),
            )

        ),
      ),
    );





  }
}

// Expanded Widgets
// body: Column(
// children: [
// Expanded(
// flex: 2,
// child:
// Container(
// width: 100,
// height: 100,
// color:Colors.blue,
//
// ),
// ),
// Expanded(
// flex:4,
// child:
// Container(
// width: 100,
// height: 100,
// color: Colors.cyan,
// ),
// ),
// Expanded(child:
// Container(
// width: 100,
// height: 100,
// color: Colors.pink,
// ),
// ),
// Expanded(child:
// Container(
// width: 100,
// height: 100,
// color: Colors.teal,
// )
// ),
// ],
// )
// );
//


//Decoration Property
// width:double.infinity,
// height: double.infinity,
// color:Colors.blue.shade100,
// child: Center(
// child: Container(
// height: 200,
// width: 200,
// decoration: BoxDecoration(
// color: Colors.cyan,
// // borderRadius: BorderRadius.circular(21),
// // borderRadius: BorderRadius.only(topLeft: Radius.circular(21),topRight: Radius.circular(21),)
// border: Border.all(
// width:2,
// color: Colors.black),
// boxShadow: [
// BoxShadow(
// blurRadius: 11,
// // spreadRadius: 7,
// color:Colors.grey,
// )
// ],
// shape: BoxShape.circle
// )
// ),
// ),
// ),
// );