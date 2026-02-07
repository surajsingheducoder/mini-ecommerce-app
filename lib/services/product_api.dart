import 'dart:convert';
import 'package:http/http.dart' as http;

class ProductService {

  Future<Map<String, dynamic>> getSingleProduct(int id) async {

    final response = await http.get(
      Uri.parse("https://fakestoreapi.com/products/$id"),
    );

    if(response.statusCode == 200){
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load product");
    }
  }
}
