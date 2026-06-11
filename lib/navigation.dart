import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main()
{
  runApp(Navigation_Page());
}

class Navigation_Page extends StatefulWidget {

  @override
  State<Navigation_Page> createState() => _Navigation_Page();
}
class _Navigation_Page extends State<Navigation_Page>{

  @override
  Widget build(BuildContext context) {


    return MaterialApp(
      title: "Hello world",

      home: Scaffold(
        appBar: AppBar(
          title: Text("hello"),
        ),
        body:Container(
          color: Colors.cyan,
          child: ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Go Back"),
          )

        ),
      ),
            );






  }


}


