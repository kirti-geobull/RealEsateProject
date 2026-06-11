import 'package:flutter/material.dart';

void main()
{
  runApp(callback_fun());
}

class callback_fun extends StatelessWidget{

  callback()
  {
    print('Clicked!!');
  }

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      title: "Hello world",

      home: Scaffold(
        appBar: AppBar(
          title: Text("hello"),
        ),

        body:ElevatedButton(
             child: Text("Click me"),
          onPressed: callback,

),
        )
      );


  }


}


