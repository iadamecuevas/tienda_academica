import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';
import '../services/storage_service.dart';

class CartItem {
  final Product product;
  int quantity;
  
  CartItem({required this.product, this.quantity = 1});
  
  double get totalPrice => product.price * quantity;
}

class CartNotifier extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() {
    // Carga el carrito al iniciar (sin await)
    _loadCart();
    return []; // Retorna lista vacía inicialmente
  }

  // Método privado que carga datos de forma asíncrona
  Future<void> _loadCart() async {
    final loadedCart = await StorageService.loadCart();
    state = loadedCart; // Actualiza el estado cuando termine de cargar
  }

  // Método privado para guardar
  Future<void> _saveCart() async {
    await StorageService.saveCart(state);
  }

  void add(Product product) {
    final index = state.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      state[index].quantity++;
      state = [...state]; // Notifica cambio
    } else {
      state = [...state, CartItem(product: product)];
    }
    _saveCart(); // Guarda automáticamente
  }

  void remove(int productId) {
    state = state.where((item) => item.product.id != productId).toList();
    _saveCart();
  }

  void decrease(int productId) {
    final index = state.indexWhere((item) => item.product.id == productId);
    if (index != -1 && state[index].quantity > 1) {
      state[index].quantity--;
      state = [...state];
    } else {
      remove(productId);
    }
    _saveCart();
  }

  double get total => state.fold(0, (sum, item) => sum + item.totalPrice);
  
  int get itemCount => state.fold(0, (sum, item) => sum + item.quantity);
}

final cartProvider = NotifierProvider<CartNotifier, List<CartItem>>(CartNotifier.new);