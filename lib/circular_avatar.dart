import 'package:flutter/material.dart';

void main() {
  runApp(Circular_Avatar());
}

class Circular_Avatar extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
          primarySwatch: Colors.blueGrey
      ),
      home:  MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar: AppBar(
          title: Text("hello"),
        ),
        body: Center(
              child:
              CircleAvatar(
                child: Container(
                  width: 50,
                    height: 50,
                  child: Column(
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        child: Image.asset('assets/images/icon.png')),

                        Text("Name")
                    ],
                  ),
                )
                // child: Text('Name',style: TextStyle(color: Colors.black, ),),
                // backgroundImage: AssetImage('assets/images/flutter.jpg'),
                // backgroundColor: Colors.green,
                //  maxRadius: 50,
                // minRadius: 50,
              ),
            ),

        );
        }
}
