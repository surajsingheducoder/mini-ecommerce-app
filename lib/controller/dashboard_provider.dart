import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';

class DashboardProvider extends ChangeNotifier {

  final ApiService _api = ApiService();

  List<String> categories = [];
  List<ProductModel> products = [];

  String selectedCategory = "all";

  bool isLoadingCategories = true;
  bool isLoadingProducts = true;


  Future<void> loadCategories() async {

    isLoadingCategories = true;
    notifyListeners();

    categories = await _api.getCategories();

    isLoadingCategories = false;
    notifyListeners();
  }

  Future<void> loadAllProducts() async {

    isLoadingProducts = true;
    notifyListeners();

    products = await _api.getAllProducts();

    selectedCategory = "all";

    isLoadingProducts = false;
    notifyListeners();
  }


  void selectCategory(String category) {
    selectedCategory = category;
    notifyListeners();
  }

  void resetCategory() {
    selectedCategory = "all";
    notifyListeners();
  }
}

