import 'package:flutter/material.dart';
import '../models/product.dart';

class WishlistService extends ChangeNotifier {
  final List<Product> _wishlistItems = [];

  List<Product> get wishlistItems => _wishlistItems;

  void addToWishlist(Product product) {
    if (!_wishlistItems.contains(product)) {
      _wishlistItems.add(product);
      notifyListeners();
    }
  }

  void removeFromWishlist(Product product) {
    _wishlistItems.remove(product);
    notifyListeners();
  }

  bool isInWishlist(Product product) {
    return _wishlistItems.contains(product);
  }

  int get wishlistCount => _wishlistItems.length;
}