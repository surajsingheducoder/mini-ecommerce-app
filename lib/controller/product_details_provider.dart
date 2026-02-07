import 'package:flutter/material.dart';
import '../services/product_api.dart';

class ProductDetailsProvider with ChangeNotifier {

  final ProductService _service = ProductService();

  Map<String, dynamic>? product;
  bool isLoading = false;

  int quantity = 1;
  int selectedColor = 0;

  final List<Color> colors = [
    Colors.grey,
    Colors.orange,
    Colors.red,
    Colors.blue,
    Colors.teal
  ];

  Future<void> loadProduct(int id) async {

    if (product != null && product!["id"] == id) return;

    reset();

    isLoading = true;
    notifyListeners();

    product = await _service.getSingleProduct(id);

    isLoading = false;
    notifyListeners();
  }

  void increaseQty() {
    quantity++;
    notifyListeners();
  }

  void decreaseQty() {
    if (quantity > 1) {
      quantity--;
      notifyListeners();
    }
  }

  void selectColor(int index) {
    selectedColor = index;
    notifyListeners();
  }

  void reset() {
    quantity = 1;
    selectedColor = 0;
  }
}

