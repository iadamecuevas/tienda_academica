import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'https://dummyjson.com/products';

  // Obtener todos los productos (100 productos)
  static Future<List<Product>> fetchAllProducts() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl?limit=100&skip=0'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List productsJson = data['products'];
        return productsJson.map((json) => Product.fromJson(json)).toList();
      }
    } catch (e) {
      print('Error fetching products: $e');
    }
    return [];
  }

  // Obtener categorías
  static Future<List<String>> fetchCategories() async {
    try {
      final response = await http.get(Uri.parse('https://dummyjson.com/products/categories'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return List<String>.from(data.map((cat) => cat['name']));
      }
    } catch (e) {
      print('Error fetching categories: $e');
    }
    return [];
  }

  // Buscar productos
  static Future<List<Product>> searchProducts(String query) async {
    try {
      final response = await http.get(Uri.parse('https://dummyjson.com/products/search?q=$query'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List productsJson = data['products'];
        return productsJson.map((json) => Product.fromJson(json)).toList();
      }
    } catch (e) {
      print('Error searching products: $e');
    }
    return [];
  }
}