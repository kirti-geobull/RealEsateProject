import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main()
{
  runApp(Form_Val());
}

class Form_Val extends StatefulWidget {

  @override
  State<Form_Val> createState() => _Form_Val();
}
class _Form_Val extends State<Form_Val>{
  final formKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {


    return MaterialApp(
      title: "Form Validation",

      home: Scaffold(
        appBar: AppBar(
          title: Text("Form Validation"),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Container(
              height: 300,
              width: 300,
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: "Name",
                      ),
                      validator: (value){
                        if(value==null || value.isEmpty)
                          {
                            return "Please enter you name";
                          }
                        return null;
                      },
                    ),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: "Email",
                      ),
                      validator: (value){
                        if(value==null || value.isEmpty)
                          {
                            return "Enter email";
                          }
                        if(!value.contains('@')){
                          return "Enter valid email";
                        }
                        return null;
                      },
                    ),
                    TextFormField(
                      decoration:InputDecoration(
                        labelText: "Password",
                      ),
                      validator: (value){
                        if(value==null || value.isEmpty)
                          {
                            return "Enter password";
                          }
                        if(value.length<6){
                          return "Password must be at least 6 characters";
                        }
                        return null;
                      }
                    ),
                    SizedBox(height: 20,),

                    TextFormField(
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: "Mobile number",
                        border: OutlineInputBorder()
                      ),
                      validator: (value){
                        if(value==null || value.isEmpty){
                          return "Please enter mobile number";
                        }

                        if(!RegExp(r'[0-9]{10}$').hasMatch(value)){
                          return "Enter a valid 10-digit number";
                        }
                        return null;
                      },
                    ),


                    ElevatedButton(onPressed: (){
                      if(formKey.currentState!.validate()){
                        print(("Form Submitted"));
                      }

                    },
                      child: Text("Submit"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        )



        ),
      );





  }


}


