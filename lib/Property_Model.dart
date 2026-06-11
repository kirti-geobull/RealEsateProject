class Property {
  final String image;
  final String title;
  final String location;
  final String price;
  final String type;
   bool isFavorite;
  final String bath;
  final String bed;
  final String area;

  Property({
    required this.image,
    required this.title,
    required this.location,
    required this.price,
    required this.type,
    required this.bath,
    required this.bed,
    required this.area,
    this.isFavorite=false,
  });
}