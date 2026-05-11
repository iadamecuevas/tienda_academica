import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class ProductDetailScreen extends ConsumerWidget {
  final String id; // GoRouter pasa los parámetros como String
  const ProductDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Datos simulados (en producción vendrían de Firebase/API)
    final numericId = int.tryParse(id) ?? 1;
    final title = 'Producto Premium $id';
    final price = numericId * 12.99;
    final description = 'Este es un producto de alta calidad diseñado para tu proyecto académico. Incluye garantía extendida y envío rápido. Material resistente y acabado profesional.';

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 4 / 3,
              child: Container(
                color: Colors.grey[200],
                child: Icon(Icons.image_outlined, size: 80, color: Colors.grey[400]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('\$${price.toStringAsFixed(2)}', style: TextStyle(fontSize: 24, color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 8),
                      Text('\$${(price * 1.3).toStringAsFixed(2)}', style: const TextStyle(fontSize: 16, color: Colors.grey, decoration: TextDecoration.lineThrough)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('Descripción del producto', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Text(description, style: const TextStyle(fontSize: 15, height: 1.5)),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: FilledButton.icon(
                      onPressed: () {
                        // Aquí iría: ref.read(cartProvider.notifier).add(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('✅ Agregado al carrito')),
                        );
                      },
                      icon: const Icon(Icons.shopping_cart, size: 22),
                      label: const Text('AGREGAR AL CARRITO', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}