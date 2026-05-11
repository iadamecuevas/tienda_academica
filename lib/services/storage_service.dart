import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class StorageService {
  static const String _cartKey = 'cart_data';
  static const String _sessionKey = 'user_session';

  // ✅ GUARDAR CARRITO
  static Future<void> saveCart(List<CartItem> cart) async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = cart.map((item) => {
      'id': item.product.id,
      'title': item.product.title,
      'price': item.product.price,
      'image': item.product.image,
      'quantity': item.quantity,
    }).toList();
    await prefs.setString(_cartKey, jsonEncode(cartJson));
  }

  // ✅ CARGAR CARRITO
  static Future<List<CartItem>> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartString = prefs.getString(_cartKey);
    if (cartString == null) return [];

    final cartJson = jsonDecode(cartString) as List;
    return cartJson.map((json) {
      final product = Product(
        id: json['id'],
        title: json['title'],
        price: json['price'],
        image: json['image'] ?? '',
        description: '',
      );
      return CartItem(product: product, quantity: json['quantity']);
    }).toList();
  }

  // ✅ GUARDAR SESIÓN
  static Future<void> saveSession(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionKey, userId);
  }

  // ✅ VERIFICAR SESIÓN
  static Future<String?> getSession() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_sessionKey);
  }

  // ✅ CERRAR SESIÓN Y LIMPIAR CARRITO
  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
    await prefs.remove(_cartKey);
  }
}