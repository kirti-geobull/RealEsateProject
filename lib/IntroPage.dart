import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart%20';

import 'navigation.dart';

class IntroPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Intro"),

      ),
      body: Center(
        child: Column(
          children: [
            Text("Welcome",
              style: TextStyle(fontWeight: FontWeight.bold,fontSize: 34),
            ),

            SizedBox(height: 11,),

            ElevatedButton(
                onPressed: (){
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => Navigation_Page()

                  ),
              );

            }, child:Text('Next', style: TextStyle(backgroundColor: Colors.cyan),) )

          ],
        ),
      ),
    );
  }

}