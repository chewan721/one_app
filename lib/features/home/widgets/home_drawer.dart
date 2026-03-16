import 'package:flutter/material.dart';

class HomeMenuDrawer extends StatelessWidget {
  const HomeMenuDrawer({super.key, required this.onItemTap});

  final ValueChanged<String> onItemTap;

  static const _items = <_DrawerItemData>[
    _DrawerItemData(icon: Icons.home_outlined, label: 'Home', selected: true),
    _DrawerItemData(icon: Icons.layers_outlined, label: 'Products'),
    _DrawerItemData(
      icon: Icons.format_list_bulleted_rounded,
      label: 'Featured',
    ),
    _DrawerItemData(icon: Icons.favorite_border_rounded, label: 'Wishlist'),
    _DrawerItemData(icon: Icons.sync_alt_rounded, label: 'Orders'),
    _DrawerItemData(icon: Icons.shopping_cart_outlined, label: 'My Cart'),
    _DrawerItemData(icon: Icons.person_outline_rounded, label: 'Profile'),
    _DrawerItemData(icon: Icons.logout_rounded, label: 'Logout'),
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final drawerWidth = screenWidth < 900
        ? (screenWidth * 0.82).clamp(250.0, 340.0)
        : screenWidth * 0.25;

    return Drawer(
      width: drawerWidth,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: SafeArea(
        child: Container(
          color: const Color(0xFFFBF3F8),
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
          child: Column(
            children: [
              const _DrawerProfileHeader(),
              const SizedBox(height: 14),
              Expanded(
                child: ListView.separated(
                  itemCount: _items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 4),
                  itemBuilder: (context, index) => _DrawerMenuTile(
                    item: _items[index],
                    onTap: () {
                      Navigator.of(context).pop();
                      onItemTap(_items[index].label);
                    },
                  ),
                ),
              ),
              const Divider(height: 10, color: Color(0xFFDCDCDC)),
              const SizedBox(height: 6),
              const _ThemeRow(),
              const SizedBox(height: 10),
              const _DarkModeRow(),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerProfileHeader extends StatelessWidget {
  const _DrawerProfileHeader();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'strawberyy',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Color(0xFF2B2B2B),
          ),
        ),
        SizedBox(height: 4),
        Text(
          'berrry@gmail.com',
          style: TextStyle(fontSize: 14, color: Color(0xFFFF4F92)),
        ),
      ],
    );
  }
}

class _DrawerMenuTile extends StatelessWidget {
  const _DrawerMenuTile({required this.item, required this.onTap});

  final _DrawerItemData item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = item.selected ? Colors.white : Colors.transparent;
    final arrowColor = item.selected
        ? const Color(0xFF1C1C1C)
        : const Color(0xFF9C9C9C);

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(item.icon, color: const Color(0xFFFF4F92), size: 30),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 34 / 2,
                  color: Color(0xFF252525),
                ),
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: arrowColor, size: 34),
          ],
        ),
      ),
    );
  }
}

class _ThemeRow extends StatelessWidget {
  const _ThemeRow();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Icon(Icons.palette_outlined, color: Color(0xFFFF4F92), size: 30),
        SizedBox(width: 12),
        Expanded(
          child: Text(
            'Color Theme',
            style: TextStyle(fontSize: 36 / 2, color: Color(0xFF3A3A3A)),
          ),
        ),
        Text(
          'Active',
          style: TextStyle(fontSize: 34 / 2, color: Color(0xFF666666)),
        ),
        SizedBox(width: 8),
        _ActiveChip(),
      ],
    );
  }
}

class _DarkModeRow extends StatelessWidget {
  const _DarkModeRow();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Icon(Icons.dark_mode_outlined, color: Color(0xFFFF4F92), size: 30),
        SizedBox(width: 12),
        Expanded(
          child: Text(
            'Dark Mode',
            style: TextStyle(fontSize: 36 / 2, color: Color(0xFF3A3A3A)),
          ),
        ),
        _ToggleStub(),
      ],
    );
  }
}

class _ActiveChip extends StatelessWidget {
  const _ActiveChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        color: const Color(0xFFFF4F92),
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}

class _ToggleStub extends StatelessWidget {
  const _ToggleStub();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 62,
      height: 34,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: const Color(0xFFEDEDED),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          width: 28,
          height: 28,
          decoration: const BoxDecoration(
            color: Color(0xFFD5D5D5),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

class _DrawerItemData {
  const _DrawerItemData({
    required this.icon,
    required this.label,
    this.selected = false,
  });

  final IconData icon;
  final String label;
  final bool selected;
}
