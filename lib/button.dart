import 'package:flutter/material.dart ';

void main()
{
  runApp(MyApp());
}

class MyApp extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      home: Scaffold(
          appBar: AppBar(
            title:Text("welcome"),
          ),
          body: Center(
            child: Image.asset('Assets/Images/Flutter.jpg'),

          )


        // Buttons
        // body: TextButton(
        //   child:Text("click here!!"),
        //     onPressed: (){
        //     print("text button tapped!");
        //     } ,
        //   onLongPress: ()
        //   {
        //     print("LongPressed!");
        //   },
        // ),
        // body: ElevatedButton(
        //   child:Text("Elevated button",style: TextStyle(color: Colors.purple),),
        //      onPressed:()
        //     {
        //       print('Button Pressed');
        //
        //     },
        // body: OutlinedButton(
        //   child: Text("Button Pressed"),
        //   onPressed: ()
        //   {
        //     print("outlined Clicked");
        //   },
        // ),

      ),
    );

  }
}