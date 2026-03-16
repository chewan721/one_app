import 'package:flutter/material.dart';

class HomeCategoryItem {
  const HomeCategoryItem({required this.label, this.imageUrl});

  final String label;
  final String? imageUrl;
}

class HomeProductCardData {
  const HomeProductCardData({
    required this.title,
    required this.price,
    required this.oldPrice,
    required this.imageUrl,
  });

  final String title;
  final String price;
  final String oldPrice;
  final String imageUrl;
}

class HomeMiniDealData {
  const HomeMiniDealData({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.backgroundColor,
  });

  final String title;
  final String subtitle;
  final String imageUrl;
  final Color backgroundColor;
}

class HomePopularListItemData {
  const HomePopularListItemData({
    required this.title,
    required this.subtitle,
    required this.discount,
    required this.oldPrice,
    required this.price,
    required this.imageUrl,
  });

  final String title;
  final String subtitle;
  final String discount;
  final String oldPrice;
  final String price;
  final String imageUrl;
}

