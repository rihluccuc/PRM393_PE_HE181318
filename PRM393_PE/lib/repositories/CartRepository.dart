import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:prm393_pe/models/cart.dart';
import 'package:prm393_pe/services/databaseService.dart';

part 'CartRepository.g.dart';

@riverpod
CartRepository cartRepository(CartRepositoryRef ref) {
  return CartRepository();
}

class CartRepository {
  final DatabaseService db = DatabaseService();

  Future<List<CartItem>> getCart() async {
    return db.getItems();
  }

  Future<void> add(CartItem item) async {
    await db.insertItem(item);
  }

  Future<void> update(CartItem item) async {
    await db.updateItem(item);
  }

  Future<void> delete(int id) async {
    await db.deleteItem(id);
  }
}