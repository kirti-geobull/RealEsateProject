import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practice/Favourite.dart';
import 'package:practice/Property_Details_Page.dart';
import 'package:practice/Search_Page.dart';
import 'RealEstateController.dart';

class RealEstatePage extends StatefulWidget {
  RealEstatePage({super.key});

  @override
  State<RealEstatePage> createState()=>_RealEstatePageState();

}
class _RealEstatePageState extends State<RealEstatePage> {

  final RealEstateController controller =
  Get.find<RealEstateController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F5F3),


      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const SizedBox(height: 10),

                /// HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Dreams Find",
                          style: TextStyle(
                            fontSize: 22,
                          ),
                        ),
                        Text(
                          "Home",
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    Row(
                      children: [

                        CircleAvatar(
                          radius: 25,
                          child: ClipOval(
                            child: Image.asset("assets/images/profile.jpg",
                              width: 50,
                              height: 50,
                              fit: BoxFit.fitHeight,
                            ),
                          ),
                        ),

                        Container(
                          height: 45,
                          width: 45,
                          decoration:
                          const BoxDecoration(color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.notifications_none,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// SEARCH
                Container(
                  height: 55,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.circular(15),
                  ),
                  child:  TextField(
                    controller: controller.searchController,

                    onChanged: (value){
                      controller.update();
                    },
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      prefixIcon:
                      Icon(Icons.search),
                      contentPadding: EdgeInsets.symmetric(vertical: 18),
                      hintText:
                      "Search for the home where love begins...",
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// CATEGORY CHIPS
                GetBuilder<RealEstateController>(
                  builder: (controller) {
                    return SizedBox(
                      height: 50,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.categories.length,
                        separatorBuilder: (_, __) =>
                        const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          bool isSelected =
                              controller.selectedCategory.value == index;

                          return GestureDetector(
                            onTap: () {
                              controller.changeCategory(index);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Colors.green
                                    : Colors.white,
                                borderRadius:
                                BorderRadius.circular(25),
                              ),
                              child: Text(
                                controller.categories[index],
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),


                const SizedBox(height: 20),

               ///card of images

                GetBuilder<RealEstateController>(
                    builder: (controller) {
                      return SizedBox(
                        height: 280,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: controller.filteredProperties.length,
                          itemBuilder: (context, index) {
                            final p = controller.filteredProperties[index];


                            return GestureDetector(
                              onTap: (){
                                Get.to(()=>PropertyDetailsPage(property: p));
                              },
                                child: Container(
                              width: MediaQuery
                                  .of(context)
                                  .size
                                  .width * 0.85,
                              margin: const EdgeInsets.only(right: 15),

                              child: Column(
                                children: [

                                  /// IMAGE + FAVOURITE ICON
                                  Stack(
                                    clipBehavior: Clip.none,
                                    children: [

                                      /// IMAGE
                                      Container(
                                        height: 240,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(30),
                                          image: DecorationImage(
                                            image: AssetImage(p.image),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),

                                      /// FAVORITE ICON
                                      Positioned(
                                        top: 15,
                                        right: 15,
                                        child: GestureDetector(
                                          onTap: () => controller.toggleFavorite(p),
                                          child: Container(
                                            padding: const EdgeInsets.all(8),
                                            decoration: const BoxDecoration(
                                              color: Colors.white,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(
                                              p.isFavorite
                                                  ? Icons.favorite
                                                  : Icons.favorite_border,
                                              color: Colors.red,
                                              size: 18,
                                            ),
                                          ),
                                        ),
                                      ),

                                      /// FLOATING INFO CARD (LIKE IMAGE)
                                      Positioned(
                                        bottom: -22,
                                        left: 23,
                                        right: 23,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 12),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(10),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.green.withOpacity(0.12),
                                                blurRadius: 20,
                                                offset: const Offset(0, 6),
                                              )
                                            ],
                                          ),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                              _info(Icons.bed, "${p.bed} Bed"),
                                              _info(Icons.bathtub, "${p.bath} Bath"),
                                              _info(Icons.square_foot, "${p.area} Sqft"),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                                ),
                            );
                          },
                        ),
                      );
                    },
                ),

                /// TITLE
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: const [

                    Text(
                      "Featured Properties",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    Text(
                      "See More",
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                /// PROPERTY LIST
                Obx(() {
                  return ListView.builder(
                    shrinkWrap: true,
                    // physics:
                    // const NeverScrollableScrollPhysics(),
                    itemCount: controller
                        .filteredProperties
                        .length,
                    itemBuilder:
                        (context, index) {
                      final p = controller
                          .filteredProperties[index];

                      return Container(
                        margin:
                        const EdgeInsets.only(
                            bottom: 15),
                        padding:
                        const EdgeInsets.all(
                            12),
                        decoration:
                        BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                          BorderRadius
                              .circular(20),
                        ),
                        child: Row(
                          children: [

                            ClipRRect(
                              borderRadius:
                              BorderRadius
                                  .circular(
                                  15),
                              child: Image.asset(
                                p.image,
                                height: 100,
                                width: 110,
                                fit: BoxFit.cover,
                              ),
                            ),

                            const SizedBox(
                                width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                                children: [

                                  Text(
                                    p.title,
                                    style:
                                    const TextStyle(
                                      fontSize:
                                      18,
                                      fontWeight:
                                      FontWeight
                                          .bold,
                                    ),
                                  ),

                                  const SizedBox(
                                      height:
                                      4),

                                  Text(
                                    p.location,
                                    style:
                                    const TextStyle(
                                      color:
                                      Colors
                                          .grey,
                                    ),
                                  ),

                                  const SizedBox(
                                      height:
                                      8),

                                  Text(
                                    "₹ ${p.price}",
                                    style:
                                    const TextStyle(
                                      color:
                                      Colors
                                          .green,
                                      fontWeight:
                                      FontWeight
                                          .bold,
                                    ),
                                  ),

                                  const SizedBox(
                                      height:
                                      8),

                                  Row(
                                    children: [
                                      Icon(Icons.bed, size: 16),
                                      const SizedBox(width: 4),
                                      Text(p.bed),

                                      const SizedBox(width: 12),

                                      Icon(Icons.bathtub, size: 16),
                                      const SizedBox(width: 4),
                                      Text(p.bath),

                                      const SizedBox(width: 12),

                                      Icon(Icons.square_foot, size: 16),
                                      const SizedBox(width: 4),
                                      Text(p.area),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const Icon(
                              Icons.favorite_outline_sharp,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget _info(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: Colors.grey),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}



class PropertyInfo extends StatelessWidget {
  final IconData icon;
  final String text;

  const PropertyInfo({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: Colors.grey,
        ),
        const SizedBox(width: 5),
        Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}