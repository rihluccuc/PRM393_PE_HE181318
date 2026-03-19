import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/cart.dart';
import '../viewmodels/CartViewmodels.dart';

class CartItemWidget extends ConsumerWidget {
  final CartItem item;

  const CartItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            Image.asset(
              item.image,
              width: 80,
              height: 80,
              errorBuilder: (_, __, ___) => const Icon(Icons.image),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 5),

                  Row(
                    children: [
                      Text(
                        "${item.price} \$",
                        style: const TextStyle(
                          decoration: TextDecoration.lineThrough,
                          color: Colors.grey,
                          fontSize: 15
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "${item.total.toStringAsFixed(2)} \$",
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 15
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      ref
                          .read(cartViewModelProvider.notifier)
                          .decrease(item);
                    },
                    icon: const Icon(Icons.remove),
                  ),

                  Text(
                    "${item.quantity}",
                    style: const TextStyle(fontSize: 16),
                  ),

                  IconButton(
                    onPressed: () {
                      ref
                          .read(cartViewModelProvider.notifier)
                          .increase(item);
                    },
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
                ref
                    .read(cartViewModelProvider.notifier)
                    .remove(item.id!);
              },
              icon: const Icon(Icons.close, color: Colors.red),
            )
          ],
        )
      ),
    );
  }
}