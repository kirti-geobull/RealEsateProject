import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const Date_Time());
}

class Date_Time extends StatefulWidget {
  const Date_Time({super.key});

  @override
  State<Date_Time> createState() => _DateTimeAppState();
}

class _DateTimeAppState extends State<Date_Time> {
  var time = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Hello'),
        ),
         body:Center(
           child: Column(
             children: [
               Text("Select Date"
               ),
               ElevatedButton(onPressed: () async {
                 DateTime? datePicked=await showDatePicker(
                     context: context,
                     initialDate: DateTime.now(),
                     firstDate: DateTime(2024),
                     lastDate: DateTime(2027));
                 if(datePicked!=null){
                   print('Date selected: ${datePicked.day}/${datePicked.month}/${datePicked.year}');
                 }
               },
                   child:Text('Show')
               ),
               ElevatedButton(onPressed: () async {
                 TimeOfDay? pickedTime= await showTimePicker(
                     context: context,
                     initialTime: TimeOfDay.now(),
                   initialEntryMode: TimePickerEntryMode.input
                 );
                 if(pickedTime!=null){
                   print('Time Selected: ${pickedTime.hour}:${pickedTime.minute}');
                 }

               },
                   child:Text('Select Time')
               ),

             ],
           ),
         )






        // Center(
        //   child: Container(
        //     width: 200,
        //     height: 200,
        //     child: Column(
        //       mainAxisAlignment: MainAxisAlignment.center,
        //       children: [
        //         // Text(
        //         //   'Current Time:${time.hour}:${time.minute}:${time.second}',
        //         // ),
        //         Text(
        //           'Current Time: ${DateFormat('MMMM').format(time)}',style:TextStyle(fontSize: 25),
        //   ),
                // ElevatedButton(
                //   onPressed: () {
                //     setState(() {
                //       time = DateTime.now();
                //     });
                //   },
                //   child:Text('Current Time'),
                // ),

            ),
          );
  }
}