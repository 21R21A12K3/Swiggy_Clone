import 'package:flutter/material.dart';
import 'items.dart';

class RestaurantCard extends StatefulWidget {
  final RestaurantItems restaurant;

  const RestaurantCard({super.key, required this.restaurant});

  @override
  State<RestaurantCard> createState() => _RestaurantCardState();
}

class _RestaurantCardState extends State<RestaurantCard> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Stack(
        children: [
          // 🔹 Card with top & side shadow
          PhysicalModel(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            elevation: 6, // shadow strength
            // ignore: deprecated_member_use
            shadowColor: Colors.grey.withOpacity(0.5),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: Container(
              padding: const EdgeInsets.all(8.0),
              margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 6),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // 🔹 Left: Image + Favorite + Banner
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            widget.restaurant.imageUrl,
                            width: 160,
                            height: 240,
                            fit: BoxFit.cover,
                          ),
                        ),
                        if (widget.restaurant.bannerText != null &&
                            widget.restaurant.bannerText!.isNotEmpty)
                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.redAccent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                widget.restaurant.bannerText!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                  fontFamily: 'poppins',
                                ),
                              ),
                            ),
                          ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                isFavorite = !isFavorite;
                              });
                            },
                            child: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: isFavorite
                                  ? Colors.pinkAccent
                                  : Colors.white,
                              size: 28,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(width: 5),

                    // 🔹 Right: Text
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (widget.restaurant.tag.isNotEmpty)
                              Row(
                                children: [
                                  const Icon(Icons.emoji_events,
                                      color: Colors.amber, size: 16),
                                  const SizedBox(width: 6),
                                  Text(
                                    widget.restaurant.tag,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'poppins',
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            const SizedBox(height: 6),
                            Text(
                              widget.restaurant.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontFamily: 'poppins',
                                fontSize: 19,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(Icons.star,
                                    color: Colors.green, size: 16),
                                const SizedBox(width: 2),
                                Text(
                                  "${widget.restaurant.rating}(${widget.restaurant.reviews})",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'poppins',
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  " • ${widget.restaurant.time}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'poppins',
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              widget.restaurant.cuisines,
                              style: const TextStyle(
                                  fontFamily: 'poppins', fontSize: 14),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              "${widget.restaurant.location} • ${widget.restaurant.distance}",
                              style: TextStyle(
                                fontFamily: 'poppins',
                                fontSize: 14,
                                color: Colors.grey[800],
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 🔹 3-dot Menu at top-right of card
          Positioned(
            top: 20,
            right: 20,
            child: Icon(
              Icons.more_vert,
              color: Colors.grey[700],
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}
