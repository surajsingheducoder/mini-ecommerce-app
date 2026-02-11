import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controller/cart_provider.dart';

class CartBadgeIcon extends StatelessWidget {
  const CartBadgeIcon({super.key});

  @override
  Widget build(BuildContext context) {

    return Consumer<CartProvider>(
      builder: (context, cart, child) {

        return Stack(
          clipBehavior: Clip.none,
          children: [

            const Icon(Icons.shopping_cart),

            if (cart.cartCount > 0)
              Positioned(
                right: -5,
                top: -5,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    cart.cartCount > 99
                        ? "99+"
                        : cart.cartCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
