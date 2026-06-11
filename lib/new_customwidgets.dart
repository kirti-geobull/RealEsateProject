import 'package:flutter/material.dart';

void main()
{
  runApp(new_custom_widgets());
}

class new_custom_widgets extends StatelessWidget{

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: "Custom Widgets ",

      home: Scaffold(
        appBar: AppBar(
          title: Text("hello"),
        ),

        body:ElevatedButton(onPressed: (){

        }, child:Text("click"),
        )


    ),
    );

  }

}
