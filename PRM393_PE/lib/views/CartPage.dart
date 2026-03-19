import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/CartViewmodels.dart';
import 'CartItemWidget.dart';

class CartPage extends ConsumerWidget {
  const CartPage({super.key});

  int getCrossAxis(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape ? 2 : 1;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartAsync = ref.watch(cartViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: Center(child: const Text("Cart", style: TextStyle(color: Colors.white),)),
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.home),
          onPressed: () {
            Navigator.pop(context); // về Home
          },
        ),
      ),

      body: cartAsync.when(
        data: (items) {

          final viewModel = ref.read(cartViewModelProvider.notifier);

          final subtotal = viewModel.subtotal(items);
          final discount = viewModel.discount(items);
          final total = subtotal - discount;

          return Column(
            children: [
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(10),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: getCrossAxis(context),
                    childAspectRatio: 3,
                  ),
                  itemCount: items.length,
                  itemBuilder: (_, index) {
                    return CartItemWidget(item: items[index]);
                  },
                ),
              ),

\\
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  boxShadow: [
                    BoxShadow(color: Colors.black12, blurRadius: 5)
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Subtotal"),
                        Text(subtotal.toStringAsFixed(2)),
                      ],
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Discount"),
                        Text("-${discount.toStringAsFixed(2)}",
                            style: const TextStyle(color: Colors.red)),
                      ],
                    ),

                    const Divider(),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Total",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          total.toStringAsFixed(2),
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Checkout clicked")),
                        );
                      },
                      child: const Text(
                        "Checkout",
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  ],
                ),
              )
            ],
          );
        },
        loading: () =>
        const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text("Error: $e")),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2, // đang ở Cart
        onTap: (index) {
          if (index == 0) {
            Navigator.pop(context); // về Home
          } else if (index == 1) {
            // Navigator.push(
            //   context,
            //   // MaterialPageRoute(builder: (_) => const (title: "Product Detail")),
            // );
          } else if (index == 2) {
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: "Product",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
        ],
      ),
    );
  }
}