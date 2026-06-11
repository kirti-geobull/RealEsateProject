import 'package:flutter/material.dart';

void main()
{
  runApp(Fonts());
}
class Fonts extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     home:  Scaffold(
       appBar: AppBar(
         title: Text("Hello world",style: TextStyle(fontFamily: 'FontMain'),),
       ),
       //     body: Column(
       //   children: [
       //     Text("Hello World",style: Theme.of(context).textTheme.headline1,),

       // ],
     ),
           
       
        
      );
  }
}