import 'package:flutter/material.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {"icon": Icons.phone_android, "title": "Phones"},
      {"icon": Icons.laptop, "title": "Laptops"},
      {"icon": Icons.headphones, "title": "Audio"},
      {"icon": Icons.watch, "title": "Watches"},
      {"icon": Icons.chair, "title": "Furniture"},
      {"icon": Icons.checkroom, "title": "Fashion"},
    ];

    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Container(
            width: 90,
            margin: const EdgeInsets.only(right: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.red.shade100,
                  child: Icon(
                    categories[index]["icon"] as IconData,
                    color: Colors.red,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  categories[index]["title"] as String,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}