import 'package:flutter/material.dart';

void main()
{
  runApp(Grid_View());
}

class Grid_View extends StatelessWidget{
  @override
  Widget build(BuildContext context) {

    var arrColors=[Colors.amber,
    Colors.pink,
    Colors.orange,
    Colors.green,
    Colors.grey,
    Colors.red,
    Colors.teal,
    Colors.cyanAccent];

    return MaterialApp(
      title: "Hello world",
      
      home: Scaffold(
        appBar: AppBar(
            title: Text("hello"),
      ),
        
        body:GridView.builder(itemBuilder:(context, index) {
          return Container(color: arrColors[index],) ;
      }, itemCount: arrColors.length, gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3,
          crossAxisSpacing: 11,
          mainAxisSpacing: 11
        ),

      ),
      ),
    );


  }


}


//
// Column(
// children: [
// Container(
// height: 200,
// child: GridView.count(crossAxisCount: 4,
// crossAxisSpacing: 11,
// mainAxisSpacing: 11,
// children: [
// Container(color: arrColors[0],),
// Container(color: arrColors[1],),
// Container(color: arrColors[2],),
// Container(color: arrColors[3],),
// Container(color: arrColors[4],),
// Container(color: arrColors[5],),
// Container(color: arrColors[6],),
// Container(color: arrColors[7],)
// ],),
// ),
// Container(
// height: 100,
// ),
//
//
// Container(
// height: 200,
// child:GridView.extent(
// crossAxisSpacing: 11,
// mainAxisSpacing: 11,
// maxCrossAxisExtent: 100,
// children: [
// Container(color: arrColors[0],),
// Container(color: arrColors[1],),
// Container(color: arrColors[2],),
// Container(color: arrColors[3],),
// Container(color: arrColors[4],),
// Container(color: arrColors[5],),
// Container(color: arrColors[6],),
// Container(color: arrColors[7],)
//
// ],)
// ),
// ],
// )