import 'package:flutter/material.dart';

void main() {
  runApp(MyTextField());
}

class MyTextField extends StatelessWidget {

  var emailText=TextEditingController();
  var passText=TextEditingController();


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(

          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),

        ),
        home: Scaffold(
          appBar:AppBar(
            title: Text('Hello'),
          ),
        body: Center(child: Container(
            width: 300,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  keyboardType: TextInputType.phone,
                  controller:emailText ,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                        borderRadius:
                    BorderRadius.circular(11),
                    borderSide: BorderSide(color: Colors.orange,
                        width: 2)
                    ),

                enabledBorder:OutlineInputBorder(
                  borderRadius:BorderRadius.circular(11),
                  borderSide:BorderSide(
                    color:Colors.blue,
                    width: 2

                  )
                ),
                      disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide(
                        color: Colors.amber, width:2,
                      )
                ),
                    // suffixText: "Username exists",
                    suffixIcon: IconButton(
                        icon: Icon(Icons.remove_red_eye,color: Colors.amber,),
                    onPressed: () {
                    },
                    ),
                    prefixIcon: Icon(Icons.phone,color: Colors.pink ,)

                ),
                ),
                Container(height: 11,),
                  TextField(
                    controller: passText,
                    obscureText: true,
                    obscuringCharacter: '*',
                    decoration:InputDecoration(
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(11)
                      ),
                      
                    ),
                  ),
                ElevatedButton(onPressed:()
                {
                  String uEmail=emailText.text.toString();
                  String uPass=passText.text;

                  print("Email: $uEmail, Pass:$uPass");

                },child: Text(
                  'Login'
                ),)
              ],
            ),
                  ),
                  ),





    ),
    );


  }
}
