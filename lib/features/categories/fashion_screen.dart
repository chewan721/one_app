import 'package:flutter/material.dart';
import 'package:one_app/features/categories/product_details_screen.dart';

const _productColors = <Color>[
  Color(0xFFFF3A2F),
  Color(0xFF113248),
  Color(0xFF158A6E),
  Color(0xFFB7C2C4),
];

class FashionScreen extends StatelessWidget {
  const FashionScreen({super.key, this.selectedCategory});

  final String? selectedCategory;

  static const _products = <ProductCardData>[
    ProductCardData(
      id: 'women-1',
      category: 'Women',
      brand: 'Velvet Aura',
      title: 'Rose Midi Day Dress',
      price: 84.00,
      oldPrice: 118.00,
      rating: 4.7,
      reviewText: '214 Review',
      discountText: '29%OFF',
      imageUrl: 'assets/images/products/rose_midi_dress.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'men-1',
      category: 'Women',
      brand: 'North Thread',
      title: 'Charcoal Smart Casual Set',
      price: 126.00,
      oldPrice: 175.00,
      rating: 4.5,
      reviewText: '193 Review',
      discountText: '28%OFF',
      imageUrl: 'assets/images/products/charcoal_mens_set.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'men-3',
      category: 'Men',
      brand: 'Atlas Wear',
      title: 'Relaxed Weekend Shirt Combo',
      price: 72.00,
      oldPrice: 98.00,
      rating: 4.3,
      reviewText: '143 Review',
      discountText: '26%OFF',
      imageUrl: 'assets/images/products/weekend_shirt_combo.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'dress-3',
      category: 'Dress',
      brand: 'Veloura',
      title: 'Tiered Summer Cotton Dress',
      price: 76.00,
      oldPrice: 109.00,
      rating: 4.6,
      reviewText: '169 Review',
      discountText: '30%OFF',
      imageUrl: 'assets/images/products/tiered_summer_dress.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'watch-1',
      category: 'Watch',
      brand: 'Ora Studio',
      title: 'Minimal Gold Dial Watch',
      price: 120.00,
      oldPrice: 170.00,
      rating: 4.7,
      reviewText: '188 Review',
      discountText: '29%OFF',
      imageUrl: 'assets/images/products/gold_dial_watch.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'watch-2',
      category: 'Watch',
      brand: 'Time Haus',
      title: 'Mesh Strap Silver Watch',
      price: 98.00,
      oldPrice: 136.00,
      rating: 4.4,
      reviewText: '132 Review',
      discountText: '28%OFF',
      imageUrl: 'assets/images/products/silver_mesh_watch.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'watch-3',
      category: 'Watch',
      brand: 'Noir Hour',
      title: 'Black Leather Strap Watch',
      price: 112.00,
      oldPrice: 155.00,
      rating: 4.5,
      reviewText: '146 Review',
      discountText: '27%OFF',
      imageUrl: 'assets/images/products/black_leather_watch.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'bag-1',
      category: 'Bag',
      brand: 'Carry Muse',
      title: 'Structured Cream Tote Bag',
      price: 82.00,
      oldPrice: 118.00,
      rating: 4.6,
      reviewText: '176 Review',
      discountText: '31%OFF',
      imageUrl: 'assets/images/products/cream_tote_bag.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'bag-2',
      category: 'Bag',
      brand: 'Mode Carry',
      title: 'Soft Quilted Crossbody Bag',
      price: 69.00,
      oldPrice: 95.00,
      rating: 4.5,
      reviewText: '149 Review',
      discountText: '27%OFF',
      imageUrl: 'assets/images/products/quilted_crossbody_bag.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'shoes-1',
      category: 'Shoes',
      brand: 'Step Muse',
      title: 'Yellow Street Sneakers',
      price: 74.00,
      oldPrice: 102.00,
      rating: 4.4,
      reviewText: '187 Review',
      discountText: '27%OFF',
      imageUrl: 'assets/images/products/white_street_sneakers.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'shoes-2',
      category: 'Shoes',
      brand: 'Urban Pace',
      title: 'Chunky Sole Fashion Trainers',
      price: 86.00,
      oldPrice: 120.00,
      rating: 4.6,
      reviewText: '205 Review',
      discountText: '28%OFF',
      imageUrl: 'assets/images/products/chunky_fashion_trainers.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'jewellery-1',
      category: 'Jewellery',
      brand: 'Gleam Story',
      title: 'Pearl Layered Necklace Set',
      price: 54.00,
      oldPrice: 78.00,
      rating: 4.7,
      reviewText: '223 Review',
      discountText: '30%OFF',
      imageUrl: 'assets/images/products/gold_hoop_earrings.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'jewellery-2',
      category: 'Jewellery',
      brand: 'Lustre Lab',
      title: 'Gold Hoop Statement Earrings',
      price: 46.00,
      oldPrice: 66.00,
      rating: 4.4,
      reviewText: '134 Review',
      discountText: '30%OFF',
      imageUrl: 'assets/images/products/pearl_jewellery_set.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'jewellery-3',
      category: 'Jewellery',
      brand: 'Auric Bloom',
      title: 'Crystal Charm Bracelet',
      price: 49.00,
      oldPrice: 72.00,
      rating: 4.5,
      reviewText: '119 Review',
      discountText: '32%OFF',
      imageUrl: 'assets/images/products/crystal_charm_bracelet.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'jacket-1',
      category: 'Jacket',
      brand: 'Urban Vogue',
      title: 'Tailored Beige Blazer Set',
      price: 148.00,
      oldPrice: 210.00,
      rating: 4.5,
      reviewText: '265 Review',
      discountText: '30%OFF',
      imageUrl: 'assets/images/products/ivory_office_blazer.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'shirts-1',
      category: 'Shirts',
      brand: 'Button Theory',
      title: 'Oxford Stripe Formal Shirt',
      price: 62.00,
      oldPrice: 88.00,
      rating: 4.4,
      reviewText: '121 Review',
      discountText: '29%OFF',
      imageUrl: 'assets/images/products/oxford_formal_shirt.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'shirts-3',
      category: 'Shirts',
      brand: 'Tailor Dock',
      title: 'Relaxed White Poplin Shirt',
      price: 64.00,
      oldPrice: 91.00,
      rating: 4.5,
      reviewText: '137 Review',
      discountText: '30%OFF',
      imageUrl: 'assets/images/products/white_poplin_shirt.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'tshirt-2',
      category: 'T-Shirt',
      brand: 'Everyday Line',
      title: 'Graphic Oversized Cotton Tee',
      price: 39.00,
      oldPrice: 56.00,
      rating: 4.4,
      reviewText: '154 Review',
      discountText: '30%OFF',
      imageUrl: 'assets/images/products/graphic_oversized_tshirt.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'pant-1',
      category: 'Pant',
      brand: 'Daily Form',
      title: 'Slim Fit Beige Trousers',
      price: 58.00,
      oldPrice: 83.00,
      rating: 4.5,
      reviewText: '147 Review',
      discountText: '30%OFF',
      imageUrl: 'assets/images/products/beige_slim_trousers.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'heels-1',
      category: 'Heels',
      brand: 'Muse Step',
      title: 'Blush Pointed Party Heels',
      price: 78.00,
      oldPrice: 112.00,
      rating: 4.7,
      reviewText: '186 Review',
      discountText: '30%OFF',
      imageUrl: 'assets/images/products/blush_pointed_heels.jpg',
      colors: _productColors,
    ),
    ProductCardData(
      id: 'heels-2',
      category: 'Heels',
      brand: 'Aura Walk',
      title: 'Golden Strap Block Heels',
      price: 81.00,
      oldPrice: 116.00,
      rating: 4.5,
      reviewText: '133 Review',
      discountText: '30%OFF',
      imageUrl: 'assets/images/products/golden_block_heels.jpg',
      colors: _productColors,
    ),
  ];

