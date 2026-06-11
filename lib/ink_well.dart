import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home:Scaffold(
          appBar: AppBar(
            title: Text("hello"),
          ),
          body: Center(
            child: InkWell(
              onTap: ()
              {
                print("Tappped on Container");
              },
              onLongPress: () {
                print("Long Pressed on container");
              },
              onDoubleTap: ()
              {
                print("double tap on Container");
              },

              child: Container(
                width: 200,
                height: 200,
                color: Colors.yellow,
                child: Center(
                    child:InkWell(
                        onTap: () {
                          print("Text Widget Tapped");
                        },

                        child:Text('click here',style: TextStyle(fontSize: 21,fontWeight: FontWeight.w700,),

                        ))),
              ),
            ),
          ),
        )
    );

  }
}
















