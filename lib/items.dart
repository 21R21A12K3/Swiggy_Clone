// restaurant_item.dart

class RestaurantItems {
  final String imageUrl;
  final String tag;
  final String name;
  final double rating;
  final String reviews;
  final String time;
  final String cuisines;
  final String location;
  final String distance;
  final String? bannerText;

  RestaurantItems({
    required this.imageUrl,
    required this.tag,
    required this.name,
    required this.rating,
    required this.reviews,
    required this.time,
    required this.cuisines,
    required this.location,
    required this.distance,
    this.bannerText,
  });
}
