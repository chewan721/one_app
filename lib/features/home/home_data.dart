import 'package:flutter/material.dart';
import 'package:one_app/features/home/home_models.dart';

const homeCategories = <HomeCategoryItem>[
  HomeCategoryItem(
    label: 'Women',
    imageUrl: 'assets/images/products/women_blazer_look.jpg',
  ),
  HomeCategoryItem(
    label: 'Men',
    imageUrl: 'assets/images/products/women_blazer_look.jpg',
  ),
  HomeCategoryItem(
    label: 'Shoes',
    imageUrl: 'assets/images/products/white_street_sneakers.jpg',
  ),
  HomeCategoryItem(
    label: 'Bags',
    imageUrl: 'assets/images/products/cream_tote_bag.jpg',
  ),
];

const mostPopularItems = <HomeProductCardData>[
  HomeProductCardData(
    title: 'Fashion',
    price: '\$145.00',
    oldPrice: '\$199.00',
    imageUrl: 'assets/images/products/ivory_office_blazer.jpg',
  ),
  HomeProductCardData(
    title: 'Electronics',
    price: '\$118.00',
    oldPrice: '\$165.00',
    imageUrl: 'assets/images/products/gold_dial_watch.jpg',
  ),
  HomeProductCardData(
    title: 'Jewellery',
    price: '\$82.00',
    oldPrice: '\$120.00',
    imageUrl: 'assets/images/products/pearl_jewellery_set.jpg',
  ),
];

const homeDeals = <HomeMiniDealData>[
  HomeMiniDealData(
    title: 'Summer Dresses',
    subtitle: 'Up to 60% off',
    imageUrl: 'assets/images/products/rose_midi_dress.jpg',
    backgroundColor: Color(0xFFFBEAF2),
  ),
  HomeMiniDealData(
    title: 'Denim Jackets',
    subtitle: 'From \$59',
    imageUrl: 'assets/images/products/women_blazer_look.jpg',
    backgroundColor: Color(0xFFFFEEF5),
  ),
  HomeMiniDealData(
    title: 'Handbags',
    subtitle: 'Up to 45% off',
    imageUrl: 'assets/images/products/cream_tote_bag.jpg',
    backgroundColor: Color(0xFFF8EEF4),
  ),
];

const popularItems = <HomePopularListItemData>[
  HomePopularListItemData(
    title: 'Oversized Cotton Hoodie',
    subtitle: 'Warm fleece, relaxed fit',
    discount: '25% off',
    oldPrice: '\$89',
    price: '\$67',
    imageUrl: 'assets/images/products/graphic_oversized_tshirt.jpg',
  ),
  HomePopularListItemData(
    title: 'Slim Fit Chino Pants',
    subtitle: 'Stretch comfort, beige',
    discount: '30% off',
    oldPrice: '\$75',
    price: '\$52',
    imageUrl: 'assets/images/products/beige_slim_trousers.jpg',
  ),
  HomePopularListItemData(
    title: 'Leather Tote Bag',
    subtitle: 'Minimal style, daily use',
    discount: '18% off',
    oldPrice: '\$120',
    price: '\$98',
    imageUrl: 'assets/images/products/cream_tote_bag.jpg',
  ),
];

const topSelectionItems = <HomeMiniDealData>[
  HomeMiniDealData(
    title: 'Party Wear Heels',
    subtitle: 'Hot picks today',
    imageUrl: 'assets/images/products/blush_pointed_heels.jpg',
    backgroundColor: Color(0xFFFBEFF4),
  ),
  HomeMiniDealData(
    title: 'Luxury Wrist Watch',
    subtitle: 'Best sellers',
    imageUrl: 'assets/images/products/gold_dial_watch.jpg',
    backgroundColor: Color(0xFFFFEEF5),
  ),
];
