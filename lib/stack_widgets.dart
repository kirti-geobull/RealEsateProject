import 'package:flutter/material.dart';

void main()
{
  runApp(Stack_Widgets());
}

class Stack_Widgets extends StatefulWidget {

  @override
  State<Stack_Widgets> createState() => _Stack_WidgetsState();
}
class _Stack_WidgetsState extends State<Stack_Widgets>{
  @override
  Widget build(BuildContext context) {
    bool isChecked=false;

    return MaterialApp(
        title: "Hello world",

        home: Scaffold(
          appBar: AppBar(
            title: Text("hello"),
          ),

          body:Container(
            width: 300,
            height: 300,
            child: Stack(
              children: [
                Container(
                  width: 200,
                  height: 200,
                  color: Colors.orange,

                ),
            Positioned(
              left: 21,
              top: 21,
              child: Container(
                width: 160,
                height: 160,
                color: Colors.grey,
              ),
            ),

              ],


            ),
          ),
        )
          );










  }


}


