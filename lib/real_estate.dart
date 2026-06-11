import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:practice/Favourite.dart';
import 'package:practice/RealEstateController.dart';
import 'package:practice/Search_Page.dart';

import 'Main_Page.dart';
import 'RealEstatePage.dart';

void main() {
  Get.put(RealEstateController());

  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainPage(),
    ),
  );
}