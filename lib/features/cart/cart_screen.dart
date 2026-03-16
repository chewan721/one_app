import 'package:flutter/material.dart';
import 'package:one_app/features/cart/cart_store.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<CartLineItem>>(
      valueListenable: CartStore.instance.items,
      builder: (context, items, _) {
        final subtotal = CartStore.instance.subtotal;
        final tax = subtotal * 0.005;
        final delivery = subtotal * 0.008;
        final total = subtotal + tax + delivery;

        return Scaffold(
          backgroundColor: const Color(0xFFF2F2F2),
          body: SafeArea(
            child: Stack(
              children: [
                Column(
                  children: [
                    const _CartTopBar(),
                    Expanded(
                      child: items.isEmpty
                          ? const _EmptyCartState()
                          : ListView(
                              padding: const EdgeInsets.only(bottom: 120),
                              children: [
                                ...items.map(
                                  (item) => _CartItemTile(item: item),
                                ),
                                const SizedBox(height: 12),
                                _CouponAndSummary(
                                  subtotal: subtotal,
                                  tax: tax,
                                  delivery: delivery,
                                  total: total,
                                ),
                              ],
                            ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          bottomNavigationBar: _CheckoutBar(total: total),
        );
      },
    );
  }
}

class _CartTopBar extends StatelessWidget {
  const _CartTopBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 74,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: const BoxDecoration(
        color: Color(0xFFF7F7F7),
        border: Border(bottom: BorderSide(color: Color(0xFFE2E2E2))),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 24),
            color: const Color(0xFF173652),
          ),
          const Expanded(
            child: Center(
              child: Text(
                'Cart',
                style: TextStyle(
                  fontSize: 36 / 2,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF152338),
                ),
              ),
            ),
          ),
          ValueListenableBuilder<List<CartLineItem>>(
            valueListenable: CartStore.instance.items,
            builder: (context, _, _) {
              return Text(
                '${CartStore.instance.itemCount} items',
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF4D5A68),
                  fontWeight: FontWeight.w600,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CartItemTile extends StatelessWidget {
  const _CartItemTile({required this.item});

  final CartLineItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFDDDDDD))),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: _CartItemImage(
              imageUrl: item.imageUrl,
              width: 106,
              height: 106,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 41 / 2,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF18253A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.subtitle,
                  style: const TextStyle(
                    fontSize: 34 / 2,
                    color: Color(0xFF616E7B),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      '\$${item.price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 46 / 2,
                        color: Color(0xFF1B2435),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '\$${item.oldPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 34 / 2,
                        color: Color(0xFF737373),
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          _QuantityControl(item: item),
        ],
      ),
    );
  }
}

class _CartItemImage extends StatelessWidget {
  const _CartItemImage({
    required this.imageUrl,
    required this.width,
    required this.height,
  });

  final String imageUrl;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    if (imageUrl.startsWith('assets/')) {
      return Image.asset(
        imageUrl,
        width: width,
        height: height,
        fit: BoxFit.cover,
      );
    }

    return Image.network(
      imageUrl,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: const Color(0xFFE2E2E2),
          child: const Icon(
            Icons.image_not_supported_outlined,
            color: Color(0xFF8F8F8F),
          ),
        );
      },
    );
  }
}

class _QuantityControl extends StatelessWidget {
  const _QuantityControl({required this.item});

  final CartLineItem item;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _QtyButton(
          icon: Icons.remove,
          onTap: () => CartStore.instance.decreaseQuantity(item.productId),
        ),
        SizedBox(
          width: 30,
          child: Text(
            '${item.quantity}',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 21, color: Color(0xFF273B55)),
          ),
        ),
        _QtyButton(
          icon: Icons.add,
          onTap: () => CartStore.instance.increaseQuantity(item.productId),
        ),
      ],
    );
  }
}

class _QtyButton extends StatelessWidget {
  const _QtyButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFD7D7D7)),
        ),
        child: Icon(icon, color: const Color(0xFF142E4A), size: 24),
      ),
    );
  }
}

class _CouponAndSummary extends StatelessWidget {
  const _CouponAndSummary({
    required this.subtotal,
    required this.tax,
    required this.delivery,
    required this.total,
  });

  final double subtotal;
  final double tax;
  final double delivery;
  final double total;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Have a coupon code ? enter here',
            style: TextStyle(fontSize: 37 / 2, color: Color(0xFF5B6674)),
          ),
          const SizedBox(height: 12),
          Container(
            height: 64,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFDEDEDE),
                style: BorderStyle.solid,
              ),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.discount_outlined,
                  color: Color(0xFFFF4638),
                  size: 30,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Enter Your Offer Code',
                    style: TextStyle(
                      color: Color(0xFF6A7482),
                      fontSize: 40 / 2,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFFFF4638),
                  size: 34,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SummaryRow(
            label: 'Price :',
            value: '\$${subtotal.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 8),
          _SummaryRow(label: 'Tax :', value: '\$${tax.toStringAsFixed(2)}'),
          const SizedBox(height: 8),
          _SummaryRow(
            label: 'Delivery Fee :',
            value: '\$${delivery.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 10),
          const Divider(color: Color(0xFFD9D9D9), thickness: 1),
          const SizedBox(height: 8),
          _SummaryRow(
            label: 'Total :',
            value: '\$${total.toStringAsFixed(2)}',
            bold: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.bold = false,
  });

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final weight = bold ? FontWeight.w800 : FontWeight.w500;
    final size = bold ? 50 / 2 : 40 / 2;

    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            color: const Color(0xFF5D6673),
            fontSize: size,
            fontWeight: weight,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            color: const Color(0xFF10263E),
            fontSize: size,
            fontWeight: weight,
          ),
        ),
      ],
    );
  }
}

class _CheckoutBar extends StatelessWidget {
  const _CheckoutBar({required this.total});

  final double total;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 98,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE1E1E1))),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '\$${total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Color(0xFF15253B),
                    fontSize: 52 / 2,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'view price details',
                  style: TextStyle(color: Color(0xFF596777), fontSize: 35 / 2),
                ),
              ],
            ),
          ),
          Container(
            width: 186,
            height: 72,
            decoration: BoxDecoration(
              color: const Color(0xFFFF3D35),
              borderRadius: BorderRadius.circular(20),
            ),
            alignment: Alignment.center,
            child: const Text(
              'Checkout',
              style: TextStyle(
                color: Colors.white,
                fontSize: 42 / 2,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyCartState extends StatelessWidget {
  const _EmptyCartState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Your cart is empty',
        style: TextStyle(
          color: Color(0xFF5F6C7C),
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

