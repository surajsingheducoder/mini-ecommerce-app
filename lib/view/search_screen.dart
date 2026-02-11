import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:miniecommerce/core/theme/app_colors.dart';
import 'package:provider/provider.dart';
import '../controller/search_provider.dart';
import 'bottom_navigation_bar/product_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {

  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<SearchProvider>(context);

    _controller.text = provider.query;
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: _controller.text.length),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        leadingWidth: 35,
        title: TextField(
          controller: _controller,
          autofocus: true,
          onChanged: provider.search,
          decoration: InputDecoration(
            fillColor: Colors.white,
            filled: true,
            contentPadding:
            const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
            prefixIcon: const Icon(Icons.search),
            suffixIcon: provider.query.isNotEmpty
                ? IconButton(
              onPressed: () {
                _controller.clear();
                provider.clearSearch();
              },
              icon: const Icon(Icons.close),
            )
                : null,
            hintText: "Search items...",
            border: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(25)),
              borderSide: BorderSide(color: AppColors.grey, width: 1),
            ),
            focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.grey, width: 1),
              borderRadius: BorderRadius.all(Radius.circular(25)),
            ),
          ),
        ),
      ),
      body: provider.query.isEmpty
          ? _buildHomeSections(provider, context)
          : _buildSuggestions(provider, context),
    );
  }

  // ================= HOME SECTION =================

  Widget _buildHomeSections(SearchProvider provider, BuildContext context) {

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Text("Popular Searches",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Wrap(
              spacing: 8,
              children: provider.popularSearches.map((e) {
                return ActionChip(
                  backgroundColor: Colors.white,
                  label: Text(e),
                  onPressed: () {
                    _controller.text = e;
                    provider.search(e);
                  },
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 20),

          if (provider.recentViewed.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Recent Viewed",
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),

                  TextButton(
                    onPressed: provider.clearRecent,
                    child: const Text("Clear All"),
                  )
                ],
              ),
            ),

          if (provider.recentViewed.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: provider.recentViewed.length,
                  itemBuilder: (context, index) {

                    final product = provider.recentViewed[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProductDetailsScreen(productId: product.id),
                          ),
                        );
                      },
                      child: Container(
                        width: 90,
                        margin: const EdgeInsets.only(right: 15),
                        child: Column(
                          children: [

                            Stack(
                              children: [
                                CircleAvatar(
                                  radius: 45,
                                  backgroundColor: AppColors.lightGrey,
                                  child: Padding(
                                    padding: const EdgeInsets.all(20),
                                    child: CachedNetworkImage(
                                        imageUrl: product.image),
                                  ),
                                ),

                                Positioned(
                                  right: 0,
                                  child: GestureDetector(
                                    onTap: () {
                                      provider.removeRecent(product);
                                    },
                                    child: const CircleAvatar(
                                      backgroundColor: AppColors.background,
                                      radius: 10,
                                      child: Icon(Icons.close, size: 14),
                                    ),
                                  ),
                                )
                              ],
                            ),

                            const SizedBox(height: 5),

                            Text(product.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis)
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }


  Widget _buildSuggestions(SearchProvider provider, BuildContext context) {

    if (provider.filteredProducts.isEmpty) {
      return const Center(child: Text("Items not available"));
    }

    return Column(
      children: [

        Padding(
          padding: const EdgeInsets.all(8),
          child: DropdownButton<SortType>(
            value: provider.sortType,
            isExpanded: true,
            items: const [
              DropdownMenuItem(value: SortType.name, child: Text("Name")),
              DropdownMenuItem(value: SortType.category, child: Text("Category")),
              DropdownMenuItem(
                  value: SortType.priceLowHigh,
                  child: Text("Price Low → High")),
              DropdownMenuItem(
                  value: SortType.priceHighLow,
                  child: Text("Price High → Low")),
            ],
            onChanged: (value) {
              provider.changeSort(value!);
            },
          ),
        ),

        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 10),
            itemCount: provider.filteredProducts.length,
            separatorBuilder: (_, _) => const Divider(),
            itemBuilder: (context, index) {

              final product = provider.filteredProducts[index];

              return ListTile(
                leading: Image.network(product.image, width: 40),
                title: Text(product.title),
                subtitle: Text("₹${product.price}"),
                trailing: const Icon(Icons.trending_up),
                onTap: () {

                  provider.addRecentViewed(product);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ProductDetailsScreen(productId: product.id),
                    ),
                  );
                },
              );
            },
          ),
        )
      ],
    );
  }
}
