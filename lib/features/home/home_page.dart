import 'package:flutter/material.dart';
import 'package:one_app/features/cart/cart_screen.dart';
import 'package:one_app/features/categories/fashion_screen.dart';
import 'package:one_app/features/categories/categories_screen.dart';
import 'package:one_app/features/home/home_data.dart';
import 'package:one_app/features/home/widgets/home_common.dart';
import 'package:one_app/features/home/widgets/home_drawer.dart';
import 'package:one_app/features/home/widgets/home_header.dart';
import 'package:one_app/features/home/widgets/home_sections.dart';
import 'package:one_app/features/profile/profile_screen.dart';
import 'package:one_app/features/search/search_screen.dart';
import 'package:one_app/features/wishlist/wishlist_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 900;

        void navigateToProducts([String? category]) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => FashionScreen(selectedCategory: category),
            ),
          );
        }

        return Scaffold(
          backgroundColor: const Color(0xFFF6F1EC),
          drawer: HomeMenuDrawer(
            onItemTap: (label) {
              if (label == 'My Cart' || label == 'Orders') {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const CartScreen()),
                );
                return;
              }

              if (label == 'Profile') {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ProfileScreen(),
                  ),
                );
                return;
              }

              if (label == 'Featured') {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const CategoriesScreen(),
                  ),
                );
                return;
              }

              if (label == 'Logout') {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute<void>(builder: (_) => const HomePage()),
                  (_) => false,
                );
                return;
              }

              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const FashionScreen()),
              );
            },
          ),
          body: SafeArea(
            child: Column(
              children: [
                Builder(
                  builder: (context) {
                    return HomeHeader(
                      onMenuTap: () => Scaffold.of(context).openDrawer(),
                      onSearchTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const SearchScreen(),
                          ),
                        );
                      },
                      onCartTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const CartScreen(),
                          ),
                        );
                      },
                    );
                  },
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const HomeHeroSection(),
                        const SizedBox(height: 18),
                        HomeSectionHeader(
                          title: 'Popular Categories',
                          actionText: 'See all',
                          onActionTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const CategoriesScreen(),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 10),
                        HomeCategorySection(
                          items: homeCategories,
                          isDesktop: isDesktop,
                          onCategoryTap: (item) {
                            navigateToProducts(item.label);
                          },
                        ),
                        const SizedBox(height: 18),
                        const HomeSaleCountdownBanner(),
                        const SizedBox(height: 18),
                        HomeSectionHeader(
                          title: 'Featured Now',
                          actionText: 'View all',
                          onActionTap: () => navigateToProducts(),
                        ),
                        const SizedBox(height: 12),
                        HomeMostPopularSection(
                          items: mostPopularItems,
                          isDesktop: isDesktop,
                          onItemTap: (_) => navigateToProducts(),
                        ),
                        const SizedBox(height: 18),
                        HomeSectionHeader(
                          title: 'Easy To Wear',
                          actionText: 'See more',
                          onActionTap: () => navigateToProducts(),
                        ),
                        const SizedBox(height: 10),
                        HomePopularItemsSection(
                          items: popularItems,
                          onItemTap: (_) => navigateToProducts(),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: HomeBottomNavigationBar(
            selectedIndex: 0,
            onTap: (index) {
              if (index == 1) {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const CategoriesScreen(),
                  ),
                );
              }
              if (index == 2) {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const WishlistScreen(),
                  ),
                );
              }
              if (index == 3) {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ProfileScreen(),
                  ),
                );
              }
            },
          ),
        );
      },
    );
  }
}
