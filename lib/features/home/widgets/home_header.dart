import 'package:flutter/material.dart';
import 'package:one_app/features/cart/cart_store.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.onMenuTap,
    required this.onSearchTap,
    required this.onCartTap,
  });

  final VoidCallback onMenuTap;
  final VoidCallback onSearchTap;
  final VoidCallback onCartTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFEED6E2))),
      ),
      child: Row(
        children: [
          _SquareIconButton(icon: Icons.menu_rounded, onTap: onMenuTap),
          const SizedBox(width: 16),
          const Expanded(
            child: Text(
              'Home',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF4A1F3D),
              ),
            ),
          ),
          _HeaderActionIcon(icon: Icons.search_rounded, onTap: onSearchTap),
          const SizedBox(width: 18),
          const _HeaderActionIcon(icon: Icons.favorite_border_rounded),
          const SizedBox(width: 18),
          Stack(
            clipBehavior: Clip.none,
            children: [
              _HeaderActionIcon(
                icon: Icons.shopping_cart_outlined,
                onTap: onCartTap,
              ),
              Positioned(
                top: -8,
                right: -10,
                child: ValueListenableBuilder<List<CartLineItem>>(
                  valueListenable: CartStore.instance.items,
                  builder: (context, _, _) {
                    final count = CartStore.instance.itemCount;
                    if (count == 0) {
                      return const SizedBox.shrink();
                    }

                    return _CartBadge(count: count);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class HomeBottomNavigationBar extends StatelessWidget {
  const HomeBottomNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEED6E2))),
      ),
      padding: const EdgeInsets.only(top: 8, bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavButton(
            icon: Icons.home_outlined,
            label: 'Home',
            active: selectedIndex == 0,
            onTap: () => onTap(0),
          ),
          _NavButton(
            icon: Icons.grid_view_outlined,
            label: 'Categories',
            active: selectedIndex == 1,
            onTap: () => onTap(1),
          ),
          _NavButton(
            icon: Icons.favorite_border_rounded,
            label: 'Wishlist',
            active: selectedIndex == 2,
            onTap: () => onTap(2),
          ),
          _NavButton(
            icon: Icons.person_outline_rounded,
            label: 'Profile',
            active: selectedIndex == 3,
            onTap: () => onTap(3),
          ),
        ],
      ),
    );
  }
}

class _SquareIconButton extends StatelessWidget {
  const _SquareIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFECD8E2)),
          ),
          child: Icon(icon, color: const Color(0xFF6A235C), size: 28),
        ),
      ),
    );
  }
}

class _HeaderActionIcon extends StatelessWidget {
  const _HeaderActionIcon({required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final iconSize = MediaQuery.of(context).size.width < 390 ? 27.0 : 30.0;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Icon(icon, color: const Color(0xFF6A235C), size: iconSize),
      ),
    );
  }
}

class _CartBadge extends StatelessWidget {
  const _CartBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      decoration: const BoxDecoration(
        color: Color(0xFFFF4F92),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        '$count',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final color = active ? const Color(0xFFFF4F92) : const Color(0xFF7E5B73);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

