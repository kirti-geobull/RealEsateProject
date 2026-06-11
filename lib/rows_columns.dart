import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Hello "),
          //
        ),
        //
        body:Container(
          height: 300,
          width: 300,
          child: Column(
            mainAxisAlignment:MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text('R1', style: TextStyle(fontSize: 25),),
                  Text('R2',style: TextStyle(fontSize: 25),),

                  Text('R3', style: TextStyle(fontSize: 25),),
                  Text('R4', style: TextStyle(fontSize: 25),),
                  Text('R5', style: TextStyle(fontSize: 25),),

                ],
              ),
              Text('A', style: TextStyle(fontSize: 25),),
              Text('B',style: TextStyle(fontSize: 25),),
              Text('C', style: TextStyle(fontSize: 25),),
              Text('D', style: TextStyle(fontSize: 25),),
              Text('E', style: TextStyle(fontSize: 25),),
              ElevatedButton(onPressed: (){
              },
                  child:Text('click'))
            ],
          ),
        ),
      ),
    );
  }
}

