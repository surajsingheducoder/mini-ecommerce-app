import 'package:flutter/material.dart';
import '../models/product_model.dart';

enum SortType {
  name,
  category,
  priceLowHigh,
  priceHighLow
}

class SearchProvider extends ChangeNotifier {

  String query = "";

  SortType sortType = SortType.name;

  List<ProductModel> allProducts = [];

  List<ProductModel> filteredProducts = [];

  List<ProductModel> recentViewed = [];

  List<String> popularSearches = [
    "Jacket",
    "Shirt",
    "Shoes",
    "T-Shirt",
    "Watch",
    "Bag"
  ];


  void setProducts(List<ProductModel> products) {
    allProducts = products;
    filteredProducts = products;
    notifyListeners();
  }


  void search(String value) {

    query = value;

    if (query.isEmpty) {
      filteredProducts = [];
    } else {
      filteredProducts = allProducts.where((p) {

        return p.title.toLowerCase().contains(query.toLowerCase()) ||
            p.category.toLowerCase().contains(query.toLowerCase());

      }).toList();

      _sortProducts();
    }

    notifyListeners();
  }


  void changeSort(SortType type) {
    sortType = type;
    _sortProducts();
    notifyListeners();
  }

  void _sortProducts() {

    switch (sortType) {

      case SortType.name:
        filteredProducts.sort((a, b) => a.title.compareTo(b.title));
        break;

      case SortType.category:
        filteredProducts.sort((a, b) => a.category.compareTo(b.category));
        break;

      case SortType.priceLowHigh:
        filteredProducts.sort((a, b) => a.price.compareTo(b.price));
        break;

      case SortType.priceHighLow:
        filteredProducts.sort((a, b) => b.price.compareTo(a.price));
        break;
    }
  }


  void addRecentViewed(ProductModel product) {

    recentViewed.remove(product);
    recentViewed.insert(0, product);

    if (recentViewed.length > 10) {
      recentViewed.removeLast();
    }

    notifyListeners();
  }

  void removeRecent(ProductModel product) {
    recentViewed.remove(product);
    notifyListeners();
  }

  void clearRecent() {
    recentViewed.clear();
    notifyListeners();
  }

  void clearSearch() {
    query = "";
    filteredProducts = [];
    notifyListeners();
  }
}
