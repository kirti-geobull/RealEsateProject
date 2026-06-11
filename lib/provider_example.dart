import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart%20';
import 'package:practice/Student_Page.dart';
import 'package:provider/provider.dart';

import 'Student_Provider.dart';


void main() {
  runApp(
      ChangeNotifierProvider(
          create: (_) => Student_Provider(),
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Student_Page(),
          ),
      ),
  );
}
class Provider_Example  extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Student_Page(),
    );
  }

}