import 'package:flutter/material.dart';
import 'package:one_app/features/cart/cart_store.dart';
import 'package:one_app/features/categories/categories_screen.dart';
import 'package:one_app/features/home/home_page.dart';
import 'package:one_app/features/home/widgets/home_header.dart';
import 'package:one_app/features/profile/profile_screen.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  static const _items = <_WishlistItemData>[
    _WishlistItemData(
      category: 'Jacket',
      title: 'Men Black Grey Allover\nPrinted Round Neck ...',
      price: '\$25.15',
      oldPrice: '\$30.15',
      imageUrl:
          'https://images.unsplash.com/photo-1611312449408-fcece27cdbb7?auto=format&fit=crop&w=700&q=80',
      liked: true,
    ),
    _WishlistItemData(
      category: 'T-Shirt',
      title: 'Pink Winter Sweater and\nJacket with Cap',
      price: '\$25.15',
      oldPrice: '\$30.15',
      imageUrl:
          'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=700&q=80',
      liked: false,
    ),
    _WishlistItemData(
      category: 'T-Shirt',
      title: 'Men Black Grey Allover\nPrinted Round Neck ...',
      price: '\$25.15',
      oldPrice: '\$30.15',
      imageUrl:
          'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?auto=format&fit=crop&w=700&q=80',
      liked: true,
    ),
    _WishlistItemData(
      category: 'Jacket',
      title: 'Pink Winter Sweater and\nJacket with Cap',
      price: '\$25.15',
      oldPrice: '\$30.15',
      imageUrl:
          'https://images.unsplash.com/photo-1529139574466-a303027c1d8b?auto=format&fit=crop&w=700&q=80',
      liked: false,
    ),
    _WishlistItemData(
      category: 'T-Shirt',
      title: 'Men Black Grey Allover\nPrinted Round Neck ...',
      price: '\$25.15',
      oldPrice: '\$30.15',
      imageUrl:
          'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&w=700&q=80',
      liked: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: Column(
          children: [
            const _WishlistTopBar(),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(12, 14, 12, 10),
                itemCount: _items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return _WishlistCard(item: _items[index]);
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomNavigationBar(
        selectedIndex: 2,
        onTap: (index) {
          if (index == 0) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute<void>(builder: (_) => const HomePage()),
              (route) => false,
            );
          }
          if (index == 1) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(builder: (_) => const CategoriesScreen()),
            );
          }
          if (index == 3) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
            );
          }
        },
      ),
    );
  }
}

class _WishlistTopBar extends StatelessWidget {
  const _WishlistTopBar();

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
            color: const Color(0xFF143451),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              'Wishlist',
              style: TextStyle(
                fontSize: 38 / 2,
                fontWeight: FontWeight.w700,
                color: Color(0xFF14253C),
              ),
            ),
          ),
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFF8E8EE),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.list_alt_rounded,
              color: Color(0xFF143451),
              size: 30,
            ),
          ),
          const SizedBox(width: 10),
          const Icon(
            Icons.grid_view_rounded,
            color: Color(0xFF617382),
            size: 30,
          ),
        ],
      ),
    );
  }
}

class _WishlistCard extends StatelessWidget {
  const _WishlistCard({required this.item});

  final _WishlistItemData item;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(18),
                  bottomLeft: Radius.circular(18),
                ),
                child: Image.network(
                  item.imageUrl,
                  width: 150,
                  height: 170,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 150,
                      height: 170,
                      color: const Color(0xFFE4E4E4),
                      child: const Icon(
                        Icons.image_not_supported_outlined,
                        color: Color(0xFF9A9A9A),
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Icon(
                  item.liked
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: const Color(0xFFFF5A8F),
                  size: 40,
                ),
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.category,
                    style: const TextStyle(
                      color: Color(0xFF666666),
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF19233A),
                      height: 1.08,
                      fontSize: 24 / 1.2,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Text(
                        item.price,
                        style: const TextStyle(
                          color: Color(0xFF19233A),
                          fontSize: 24 / 1.1,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        item.oldPrice,
                        style: const TextStyle(
                          color: Color(0xFF6F6F6F),
                          fontSize: 18,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          CartStore.instance.addItem(
                            productId: '${item.title}-${item.imageUrl}'.hashCode
                                .toString(),
                            title: item.category,
                            subtitle: item.title,
                            imageUrl: item.imageUrl,
                            price: _toAmount(item.price),
                            oldPrice: _toAmount(item.oldPrice),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Added to cart')),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF4F92),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'Add',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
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
    );
  }
}

class _WishlistItemData {
  const _WishlistItemData({
    required this.category,
    required this.title,
    required this.price,
    required this.oldPrice,
    required this.imageUrl,
    required this.liked,
  });

  final String category;
  final String title;
  final String price;
  final String oldPrice;
  final String imageUrl;
  final bool liked;
}

double _toAmount(String value) {
  final normalized = value.replaceAll(r'$', '').replaceAll(',', '').trim();
  return double.tryParse(normalized) ?? 0;
}

