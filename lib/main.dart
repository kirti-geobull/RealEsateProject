import 'package:flutter/material.dart';
import 'package:practice/DrawerNavigation.dart';
import 'package:practice/IntroPage.dart';
import 'package:practice/ProfilePage.dart';
import 'package:practice/TabNavigation.dart';
import 'package:practice/callbackfunction.dart';
import 'package:practice/customwidgets.dart';
import 'package:practice/date_time.dart';
import 'package:practice/homepage.dart';
import 'package:practice/spalsh_screen.dart';
import 'package:practice/stack_widgets.dart';
// import 'package:practice/card_widget.dart';
import 'package:practice/textfield.dart';
import 'package:intl/intl.dart';
import 'package:practice/gridview.dart';
import 'package:practice/widgets/rounded_btn.dart';
import 'package:practice/checkbox.dart';
import 'package:practice/scrollview_listview.dart';

import 'Bottom_Navigation.dart';
import 'form_email_validation.dart';
import 'login_Page.dart';
import 'navigation.dart';
import 'new_customwidgets.dart' show new_custom_widgets;


// import 'circular_avatar.dart';
// import 'fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
      //   textTheme: TextTheme(
      //     headLine1:TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
      //   )
      ),
      // home: Circular_Avatar(),
      //   home:DrawerNavigation(),
    );


        //Creating new custom widgets
    //   home:Scaffold(
    //     appBar: AppBar(
    //       title: Text("Custome Button"),
    //     ),
    //   body: Center(
    //   child:Column(
    //     children: [
    //       Container(
    //         width: 140,
    //         child: RoundedButton(
    //             btnName: 'Login',
    //             icon: Icon(Icons.lock),
    //             callback: (){
    //           print('Logged in!!');
    //         },
    //         ),
    //       ),
    //     SizedBox(height: 20,),
    //
    //     Container(
    //       width: 150,
    //       height: 50,
    //       child: RoundedButton(btnName: 'Press',
    //       callback: () {
    //         print('Playing..');
    //       },
    //         bgcolor: Colors.orange,
    //       ),
    //     ),
    //     ],
    //
    //   ),
    //
    //   )
    //   ),
    // );

  }
}
