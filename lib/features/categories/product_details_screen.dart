import 'package:flutter/material.dart';
import 'package:one_app/features/cart/cart_screen.dart';
import 'package:one_app/features/cart/cart_store.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({required this.product, super.key});

  final ProductCardData product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: SafeArea(
        child: Column(
          children: [
            _HeroImage(product: product),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5E4E8),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text(
                        'Fashion',
                        style: TextStyle(
                          fontSize: 34 / 2,
                          color: Color(0xFF3E4D63),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      product.brand,
                      style: const TextStyle(
                        fontSize: 52 / 2,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF172335),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFF28C21),
                          size: 30,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          product.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 44 / 2,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF162032),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          '(2.6k review)',
                          style: TextStyle(
                            fontSize: 36 / 2,
                            color: Color(0xFF4F5966),
                          ),
                        ),
                        const Spacer(),
                        ...product.colors.map(
                          (color) => Padding(
                            padding: const EdgeInsets.only(left: 12),
                            child: _ColorDot(color: color),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Divider(color: Color(0xFFD7D7D7), height: 0),
                    const SizedBox(height: 14),
                    const Text(
                      'Spacifications',
                      style: TextStyle(
                        fontSize: 52 / 2,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF172335),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Row(
                      children: [
                        Text(
                          'Brand',
                          style: TextStyle(
                            fontSize: 42 / 2,
                            color: Color(0xFF4C5868),
                          ),
                        ),
                        Spacer(),
                        Text(
                          'Female Clothing',
                          style: TextStyle(
                            fontSize: 42 / 2,
                            color: Color(0xFF33445A),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Text(
                          'Weight',
                          style: TextStyle(
                            fontSize: 42 / 2,
                            color: Color(0xFF4C5868),
                          ),
                        ),
                        Spacer(),
                        Text(
                          '250grm',
                          style: TextStyle(
                            fontSize: 42 / 2,
                            color: Color(0xFF33445A),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _BottomBar(product: product),
    );
  }
}

class _HeroImage extends StatelessWidget {
  const _HeroImage({required this.product});

  final ProductCardData product;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 360,
      child: Stack(
        children: [
          Positioned.fill(child: _ProductHeroImage(imageUrl: product.imageUrl)),
          Positioned(
            left: 8,
            top: 8,
            child: IconButton(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
                size: 26,
              ),
            ),
          ),
          const Positioned(
            right: 8,
            top: 8,
            child: Icon(
              Icons.favorite_border_rounded,
              color: Colors.white,
              size: 38,
            ),
          ),
          const Positioned(
            left: 0,
            right: 0,
            bottom: 20,
            child: _CarouselDots(),
          ),
        ],
      ),
    );
  }
}

class _ProductHeroImage extends StatelessWidget {
  const _ProductHeroImage({required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    if (imageUrl.startsWith('assets/')) {
      return Image.asset(imageUrl, fit: BoxFit.cover);
    }

    return Image.network(
      imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return const ColoredBox(
          color: Color(0xFFE3E3E3),
          child: Center(
            child: Icon(Icons.image_not_supported_outlined, size: 32),
          ),
        );
      },
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.product});

  final ProductCardData product;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 96,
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
                  '\$${product.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 54 / 2,
                    color: Color(0xFF15253B),
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  '\$${product.oldPrice.toStringAsFixed(0)}',
                  style: const TextStyle(
                    decoration: TextDecoration.lineThrough,
                    color: Color(0xFF65717F),
                    fontSize: 34 / 2,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              CartStore.instance.addItem(
                productId: product.id,
                title: product.brand,
                subtitle: product.title,
                imageUrl: product.imageUrl,
                price: product.price,
                oldPrice: product.oldPrice,
              );

              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const CartScreen()),
              );
            },
            child: Container(
              width: 180,
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFFFF3B33),
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Add Cart',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 46 / 2,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CarouselDots extends StatelessWidget {
  const _CarouselDots();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        _Dot(active: false),
        SizedBox(width: 10),
        _Dot(active: false),
        SizedBox(width: 10),
        _Dot(active: true),
        SizedBox(width: 10),
        _Dot(active: false),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? Colors.white : Colors.white54,
        border: Border.all(color: Colors.white, width: 1.2),
      ),
    );
  }
}

class _ColorDot extends StatelessWidget {
  const _ColorDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFD8D8D8), width: 2),
      ),
      child: Center(
        child: Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
      ),
    );
  }
}

class ProductCardData {
  const ProductCardData({
    required this.id,
    required this.category,
    required this.brand,
    required this.title,
    required this.price,
    required this.oldPrice,
    required this.rating,
    required this.reviewText,
    required this.discountText,
    required this.imageUrl,
    required this.colors,
  });

  final String id;
  final String category;
  final String brand;
  final String title;
  final double price;
  final double oldPrice;
  final double rating;
  final String reviewText;
  final String discountText;
  final String imageUrl;
  final List<Color> colors;
}
