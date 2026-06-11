import 'package:flutter/material.dart';

void main()
{
  runApp(custom_widgets());
}

class custom_widgets extends StatelessWidget{

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
        title: "Custom Widgets ",

        home: Scaffold(
          appBar: AppBar(
            title: Text("hello"),
          ),

          body:Container(
            child:Column(
              children: [

                CatItems(),
                Contact(),
              SubCatItems(),




              Expanded(
                flex: 2,
                child: Container(
                  height: 100,
                  color: Colors.teal,
                  child: GridView.count(crossAxisCount: 2,
                  ),

                ),
              )
              ],

            )


          ),
        ),
    );


  }


}

class CatItems extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {

    return  Expanded(
      flex: 2,
      child: Container(
        color: Colors.orange,
        child: ListView.builder(itemBuilder: (context, index) =>
            Padding(
              padding: const EdgeInsets.all(11.0),
              child: SizedBox(
                width: 100,
                child: CircleAvatar(
                  backgroundColor:Colors.green,
                ),
              ),
            ), itemCount:10,scrollDirection:Axis.horizontal),


      ),
    );

  }

}

class Contact extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {

    return Expanded(
      flex: 4,
      child: Container(
        color: Colors.cyanAccent,
        child: ListView.builder(itemBuilder: (context, index) => Padding(padding: const EdgeInsets.all(8.0),
          child: ListTile(leading:
          CircleAvatar(
            backgroundColor: Colors.green,
          ),

            title: Text('Name'),
            subtitle: Text('Mob no'),
            trailing: Icon(Icons.delete),

          ),),),
      ),
    );
  }

}

class SubCatItems extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {

    return Expanded(
      flex: 2,
      child: Container(
        color: Colors.grey,
        child: ListView.builder(itemBuilder: (context, index) =>Padding(
          padding:const EdgeInsets.all(8.0),
          child: Container(
            width: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              color: Colors.blue,
            ),
          ),
        ),itemCount: 10,scrollDirection: Axis.horizontal,),
      ),
    );
  }

}


