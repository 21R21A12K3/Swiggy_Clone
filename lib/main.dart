import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter/services.dart';
import 'package:swiggy/item_card.dart';
import 'package:swiggy/items.dart';
import 'package:swiggy/navigationbar.dart';
import 'restaurant_list.dart';
import 'restaurant_item.dart';
import 'category_list.dart';
import 'category_item.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.blue[400],
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Swiggy',
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  // Replace with asset/network image widgets for production
  final List<IconData> leftIcons = [
    Icons.local_dining, // KFC
    Icons.local_pizza, // Pizza Hut
    Icons.fastfood, // McD
  ];
  final List<IconData> rightIcons = [
    Icons.local_pizza, // Domino's
    Icons.lunch_dining, // BurgerKing
    Icons.ramen_dining, // Subway
  ];
  // Sample Data
  final List<RestaurantItem> popularItems = [
    RestaurantItem(
      name: "Hyderabadi Biryani",
      imageUrl:
          "https://www.themealdb.com/images/media/meals/xrttsx1487339558.jpg",
      category: "Biryani, Indian",
      price: "₹249",
      rating: "4.5",
      deliveryTime: "30 mins",
    ),
    RestaurantItem(
      name: "Margherita Pizza",
      imageUrl:
          "https://www.themealdb.com/images/media/meals/x0lk931587671540.jpg",
      category: "Italian, Pizza",
      price: "₹199",
      rating: "4.4",
      deliveryTime: "25 mins",
    ),
    RestaurantItem(
      name: "Veggie Burger",
      imageUrl:
          "https://www.themealdb.com/images/media/meals/xr0n4r1576788363.jpg",
      category: "Fast Food, Burger",
      price: "₹149",
      rating: "4.2",
      deliveryTime: "20 mins",
    ),
    RestaurantItem(
      name: "Chicken Shawarma",
      imageUrl:
          "https://www.themealdb.com/images/media/meals/kcv6hj1598733479.jpg",
      category: "Lebanese, Grill",
      price: "₹179",
      rating: "4.3",
      deliveryTime: "22 mins",
    ),
    RestaurantItem(
      name: "Paneer Butter Masala",
      imageUrl:
          "https://www.themealdb.com/images/media/meals/uwxusv1487344500.jpg",
      category: "Indian, Curry",
      price: "₹229",
      rating: "4.6",
      deliveryTime: "28 mins",
    ),
    RestaurantItem(
      name: "Veg Hakka Noodles",
      imageUrl: "https://www.themealdb.com/images/media/meals/1529446137.jpg",
      category: "Chinese, Noodles",
      price: "₹159",
      rating: "4.1",
      deliveryTime: "20 mins",
    ),
    RestaurantItem(
      name: "Subway Sandwich",
      imageUrl:
          "https://www.themealdb.com/images/media/meals/utxqpt1511639216.jpg",
      category: "Sandwich, Healthy",
      price: "₹199",
      rating: "4.5",
      deliveryTime: "18 mins",
    ),
    RestaurantItem(
      name: "Chocolate Donuts",
      imageUrl:
          "https://www.themealdb.com/images/media/meals/vvpprx1487325699.jpg",
      category: "Desserts, Bakery",
      price: "₹129",
      rating: "4.7",
      deliveryTime: "15 mins",
    ),
    RestaurantItem(
      name: "Butter Naan",
      imageUrl:
          "https://www.themealdb.com/images/media/meals/58oia61564916529.jpg",
      category: "Indian, Bread",
      price: "₹59",
      rating: "4.3",
      deliveryTime: "12 mins",
    ),
    RestaurantItem(
      name: "Chicken Curry",
      imageUrl: "https://www.themealdb.com/images/media/meals/1529444113.jpg",
      category: "Indian, Non-Veg",
      price: "₹249",
      rating: "4.4",
      deliveryTime: "30 mins",
    ),
  ];

  // Another list
  final List<RestaurantItem> trendingItems = [
    RestaurantItem(
      name: "Pasta Alfredo",
      imageUrl:
          "https://www.themealdb.com/images/media/meals/ryppsv1511815505.jpg",
      category: "Italian, Pasta",
      price: "₹219",
      rating: "4.6",
      deliveryTime: "22 mins",
    ),
    RestaurantItem(
      name: "Mutton Biryani",
      imageUrl:
          "https://www.themealdb.com/images/media/meals/xrttsx1487339558.jpg",
      category: "Indian, Biryani",
      price: "₹299",
      rating: "4.7",
      deliveryTime: "32 mins",
    ),
    RestaurantItem(
      name: "Paneer Tikka",
      imageUrl:
          "https://www.themealdb.com/images/media/meals/qrqywr1503066605.jpg",
      category: "Indian, Tandoor",
      price: "₹239",
      rating: "4.5",
      deliveryTime: "25 mins",
    ),
    RestaurantItem(
      name: "Fried Rice",
      imageUrl: "https://www.themealdb.com/images/media/meals/1529443236.jpg",
      category: "Chinese, Rice",
      price: "₹159",
      rating: "4.2",
      deliveryTime: "20 mins",
    ),
    RestaurantItem(
      name: "Chicken Kebab",
      imageUrl:
          "https://www.themealdb.com/images/media/meals/wyxwsp1486979827.jpg",
      category: "Indian, Grill",
      price: "₹199",
      rating: "4.4",
      deliveryTime: "24 mins",
    ),
    RestaurantItem(
      name: "Spring Rolls",
      imageUrl:
          "https://www.themealdb.com/images/media/meals/58oia61564916529.jpg",
      category: "Chinese, Starter",
      price: "₹139",
      rating: "4.1",
      deliveryTime: "18 mins",
    ),
    RestaurantItem(
      name: "Brownie",
      imageUrl:
          "https://images.unsplash.com/photo-1600891964599-f61ba0e24092?auto=format&fit=crop&w=400&q=80",
      category: "Dessert, Cake",
      price: "₹149",
      rating: "4.8",
      deliveryTime: "20 mins",
    ),

    RestaurantItem(
      name: "Veggie Salad",
      imageUrl: "https://www.themealdb.com/images/media/meals/1548772327.jpg",
      category: "Healthy, Salad",
      price: "₹149",
      rating: "4.5",
      deliveryTime: "15 mins",
    ),
    RestaurantItem(
      name: "Ice Cream Sundae",
      imageUrl:
          "https://www.themealdb.com/images/media/meals/rvxxuy1468312893.jpg",
      category: "Desserts",
      price: "₹129",
      rating: "4.8",
      deliveryTime: "10 mins",
    ),
    RestaurantItem(
      name: "Fish Curry",
      imageUrl: "https://www.themealdb.com/images/media/meals/1520084413.jpg",
      category: "Seafood, Indian",
      price: "₹289",
      rating: "4.6",
      deliveryTime: "28 mins",
    ),
  ];

  final List<CategoryItem> categories = [
    CategoryItem(icon: LucideIcons.pizza, name: "Pizza"),
    CategoryItem(icon: LucideIcons.croissant, name: "croissant"),
    CategoryItem(icon: LucideIcons.salad, name: "Salad"),
    CategoryItem(icon: LucideIcons.ice_cream_cone, name: "Desserts"),
    CategoryItem(icon: LucideIcons.coffee, name: "Beverages"),
    CategoryItem(icon: LucideIcons.hamburger, name: "Burgers"),
    CategoryItem(icon: LucideIcons.fish, name: "Seafood"),
    CategoryItem(icon: LucideIcons.salad, name: "Salads"),
    CategoryItem(icon: LucideIcons.cookie, name: "Snacks"),
    CategoryItem(icon: LucideIcons.dessert, name: "Bakery"),
  ];

  final List<RestaurantItems> restaurants = [
    // Existing ones (Burger, Biryani, Pizza, Shawarma, etc.) ...

    // 🍝 Pasta Alfredo
    RestaurantItems(
      imageUrl:
          "https://www.themealdb.com/images/media/meals/ustsqw1468250014.jpg",
      tag: "60% OFF up to ₹120",
      name: "Pasta House",
      rating: 4.4,
      reviews: "9K",
      time: "25-30 min",
      cuisines: "Italian, Pasta",
      location: "Madhapur",
      distance: "6.3 km",
      bannerText: "60% OFF",
    ),

    // 🌮 Tacos
    RestaurantItems(
      imageUrl:
          "https://www.themealdb.com/images/media/meals/ypxvwv1505333929.jpg",
      tag: "All items at ₹59",
      name: "Mexican Tacos",
      rating: 4.2,
      reviews: "12K",
      time: "22-28 min",
      cuisines: "Mexican, Fast Food",
      location: "Kothaguda",
      distance: "7.0 km",
      bannerText: "UPTO 120",
    ),

    // 🐟 Fish Curry
    RestaurantItems(
      imageUrl: "https://www.themealdb.com/images/media/meals/1520084413.jpg",
      tag: "Free Delivery",
      name: "Coastal Delight",
      rating: 4.3,
      reviews: "5K",
      time: "35-40 min",
      cuisines: "Seafood, South Indian",
      location: "Kompally",
      distance: "11.1 km",
      bannerText: "20% OFF",
    ),

    // 🥗 Caesar Salad
    RestaurantItems(
      imageUrl:
          "https://www.themealdb.com/images/media/meals/llcbn01574260722.jpg",
      tag: "Flat 50% OFF",
      name: "Green Bowl",
      rating: 4.6,
      reviews: "7K",
      time: "15-20 min",
      cuisines: "Healthy, Salads",
      location: "Madhapur",
      distance: "5.8 km",
      bannerText: "70% OFF",
    ),

    // 🍤 Prawns Fry
    RestaurantItems(
      imageUrl: "https://www.themealdb.com/images/media/meals/1525873040.jpg",
      tag: "Buy 1 Get 1",
      name: "Andhra Ruchulu",
      rating: 4.5,
      reviews: "14K",
      time: "28-35 min",
      cuisines: "Andhra, Seafood",
      location: "LB Nagar",
      distance: "3.8 km",
      bannerText: "₹100 OFF",
    ),

    // 🥟 Momos
    RestaurantItems(
      imageUrl: "https://www.themealdb.com/images/media/meals/1529444830.jpg",
      tag: "All items at ₹99",
      name: "Wow! Momos",
      rating: 4.1,
      reviews: "16K",
      time: "20-25 min",
      cuisines: "Tibetan, Chinese",
      location: "Ameerpet",
      distance: "4.9 km",
      bannerText: "30% OFF",
    ),

    // 🍛 Butter Chicken
    RestaurantItems(
      imageUrl:
          "https://www.themealdb.com/images/media/meals/wyxwsp1486979827.jpg",
      tag: "Flat ₹150 OFF",
      name: "Wow Tandoor",
      rating: 4.7,
      reviews: "21K",
      time: "30-35 min",
      cuisines: "Punjabi, North Indian",
      location: "Begumpet",
      distance: "8.3 km",
      bannerText: "AT ₹119",
    ),

    // 🥖 Garlic Bread
    RestaurantItems(
      imageUrl:
          "https://www.themealdb.com/images/media/meals/xqvyqr1511638875.jpg",
      tag: "All items at ₹59",
      name: "Oven Story",
      rating: 4.0,
      reviews: "10K",
      time: "18-22 min",
      cuisines: "Italian, Snacks",
      location: "Habsiguda",
      distance: "2.7 km",
      bannerText: "60% OFF",
    ),

    // 🍨 Ice Cream Sundae
    RestaurantItems(
      imageUrl: "https://www.themealdb.com/images/media/meals/1550441882.jpg",
      tag: "60% OFF up to ₹200",
      name: "Cream Stone",
      rating: 4.8,
      reviews: "25K",
      time: "15-20 min",
      cuisines: "Desserts, Ice Cream",
      location: "Hitech City",
      distance: "6.9 km",
      bannerText: "₹120 OFF",
    ),

    // 🥩 Steak
    RestaurantItems(
      imageUrl:
          "https://www.themealdb.com/images/media/meals/yyrrxr1511816289.jpg",
      tag: "Exclusive Deal",
      name: "BBQ Nation",
      rating: 4.6,
      reviews: "13K",
      time: "40-45 min",
      cuisines: "Grill, Continental",
      location: "Banjara Hills",
      distance: "9.0 km",
      bannerText: "10% OFF",
    ),
  ];

  HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIdx = 1;
  bool is10MinDelivery = false;
  String currentTitle = "Popular Restaurants";
  late List<RestaurantItem> currentItems;
  @override
  void initState() {
    super.initState();
    currentItems = List.from(
      widget.popularItems,
    ); // use your global popularItems
  }

  void toggle10MinDelivery() {
    setState(() {
      is10MinDelivery = !is10MinDelivery;
      if (is10MinDelivery) {
        currentTitle = "10 Mins Delivery";
        currentItems = widget.popularItems.where((item) {
          final price = int.tryParse(item.price.replaceAll("₹", ""));
          return price != null && price < 200; // returns a bool
        }).toList();
      } else {
        currentTitle = "Popular Restaurants";
        currentItems = List.from(widget.popularItems);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // keep scaffold white
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // 🔹 Blue background until ORDER NOW
              Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: Colors.blue[400],
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(36),
                    bottomRight: Radius.circular(36),
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                child: Column(
                  children: [
                    // 🔸 Location Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.navigation,
                              color: Colors.orange,
                              size: 24,
                            ),
                            const SizedBox(width: 6),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: const [
                                    Text(
                                      '65',
                                      style: TextStyle(
                                        fontFamily: 'poppins',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 19,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Icon(
                                      Icons.arrow_drop_down,
                                      color: Colors.black,
                                    ),
                                  ],
                                ),
                                const Text(
                                  'Hyderabad, Telangana, India',
                                  style: TextStyle(
                                    fontFamily: 'poppins',
                                    color: Colors.black87,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        CircleAvatar(
                          backgroundColor: Colors.blue[800],
                          radius: 20,
                          child: const Icon(Icons.person, color: Colors.white),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // 🔸 Search Row  Veg Filter
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 52,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                const SizedBox(width: 14),
                                const Icon(Icons.search, color: Colors.grey),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    "Search for 'Biryani'",
                                    style: TextStyle(
                                      color: Colors.grey[700],
                                      fontFamily: 'poppins',
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                const Icon(
                                  Icons.mic,
                                  color: Colors.orange,
                                  size: 25,
                                ),
                                const SizedBox(width: 14),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          height: 52,
                          width: 64,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text(
                                "VEG",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'poppins',
                                  fontSize: 15,
                                ),
                              ),
                              SizedBox(height: 4),
                              Icon(
                                Icons.radio_button_checked,
                                color: Colors.green,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // 🔸 Brand Icons Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: widget.leftIcons
                              .map(
                                (icon) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                  ),
                                  child: CircleAvatar(
                                    backgroundColor: Colors.white,
                                    radius: 18,
                                    child: Icon(
                                      icon,
                                      color: Colors.red,
                                      size: 22,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                        Row(
                          children: widget.rightIcons
                              .map(
                                (icon) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                  ),
                                  child: CircleAvatar(
                                    backgroundColor: Colors.white,
                                    radius: 18,
                                    child: Icon(
                                      icon,
                                      color: Colors.green,
                                      size: 22,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    // 🔸 Title  Subtitle
                    const Text(
                      "Meals at just ₹99",
                      style: TextStyle(
                        fontSize: 27,
                        fontFamily: 'poppins',
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 7),
                    const Text(
                      "from your favorite brands",
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'poppins',
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // 🔸 Order Now Button
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: () {},
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          "ORDER NOW",
                          style: TextStyle(
                            color: Colors.blue[700],
                            fontFamily: 'poppins',
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),

              // 🔹 Other Sections (offers, restaurants, etc.)
              Padding(
                padding: const EdgeInsets.only(top: 22, left: 18, right: 18),
                child: Container(
                  height: 46,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      // 🔹 First button
                      Expanded(
                        child: GestureDetector(
                          onTap: toggle10MinDelivery,
                          child: Container(
                            decoration: BoxDecoration(
                              color: !is10MinDelivery
                                  ? Colors.white
                                  : Colors.grey[100],
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Center(
                              child: Text(
                                "MIN Rs. 100 OFF",
                                style: TextStyle(
                                  color: !is10MinDelivery
                                      ? Colors.orange[700]
                                      : Colors.grey[700],
                                  fontFamily: 'poppins',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      // 🔹 Second button
                      Expanded(
                        child: GestureDetector(
                          onTap: toggle10MinDelivery,
                          child: Container(
                            decoration: BoxDecoration(
                              color: is10MinDelivery
                                  ? Colors.white
                                  : Colors.grey[100],
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Center(
                              child: Text(
                                "10 MINS DELIVERY",
                                style: TextStyle(
                                  color: is10MinDelivery
                                      ? Colors.orange[700]
                                      : Colors.grey[700],
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'poppins',
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 10),
              RestaurantList(title: currentTitle, items: currentItems),

              SizedBox(height: 10),
              RestaurantList(
                title: "Trending Now",
                items: widget.trendingItems,
              ),
              SizedBox(height: 20),
              CategoryList(
                title: "What's in your mind",
                categories: widget.categories,
              ),
              const SizedBox(height: 10),

              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  children: [
                    _buildChip(Icons.filter_list, "Filter"),
                    _buildChip(Icons.sort, "Sort By"),
                    _buildChip(null, "Food in 10 mins"),
                    _buildChip(null, "Offers"),
                    _buildChip(null, "₹600 - ₹4000"),
                    _buildChip(null, "Non-Veg"),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Add below filter chips section
              LayoutBuilder(
                builder: (context, constraints) {
                  // Decide number of columns based on screen width
                  int getCrossAxisCount(BuildContext context) {
                    double width = MediaQuery.of(context).size.width;

                    if (width < 600) {
                      return 1; // 📱 Mobile → 2 per row
                    } else if (width < 1200) {
                      return 2; // 💻 Small Tablet → 3 per row
                    } else {
                      return 3; // 🖥️ Web/Large screen → 4 per row
                    }
                  }

                  return GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: widget.restaurants.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: getCrossAxisCount(context),
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.5, // adjust card width/height ratio
                    ),
                    itemBuilder: (context, index) {
                      final item = widget.restaurants[index];
                      return RestaurantCard(restaurant: item);
                    },
                  );
                },
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIdx,
        onTapped: (idx) {
          setState(() => _selectedIdx = idx);
        },
      ),
    );
  }

  Widget _buildChip(IconData? icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          if (icon != null) Icon(icon, size: 18, color: Colors.black87),
          if (icon != null) const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              fontFamily: 'poppins',
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
