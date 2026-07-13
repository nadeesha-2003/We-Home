import 'package:flutter/material.dart';

class BannerSlider extends StatelessWidget {
  const BannerSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final banners = [
      {
        "title": "🔥 Big Sale",
        "subtitle": "Up to 50% OFF",
        "color": Colors.red,
      },
      {
        "title": "📱 New Arrivals",
        "subtitle": "Latest Smartphones",
        "color": Colors.blue,
      },
      {
        "title": "💻 Gaming Deals",
        "subtitle": "Best Laptops Available",
        "color": Colors.green,
      },
    ];

    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: banners.length,
        itemBuilder: (context, index) {
          final banner = banners[index];

          return Container(
            width: 320,
            margin: const EdgeInsets.only(right: 15),
            decoration: BoxDecoration(
              color: banner["color"] as Color,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    banner["title"] as String,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    banner["subtitle"] as String,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}