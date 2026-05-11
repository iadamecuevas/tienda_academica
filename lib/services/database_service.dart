import 'package:hive_flutter/hive_flutter.dart';
import '../models/product.dart';

class DatabaseService {
  static const String _productsBox = 'products';
  static const String _userBox = 'user';

  // Inicializar Hive
  static Future<void> init() async {
    await Hive.initFlutter();
    // Hive.registerAdapter(ProductAdapter());
  }

  // ✅ GUARDAR SESIÓN
  static Future<void> saveUserSession(String email, String name) async {
    var box = await Hive.openBox(_userBox);
    await box.put('isLoggedIn', true);
    await box.put('email', email);
    await box.put('name', name);
  }

  // ✅ VERIFICAR SESIÓN
  static Future<bool> isLoggedIn() async {
    var box = await Hive.openBox(_userBox);
    return box.get('isLoggedIn', defaultValue: false);
  }

  // ✅ CERRAR SESIÓN
  static Future<void> logout() async {
    var box = await Hive.openBox(_userBox);
    await box.clear();
  }

  // ✅ GUARDAR PRODUCTOS LOCALES
  static Future<void> saveProducts(List<Product> products) async {
    var box = await Hive.openBox(_productsBox);
    await box.clear();
    for (var i = 0; i < products.length; i++) {
      await box.put(i, products[i]);
    }
  }

  // ✅ OBTENER PRODUCTOS
  static Future<List<Product>> getProducts() async {
    var box = await Hive.openBox(_productsBox);
    return box.values.cast<Product>().toList();
  }
}