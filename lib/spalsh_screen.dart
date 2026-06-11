import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart%20';

import 'navigation.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 5),(){
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>Navigation_Page(),
      ));
      
    });
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: Container(
          color: Colors.blue,
          child: Text('Classico',style: TextStyle(
            fontSize: 34,fontWeight:
          FontWeight.bold,
              color: Colors.white),
        ),
        ),
      ),
    );

  }
}