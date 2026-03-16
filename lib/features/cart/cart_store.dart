import 'package:flutter/foundation.dart';

class CartLineItem {
  const CartLineItem({
    required this.productId,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.price,
    required this.oldPrice,
    required this.quantity,
  });

  final String productId;
  final String title;
  final String subtitle;
  final String imageUrl;
  final double price;
  final double oldPrice;
  final int quantity;

  CartLineItem copyWith({int? quantity}) {
    return CartLineItem(
      productId: productId,
      title: title,
      subtitle: subtitle,
      imageUrl: imageUrl,
      price: price,
      oldPrice: oldPrice,
      quantity: quantity ?? this.quantity,
    );
  }
}

class CartStore {
  CartStore._();

  static final CartStore instance = CartStore._();

  final ValueNotifier<List<CartLineItem>> items =
      ValueNotifier<List<CartLineItem>>(<CartLineItem>[]);

  void addItem({
    required String productId,
    required String title,
    required String subtitle,
    required String imageUrl,
    required double price,
    required double oldPrice,
  }) {
    final current = List<CartLineItem>.from(items.value);
    final index = current.indexWhere((e) => e.productId == productId);

    if (index >= 0) {
      final existing = current[index];
      current[index] = existing.copyWith(quantity: existing.quantity + 1);
    } else {
      current.add(
        CartLineItem(
          productId: productId,
          title: title,
          subtitle: subtitle,
          imageUrl: imageUrl,
          price: price,
          oldPrice: oldPrice,
          quantity: 1,
        ),
      );
    }

    items.value = current;
  }

  void increaseQuantity(String productId) {
    final current = List<CartLineItem>.from(items.value);
    final index = current.indexWhere((e) => e.productId == productId);
    if (index < 0) {
      return;
    }

    final item = current[index];
    current[index] = item.copyWith(quantity: item.quantity + 1);
    items.value = current;
  }

  void decreaseQuantity(String productId) {
    final current = List<CartLineItem>.from(items.value);
    final index = current.indexWhere((e) => e.productId == productId);
    if (index < 0) {
      return;
    }

    final item = current[index];
    if (item.quantity <= 1) {
      current.removeAt(index);
    } else {
      current[index] = item.copyWith(quantity: item.quantity - 1);
    }

    items.value = current;
  }

  double get subtotal {
    return items.value.fold<double>(
      0,
      (sum, item) => sum + (item.price * item.quantity),
    );
  }

  int get itemCount {
    return items.value.fold<int>(0, (sum, item) => sum + item.quantity);
  }
}

