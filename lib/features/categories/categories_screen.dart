import 'package:flutter/material.dart';
import 'package:one_app/features/categories/fashion_screen.dart';
import 'package:one_app/features/home/widgets/home_header.dart';
import 'package:one_app/features/profile/profile_screen.dart';
import 'package:one_app/features/wishlist/wishlist_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  static const _categories = <_CategoryData>[
    _CategoryData(
      title: 'Women',
      imageUrl: 'assets/images/products/women_blazer_look.jpg',
    ),
    _CategoryData(
      title: 'Watch',
      imageUrl: 'assets/images/products/gold_dial_watch.jpg',
    ),
    _CategoryData(
      title: 'Bag',
      imageUrl: 'assets/images/products/cream_tote_bag.jpg',
    ),
    _CategoryData(
      title: 'Shoes',
      imageUrl: 'assets/images/products/white_street_sneakers.jpg',
    ),
    _CategoryData(
      title: 'Jewellery',
      imageUrl: 'assets/images/products/pearl_jewellery_set.jpg',
    ),
    _CategoryData(
      title: 'Sweater',
      imageUrl: 'assets/images/products/graphic_oversized_tshirt.jpg',
    ),
    _CategoryData(
      title: 'Shirts',
      imageUrl: 'assets/images/products/oxford_formal_shirt.jpg',
    ),
    _CategoryData(
      title: 'Pant',
      imageUrl: 'assets/images/products/beige_slim_trousers.jpg',
    ),
    _CategoryData(
      title: 'Heels',
      imageUrl: 'assets/images/products/blush_pointed_heels.jpg',
    ),
  ];

  static const _banners = <_BannerData>[
    _BannerData(
      title: 'Knitwear',
      subtitle: 'Collections',
      ctaColor: Color(0xFF5E266A),
      background: Color(0xFFD86895),
      imageUrl: 'assets/images/products/graphic_oversized_tshirt.jpg',
    ),
    _BannerData(
      title: 'Jackets',
      subtitle: 'Collections',
      ctaColor: Color(0xFFFF3F3A),
      background: Color(0xFFEFD01C),
      imageUrl: 'assets/images/products/women_blazer_look.jpg',
    ),
    _BannerData(
      title: 'T-Shirts',
      subtitle: 'Collections',
      ctaColor: Color(0xFFFF3F3A),
      background: Color(0xFFC980AF),
      imageUrl: 'assets/images/products/graphic_oversized_tshirt.jpg',
    ),
    _BannerData(
      title: 'Casual\nTrousers',
      subtitle: 'Collections',
      ctaColor: Color(0xFFFF3F3A),
      background: Color(0xFF2D6388),
      imageUrl: 'assets/images/products/beige_slim_trousers.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: Column(
          children: [
            _TopBar(onBackTap: () => Navigator.of(context).pop()),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: 10),
                children: [
                  const SizedBox(height: 10),
                  _CategoryGrid(
                    items: _categories,
                    onCategoryTap: (category) {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              FashionScreen(selectedCategory: category),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  ..._banners.map(
                    (item) => _PromoBannerCard(
                      item: item,
                      onShopNowTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                FashionScreen(selectedCategory: item.title),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomNavigationBar(
        selectedIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.of(context).pop();
          }
          if (index == 2) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const WishlistScreen()),
            );
          }
          if (index == 3) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
            );
          }
        },
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.onBackTap});

  final VoidCallback onBackTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFE2E2E2))),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onBackTap,
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 24),
            color: const Color(0xFF0C3554),
          ),
          const SizedBox(width: 6),
          const Expanded(
            child: Text(
              'Fashion Categories',
              style: TextStyle(
                fontSize: 38 / 2,
                fontWeight: FontWeight.w700,
                color: Color(0xFF172236),
              ),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search_rounded, size: 32),
            color: const Color(0xFF0C3554),
          ),
        ],
      ),
    );
  }
}

class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid({required this.items, required this.onCategoryTap});

  final List<_CategoryData> items;
  final ValueChanged<String> onCategoryTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(10, 12, 10, 16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          const columns = 4;
          const spacing = 10.0;
          final width =
              (constraints.maxWidth - (spacing * (columns - 1))) / columns;

          return Wrap(
            spacing: spacing,
            runSpacing: 14,
            children: items.map((item) {
              return SizedBox(
                width: width,
                child: GestureDetector(
                  onTap: () => onCategoryTap(item.title),
                  child: Column(
                    children: [
                      Container(
                        width: 84,
                        height: 84,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0xFFF5D5E2)),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: _NetImage(
                          imageUrl: item.imageUrl,
                          fit: BoxFit.cover,
                          fallback: const Color(0xFFEAD8E0),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 34 / 2,
                          color: Color(0xFF252C3C),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

class _PromoBannerCard extends StatelessWidget {
  const _PromoBannerCard({required this.item, required this.onShopNowTap});

  final _BannerData item;
  final VoidCallback onShopNowTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 242,
      margin: const EdgeInsets.fromLTRB(22, 14, 22, 0),
      decoration: BoxDecoration(
        color: item.background,
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 190,
            child: _NetImage(
              imageUrl: item.imageUrl,
              fit: BoxFit.cover,
              fallback: item.background,
            ),
          ),
          Positioned(
            left: 220,
            top: 38,
            right: 18,
            child: Text(
              item.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 64 / 2,
                fontWeight: FontWeight.w700,
                height: 1.05,
              ),
            ),
          ),
          Positioned(
            left: 220,
            top: 118,
            right: 18,
            child: Text(
              item.subtitle,
              style: const TextStyle(color: Colors.white, fontSize: 24 / 2),
            ),
          ),
          Positioned(
            left: 220,
            bottom: 30,
            child: GestureDetector(
              onTap: onShopNowTap,
              child: Container(
                width: 160,
                height: 56,
                decoration: BoxDecoration(
                  color: item.ctaColor,
                  borderRadius: BorderRadius.circular(18),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'SHOP NOW',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NetImage extends StatelessWidget {
  const _NetImage({
    required this.imageUrl,
    required this.fit,
    required this.fallback,
  });

  final String imageUrl;
  final BoxFit fit;
  final Color fallback;

  @override
  Widget build(BuildContext context) {
    final isAsset = imageUrl.startsWith('assets/');
    if (isAsset) {
      return Image.asset(
        imageUrl,
        fit: fit,
        width: double.infinity,
        height: double.infinity,
      );
    }

    return Image.network(
      imageUrl,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) {
        return ColoredBox(
          color: fallback,
          child: const Center(
            child: Icon(
              Icons.image_not_supported_outlined,
              color: Colors.white70,
            ),
          ),
        );
      },
    );
  }
}

class _CategoryData {
  const _CategoryData({required this.title, required this.imageUrl});

  final String title;
  final String imageUrl;
}

class _BannerData {
  const _BannerData({
    required this.title,
    required this.subtitle,
    required this.ctaColor,
    required this.background,
    required this.imageUrl,
  });

  final String title;
  final String subtitle;
  final Color ctaColor;
  final Color background;
  final String imageUrl;
}
