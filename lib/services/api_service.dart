import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiService {

  static const String baseUrl = "https://fakestoreapi.com";

  Future<List<String>> getCategories() async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/products/categories"),
      );

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((e) => e.toString()).toList();
      } else {
        throw Exception("Failed to load categories");
      }

    } catch (e) {
      throw Exception("Error fetching categories: $e");
    }
  }


  Future<List<ProductModel>> getAllProducts() async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/products"),
      );

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data
            .map((json) => ProductModel.fromJson(json))
            .toList();
      } else {
        throw Exception("Failed to load products");
      }

    } catch (e) {
      throw Exception("Error fetching products: $e");
    }
  }

  Future<List<ProductModel>> getProductsByCategory(String category) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/products/category/$category"),
      );

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data
            .map((json) => ProductModel.fromJson(json))
            .toList();

      } else {
        throw Exception("Failed to load category products");
      }

    } catch (e) {
      throw Exception("Error fetching category products: $e");
    }
  }


  Future<ProductModel> getProductDetails(int id) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/products/$id"),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return ProductModel.fromJson(data);

      } else {
        throw Exception("Failed to load product details");
      }

    } catch (e) {
      throw Exception("Error fetching product details: $e");
    }
  }
}
