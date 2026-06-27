import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/product.dart';

class ProductApiService {
  static const String _baseUrl = 'https://fakestoreapi.com/products';

  Future<List<Product>> fetchProducts() async {

    final response = await http.get(Uri.parse(_baseUrl));  // make request
    if (response.statusCode == 200) {

      // decode JSON string -> Dart List
      final List<dynamic> jsonList = jsonDecode(response.body);

      // convert each item to a User object
      return jsonList.map((json) => Product.fromJson(json)).toList();

    } else {
      throw Exception('Failed to load products. Status: ${response.statusCode}');
    }
  }
}
