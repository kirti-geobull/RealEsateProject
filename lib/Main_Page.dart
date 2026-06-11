import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart%20';
import 'package:get/get.dart';

import 'Favourite.dart';
import 'RealEstateController.dart';
import 'RealEstatePage.dart';
import 'Search_Page.dart';
import 'SettingsPage.dart';


class MainPage extends StatelessWidget {
  MainPage({super.key});

  final controller = Get.find<RealEstateController>();

  final pages = [
    RealEstatePage(),
    SearchPage(),
    Favourite(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: IndexedStack(
          index: controller.selectedBottomNav.value,
          children: pages,
        ),

        bottomNavigationBar: Container(
          margin: const EdgeInsets.all(15),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
              )
            ],
          ),

          child: BottomNavigationBar(
            currentIndex: controller.selectedBottomNav.value,
            onTap: controller.changeBottomNav,

            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.transparent,
            elevation: 0,

            selectedItemColor: Colors.green,
            unselectedItemColor: Colors.grey,

            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: "Home",
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: "Search",
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.favorite),
                label: "Favourite",
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.settings),
                label: "Settings",
              ),
            ],
          ),
        ),
      );
    });
  }
}