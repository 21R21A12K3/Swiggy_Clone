// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'category_item.dart';

class CategoryList extends StatelessWidget {
  final String title;
  final List<CategoryItem> categories;

  const CategoryList({
    super.key,
    required this.title,
    required this.categories,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Text(
            title,
            style: const TextStyle(
                fontSize: 20,fontFamily: 'poppins', fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        SizedBox(
          height: 100, 
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            padding: const EdgeInsets.only(left: 18, right: 10),
            itemBuilder: (context, index) {
              final item = categories[index];
              return Container(
                width: 80,
                margin: const EdgeInsets.only(right: 14),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 28, 
                      backgroundColor: item.color.withOpacity(0.2),
                      child: Icon(item.icon, color: item.color, size: 28),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontFamily: 'poppins', fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
