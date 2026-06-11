import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main()
{
  runApp(Checkbox_Exa());
}

class Checkbox_Exa extends StatefulWidget {

  @override
  State<Checkbox_Exa> createState() => _Checkbox_ExaState();
}
class _Checkbox_ExaState extends State<Checkbox_Exa>{
  bool isChecked=false;
  bool isOn=false;
  String gender="Male";
  double sliderValue=50.0;
  String city= "Pune";
  Color boxColor=Colors.blue;
  @override
  Widget build(BuildContext context) {


    return MaterialApp(
      title: "Hello world",

      home: Scaffold(
        appBar: AppBar(
          title: Text("hello"),
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Checkbox(value: isChecked,
                    onChanged: (bool? value) {
                  setState(() {
                    isChecked=value!;
                  });
            
                }),
                Text("Accept terms & Condition "),
            
                SizedBox(height: 20,),
            
                Text(
                  isChecked ? "Accepted" : "Not Accepted",
                  style: TextStyle(fontSize: 20),
            
                ),
            
            
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Switch(value: isOn, onChanged: (value){
                    setState(() {
                      isOn=value;
                    });
                  }
                  ),
                ),
                Text(isOn ? "Switch is on": "Switch is off", style: TextStyle(fontSize: 20,color: Colors.blue),),
            
                RadioListTile<String>(
                    title: Text("Male"),
                    value: "Male",
                groupValue: gender,
                onChanged: (value){
                  setState(() {
                    gender=value!;
                  });
            
                }
                ),
            
                RadioListTile<String>(
                  title: Text("Female"),
                  value: "Female",
                groupValue: gender,
                onChanged: (value){
                  setState(() {
            
                    gender=value!;
                  });
            
                },
                ),
            
                TextField(
                  keyboardType: TextInputType.text,
                  inputFormatters: [
                    // FilteringTextInputFormatter.digitsOnly,
                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z]')
                    // LengthLimitingTextInputFormatter(10),
                    ),
                  ],
                ),
            
                Text(
                  "Value: ${sliderValue.toStringAsFixed(0)}",
                ),
            
                Slider(value: sliderValue,
                    min: 0.0,
                    max: 100.0,
                    onChanged: ( double newValue){
                    setState(() {
                      sliderValue=newValue;
                    });
                    },
                ),
            
                DropdownButton<String>
                  (value: city,
                    items: [
                      DropdownMenuItem(
                          value :"Pune",
                          child: Text("Pune")),
                      DropdownMenuItem(
                          value:"Mumbai",
                          child: Text("Mumbai")),
                      DropdownMenuItem(
                          value: "Baramati",
                          child: Text("Baramati")),
                      DropdownMenuItem(
                          value:"Phaltan"
                          ,child: Text("Phaltan")),
            
                    ],
                    onChanged: (value){
                    setState(() {
                      city=value!;
                    });
                    }),
                
                ExpansionTile(
                  leading: Icon(Icons.food_bank),
                  title: Text("Fruits"),
                children: [
                  ListTile(title: Text("Apple"),),
                  ListTile(title: Text("Orange"),),
                  ListTile(title: Text("Mango"),),
                ],),

                SizedBox(height: 20,),

                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    width: 200,
                    height: 100,
                    color: Colors.teal,
                  ),
                ),
                SizedBox(height: 20,),



                FractionallySizedBox(
                    widthFactor: 0.7,
                  child: Container(
                    width: 100,
                    height: 100,
                    color: Colors.green,
                  ),


                ),
                SizedBox(height: 20,),
                
                Column(
                  children: [
                    FloatingActionButton(
                      backgroundColor: Colors.orange,
                      onPressed: (){
                      print("Button clicked");
                    },
                        child:Icon(Icons.add,),

                   
                    ),
                    SizedBox(height: 20,),
                    FloatingActionButton(onPressed: (){
                      print("Button clicked");
                    },
                      child: Icon(Icons.edit),
                    ),

                    GestureDetector(
                      onTap: (){
                        setState(() {
                          boxColor=Colors.red;
                        });
                      },
                      child: Container(
                        width: 150,
                        height: 150,
                        color: boxColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20,),

                Card(
                  child: AspectRatio(aspectRatio: 16/9,
                  child: Image.network("https://picsum.photos/400/300",
                    fit: BoxFit.cover,
                  ),),
                ),

                // Opacity(opacity: 0.7,
                // child: Container(
                //   width: 100,
                //   height: 100,
                //   color:Colors.blue,
                // ),)

                AnimatedOpacity(opacity: 0.2, duration: Duration(seconds:7),
                  child: Container(
                    width: 100,
                    height: 100,
                    color: Colors.red,
                  )
                ),



            ],
              
              
            
                  ),
          ),
    ),
      ),
    );





  }


}


