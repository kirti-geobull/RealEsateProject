import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'Property_Model.dart';

class RealEstateController extends GetxController {

  /// Category Selection
  RxInt selectedCategory = 0.obs;

  /// Bottom Navigation Selection
  RxInt selectedBottomNav = 0.obs;

  /// Search Controller
  TextEditingController searchController = TextEditingController();

  RxList<String> categories = <String>[
    "All Properties",
    "Apartment",
    "Villa",
    "Duplex",
    "Farm House",
    "Pent House",
    "Office",
    "Shop",
  ].obs;

  RxList<Property> allProperties = <Property>[
    Property(
      image: "assets/images/house1.jpg",
      title: "Modern Villa",
      location: "Pune, India",
      price: "85,00,000",
      type: "Villa",
      bath:"2" ,
      bed: "3",
      area: "3000",
      isFavorite: false,
    ),
    Property(
      image: "assets/images/house2.jpg",
      title: "Luxury Apartment",
      location: "Mumbai, India",
      price: "1,20,00,000",
      type: "Apartment",
      bath:"4" ,
      bed: "3",
      area: "2700",
      isFavorite: false,
    ),
    Property(
      image: "assets/images/house3.png",
      title: "Duplex House",
      location: "Delhi, India",
      price: "2,00,00,000",
      type: "Duplex",
      bath:"5" ,
      bed: "4",
      area: "2500",
      isFavorite: false,
    ),
  ].obs;

  /// FILTER (CATEGORY + SEARCH)
  List<Property> get filteredProperties {
    List<Property> list = allProperties;

    /// CATEGORY FILTER
    if (selectedCategory.value != 0) {
      String selectedType = categories[selectedCategory.value];
      list = list.where((p) => p.type == selectedType).toList();
    }

    /// SEARCH FILTER
    String query = searchController.text.trim().toLowerCase();

    if (query.isNotEmpty) {
      list = list.where((p) {
        return p.title.toLowerCase().contains(query) ||
            p.location.toLowerCase().contains(query) ||
            p.type.toLowerCase().contains(query);
      }).toList();
    }

    return list;
  }

  /// FAVORITES
  List<Property> get favoriteProperties {
    return allProperties.where((p) => p.isFavorite).toList();
  }

  void changeCategory(int index) {
    selectedCategory.value = index;
    update();
  }

  void changeBottomNav(int index) {
    selectedBottomNav.value = index;
  }

  void toggleFavorite(Property property) {
    property.isFavorite = !property.isFavorite;
    update();
  }

  void removeFromFavorite(Property property) {
    property.isFavorite = false;
    update();
  }
}