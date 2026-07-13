import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../services/cart_service.dart';
import '../services/wishlist_service.dart';
import '../widgets/banner_slider.dart';
import '../widgets/category_section.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/product_card.dart';
import '../widgets/search_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchText = "";

  final List<Product> products = const [
    Product(
      name: "iPhone 15",
      price: "Rs. 320,000",
      image: "assets/images/iphone15.jpeg",
    ),
    Product(
      name: "Samsung S25",
      price: "Rs. 280,000",
      image: "assets/images/samsung.jpeg",
    ),
    Product(
      name: "Gaming Laptop",
      price: "Rs. 450,000",
      image: "assets/images/gaming_laptop.jpeg",
    ),
    Product(
      name: "AirPods Pro",
      price: "Rs. 85,000",
      image: "assets/images/airpods.jpeg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cartService = Provider.of<CartService>(context);
    final wishlistService = Provider.of<WishlistService>(context);

    final filteredProducts = products.where((product) {
      return product.name
          .toLowerCase()
          .contains(searchText.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchBarWidget(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),

            const SizedBox(height: 20),

            const BannerSlider(),

            const SizedBox(height: 20),

            const CategorySection(),

            const SizedBox(height: 20),

            const Text(
              "Featured Products",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Wrap(
              spacing: 15,
              runSpacing: 15,
              children: filteredProducts.map((product) {
                return ProductCard(
                  product: product,
                  name: product.name,
                  price: product.price,
                  image: product.image,

                  isFavorite:
                      wishlistService.isInWishlist(product),

                  onFavorite: () {
                    if (wishlistService.isInWishlist(product)) {
                      wishlistService.removeFromWishlist(product);
                    } else {
                      wishlistService.addToWishlist(product);
                    }
                  },

                  onAddToCart: () {
                    cartService.addToCart(product);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "${product.name} added to cart",
                        ),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}