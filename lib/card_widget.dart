import 'package:flutter/material.dart';

void main() {
  runApp(Card_Widget());
}

class Card_Widget extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),

      ),
      home: Scaffold(
        body: Center(
          child: Card(
            shadowColor: Colors.blue,
            elevation: 5,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Hello world", style: TextStyle(fontSize: 25),)),
            ),
        ),
        ),

        );




  }
}
