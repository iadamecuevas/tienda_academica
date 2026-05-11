import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Finalizar Compra')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Dirección de envío:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const TextField(decoration: InputDecoration(border: OutlineInputBorder(), hintText: 'Calle, número, ciudad')),
            const SizedBox(height: 16),
            const TextField(decoration: InputDecoration(border: OutlineInputBorder(), hintText: 'Código postal')),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => AlertDialog(
                      title: const Text('✅ Pedido Exitoso'),
                      content: const Text('Gracias por tu compra. En un proyecto real, aquí se procesaría el pago y se generaría una orden.'),
                      actions: [
                        TextButton(onPressed: () { context.go('/'); }, child: const Text('Volver a la tienda'))
                      ],
                    ),
                  );
                },
                child: const Text('Confirmar Pedido (Simulado)'),
              ),
            )
          ],
        ),
      ),
    );
  }
}