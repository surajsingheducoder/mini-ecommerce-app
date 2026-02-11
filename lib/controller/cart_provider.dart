import 'package:flutter/material.dart';
import '../models/cart_model.dart';

class CartProvider extends ChangeNotifier {

  final List<CartModel> _cartItems = [];
  List<CartModel> get cartItems => _cartItems;


  int get cartCount => _cartItems.length;

  void addToCart(CartModel item) {
    int index = _cartItems.indexWhere((element) => element.id == item.id);

    if (index >= 0) {
      _cartItems[index].quantity++;
    } else {
      _cartItems.add(item);
    }
    notifyListeners();
  }

  bool isInCart(int productId) {
    return _cartItems.any((item) => item.id == productId);
  }



  void removeItem(int id) {
    _cartItems.removeWhere((element) => element.id == id);
    notifyListeners();
  }


  void increaseQty(int id) {
    final item = _cartItems.firstWhere((e) => e.id == id);
    item.quantity++;
    notifyListeners();
  }


  void decreaseQty(int id) {
    final item = _cartItems.firstWhere((e) => e.id == id);
    if (item.quantity > 1) {
      item.quantity--;
    }
    notifyListeners();
  }


  double get totalPrice {
    return _cartItems.fold(
        0, (sum, item) => sum + item.price * item.quantity);
  }
}
