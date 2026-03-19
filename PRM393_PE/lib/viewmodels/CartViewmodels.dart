import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:prm393_pe/models/cart.dart';

import '../repositories/CartRepository.dart';
part 'CartViewmodels.g.dart';

@riverpod
class CartViewModel extends _$CartViewModel {
  @override
  Future<List<CartItem>> build() {
    return ref.watch(cartRepositoryProvider).getCart();
  }

  Future<void> increase(CartItem item) async {
    state = const AsyncLoading();

    final updated = CartItem(
      id: item.id,
      name: item.name,
      price: item.price,
      quantity: item.quantity + 1,
      discount: item.discount,
      image: item.image
    );

    await ref.watch(cartRepositoryProvider).update(updated);

    ref.invalidateSelf();
  }

  Future<void> decrease(CartItem item) async {
    if (item.quantity <= 1) return;

    state = const AsyncLoading();

    final updated = CartItem(
        id: item.id,
        name: item.name,
        price: item.price,
        quantity: item.quantity - 1,
        discount: item.discount,
        image: item.image
    );

    await ref.watch(cartRepositoryProvider).update(updated);

    ref.invalidateSelf();
  }

  Future<void> remove(int id) async {
    state = const AsyncLoading();

    await ref.watch(cartRepositoryProvider).delete(id);

    ref.invalidateSelf();
  }

  double total(List<CartItem> items) {
    return items.fold(0.0, (sum, item) => sum + item.subTotal);
  }

  double subtotal(List<CartItem> items) {
    return items.fold(0.0, (sum, item) => sum + item.subTotal);
  }

  double discount(List<CartItem> items) {
    return items.fold(
      0.0,
          (sum, item) => sum + (item.subTotal * item.discount),
    );
  }

}