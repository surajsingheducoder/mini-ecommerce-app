import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controller/cart_provider.dart';
import '../../controller/product_details_provider.dart';
import '../../models/cart_model.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/shimmers/product_details_shimmer.dart';

class ProductDetailsScreen extends StatefulWidget {

  final int productId;

  const ProductDetailsScreen({super.key, required this.productId});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen>
    with SingleTickerProviderStateMixin {

  late TabController tabController;

  @override
  void initState() {
    super.initState();

    tabController = TabController(length: 3, vsync: this);

    Future.microtask(() {
      Provider.of<ProductDetailsProvider>(context, listen: false)
          .loadProduct(widget.productId);
    });
  }

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<ProductDetailsProvider>(context);
    final cart = Provider.of<CartProvider>(context, listen: false);

    if (provider.isLoading || provider.product == null) {
      return const ProductDetailsShimmer();
    }

    final product = provider.product!;

    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: screenHeight / 2.5,
                width: double.infinity,
                color: Colors.grey.shade300,
                padding: EdgeInsets.only(
                    top: screenHeight / 10,
                    bottom: screenHeight / 20),
                child: CachedNetworkImage(
                  imageUrl: product["image"],
                  fit: BoxFit.contain,
                ),
              ),

          Positioned(
                    top: 40,
                    left: 16,
                    child: CircleAvatar(
                      backgroundColor: AppColors.lightGrey,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: AppColors.black54,),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 40,
                    right: 16,
                    child: CircleAvatar(
                      backgroundColor: AppColors.lightGrey,
                      child: IconButton(
                        icon: const Icon(Icons.favorite, color: AppColors.black54,),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 40,
                    right: 66,
                    child: CircleAvatar(
                      backgroundColor: AppColors.lightGrey,
                      child: IconButton(
                        icon: const Icon(Icons.share, color: AppColors.black54,),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                ],
              ),

          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.vertical(top: Radius.circular(20)),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                    Text(
                        product["title"],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "\$${product["price"]}",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.black54,
                            ),
                          ),

                          const Text("Seller: Demo Seller")
                        ],
                      ),

                  const SizedBox(height: 10),
                  Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "${product["rating"]["rate"]} ⭐",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text("(${product["rating"]["count"]} Reviews)")
                        ],
                      ),
                  const SizedBox(height: 10),


                  const Text("Color",
                      style: TextStyle(fontWeight: FontWeight.bold)),

                  const SizedBox(height: 10),

                  Row(
                    children: List.generate(provider.colors.length, (index) {

                      return GestureDetector(
                        onTap: () => provider.selectColor(index),

                        child: Container(
                          margin: const EdgeInsets.only(right: 10),
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: provider.selectedColor == index
                                ? Border.all(color: Colors.black)
                                : null,
                          ),
                          child: CircleAvatar(
                            radius: 12,
                            backgroundColor: provider.colors[index],
                          ),
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 16),

                  TabBar(
                    controller: tabController,
                        labelColor: Colors.orange,
                        unselectedLabelColor: Colors.grey,
                        indicatorColor: Colors.orange,
                    tabs: const [
                      Tab(text: "Description"),
                      Tab(text: "Specs"),
                      Tab(text: "Reviews"),
                    ],
                  ),

                  Expanded(
                    child: TabBarView(
                      controller: tabController,
                      children: [
                        SingleChildScrollView(
                            child: Text(product["description"])),

                        const Center(child: Text("Specs here")),

                        const Center(child: Text("Reviews here")),
                      ],
                    ),
                  ),


                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(30),
                    ),

                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Colors.grey),
                          ),
                          child: Row(
                            children: [

                              IconButton(
                                icon: const Icon(Icons.remove,
                                    color: Colors.white),
                                onPressed: provider.decreaseQty,
                              ),

                              Text(provider.quantity.toString(),
                                  style: const TextStyle(
                                      color: Colors.white)),

                              IconButton(
                                icon: const Icon(Icons.add,
                                    color: Colors.white),
                                onPressed: provider.increaseQty,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 20),

                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),),),
                            onPressed: () {

                              cart.addToCart(
                                CartModel(
                                  id: product["id"],
                                  title: product["title"],
                                  image: product["image"],
                                  price: product["price"].toDouble(),
                                  category: product["category"],
                                  quantity: provider.quantity,
                                ),
                              );

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text("Added to cart")),
                              );
                            },
                            child: const Text("Add To Cart", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
