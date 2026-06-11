import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart%20';
import 'package:get/get.dart';
import 'package:practice/LibraryPage.dart';

void main(){
  runApp(GetMaterialApp(
    debugShowCheckedModeBanner: false,

    theme: ThemeData(
      useMaterial3: true,
    ),

    home: Library_Page(),

  ),
  );
}
