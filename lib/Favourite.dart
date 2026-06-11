import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'RealEstateController.dart';

class Favourite  extends StatefulWidget{
  @override
  State<Favourite> createState()=>_Favourite(); 
  }
  class _Favourite extends State<Favourite> {

    final controller = Get.find<RealEstateController>();

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text("Favourite Properties"),
        ),
        body: GetBuilder<RealEstateController>
          (builder: (controller) {
          final favList = controller.favoriteProperties;
          if (favList.isEmpty) {
            return Center(
              child: Text("No Favourite Properties",
                style: TextStyle(fontSize: 18),),
            );
          }

          return ListView.builder(
            itemCount: favList.length,
            itemBuilder: (context, index) {
              final p = favList[index];
              return Container(
                margin: EdgeInsets.all(10),
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),

                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(p.image,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          p.title,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(p.location),
                        Text(p.price),
                      ],
                    ),
                    ),
                    IconButton(
                      icon: Icon(Icons.favorite),
                      color: Colors.red,
                      onPressed: () {
                        controller.toggleFavorite(p);
                      },
                    ),
                  ],
                ),
              );
            },
          );
        }
        ),
      );
    }
  }