  List<ProductCardData> get _visibleProducts {
    if (selectedCategory == null || selectedCategory!.trim().isEmpty) {
      return _products;
    }

    final normalizedSelected = _normalizeCategory(selectedCategory!);
    return _products
        .where(
          (item) => _normalizeCategory(item.category) == normalizedSelected,
        )
        .toList();
  }

  String get _screenTitle => selectedCategory?.trim().isNotEmpty == true
      ? selectedCategory!
      : 'Products';

  static String _normalizeCategory(String value) {
    final normalized = value.toLowerCase().replaceAll(RegExp(r'[^a-z]'), '');

    switch (normalized) {
      case 'woman':
      case 'women':
      case 'ladies':
        return 'women';
      case 'man':
      case 'men':
        return 'men';
      case 'dress':
      case 'dresses':
        return 'dress';
      case 'watch':
      case 'watches':
        return 'watch';
      case 'bag':
      case 'bags':
      case 'handbag':
      case 'handbags':
        return 'bag';
      case 'shoe':
      case 'shoes':
      case 'footwear':
        return 'shoes';
      case 'jewellery':
      case 'jewelry':
        return 'jewellery';
      case 'sweater':
      case 'sweaters':
      case 'sweatshirt':
      case 'sweatshirts':
      case 'knitwear':
        return 'sweater';
      case 'jacket':
      case 'jackets':
        return 'jacket';
      case 'shirt':
      case 'shirts':
        return 'shirts';
      case 'tshirt':
      case 'tshirts':
      case 'tee':
      case 'tees':
      case 'top':
      case 'tops':
        return 'tshirt';
      case 'pant':
      case 'pants':
      case 'trouser':
      case 'trousers':
      case 'jean':
      case 'jeans':
      case 'casualtrousers':
        return 'pant';
      case 'heel':
      case 'heels':
        return 'heels';
      default:
        return normalized;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: Column(
          children: [
            _FashionTopBar(title: _screenTitle),
            const _TabHeader(),
            Expanded(
              child: _visibleProducts.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          'No products found for $_screenTitle yet.',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 18,
                            color: Color(0xFF596271),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(14, 8, 14, 20),
                      itemCount: _visibleProducts.length,
                      itemBuilder: (context, index) {
                        return _ProductTile(item: _visibleProducts[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FashionTopBar extends StatelessWidget {
  const _FashionTopBar({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 22),
            color: const Color(0xFF0E2A45),
          ),
          const SizedBox(width: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 44 / 2,
              fontWeight: FontWeight.w700,
              color: Color(0xFF121F34),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabHeader extends StatelessWidget {
  const _TabHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      color: Colors.white,
      child: const Row(
        children: [
          _TabLabel(label: 'Popular', active: true),
          _TabLabel(label: 'Best Products'),
          _TabLabel(label: 'Flash Sale'),
        ],
      ),
    );
  }
}

class _TabLabel extends StatelessWidget {
  const _TabLabel({required this.label, this.active = false});

  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: active
              ? const Border(
                  bottom: BorderSide(color: Color(0xFFFF3A33), width: 3),
                )
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 40 / 2,
            color: active ? const Color(0xFFFF3A33) : const Color(0xFF9D9D9D),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _ProductTile extends StatelessWidget {
  const _ProductTile({required this.item});

  final ProductCardData item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ProductDetailsScreen(product: item),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(10),
        color: const Color(0xFFF2F2F2),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: _ProductImage(
                imageUrl: item.imageUrl,
                width: 120,
                height: 140,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        item.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 42 / 2,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF152235),
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.star_rounded,
                        color: Color(0xFFF28C21),
                        size: 23,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '(${item.reviewText})',
                        style: const TextStyle(
                          fontSize: 36 / 2,
                          color: Color(0xFF4F5966),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 51 / 2,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF111C2D),
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        '\$${item.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 58 / 2,
                          color: Color(0xFF162031),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(width: 7),
                      Text(
                        '\$${item.oldPrice.toStringAsFixed(2)}',
                        style: const TextStyle(
                          decoration: TextDecoration.lineThrough,
                          color: Color(0xFF666B74),
                          fontSize: 40 / 2,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        item.discountText,
                        style: const TextStyle(
                          fontSize: 40 / 2,
                          color: Color(0xFF5B6270),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 2),
              child: Icon(
                Icons.favorite_rounded,
                color: Color(0xFFFF5F74),
                size: 34,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductImage extends StatelessWidget {
  const _ProductImage({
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
          color: const Color(0xFFDDDDDD),
          child: const Icon(Icons.image_not_supported_outlined),
        );
      },
    );
  }
}
