import 'package:flutter/material.dart';
import 'package:one_app/features/categories/categories_screen.dart';
import 'package:one_app/features/home/home_page.dart';
import 'package:one_app/features/home/widgets/home_header.dart';
import 'package:one_app/features/wishlist/wishlist_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const _settings = <_SettingItemData>[
    _SettingItemData(icon: Icons.person_outline_rounded, label: 'Edit Profile'),
    _SettingItemData(
      icon: Icons.location_on_outlined,
      label: 'Saved Addresses',
    ),
    _SettingItemData(icon: Icons.text_fields_rounded, label: 'Select Language'),
    _SettingItemData(
      icon: Icons.notifications_none_rounded,
      label: 'Notification',
      badge: '5',
    ),
    _SettingItemData(icon: Icons.logout_rounded, label: 'Log Out'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SafeArea(
        child: Column(
          children: [
            const _ProfileTopBar(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: 12),
                children: [
                  const _ProfileIdentityCard(),
                  const Divider(height: 1, color: Color(0xFFE2E2E2)),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(18, 20, 18, 10),
                    child: Text(
                      'Account Settings',
                      style: TextStyle(
                        fontSize: 40 / 2,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF672B63),
                      ),
                    ),
                  ),
                  ..._settings.map((item) => _SettingRow(item: item)),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomNavigationBar(
        selectedIndex: 3,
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
          if (index == 2) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(builder: (_) => const WishlistScreen()),
            );
          }
        },
      ),
    );
  }
}

class _ProfileTopBar extends StatelessWidget {
  const _ProfileTopBar();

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
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 22),
            color: const Color(0xFF143451),
          ),
          const Expanded(
            child: Center(
              child: Text(
                'Profile',
                style: TextStyle(
                  fontSize: 40 / 2,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2A2A2A),
                ),
              ),
            ),
          ),
          const Icon(
            Icons.more_vert_rounded,
            size: 24,
            color: Color(0xFF143451),
          ),
        ],
      ),
    );
  }
}

class _ProfileIdentityCard extends StatelessWidget {
  const _ProfileIdentityCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
      child: Row(
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: const BoxDecoration(
              color: Color(0xFFE8E8E8),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, size: 34, color: Color(0xFF8F8F8F)),
          ),
          const SizedBox(width: 18),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'strawberyy',
                  style: TextStyle(
                    fontSize: 40 / 2,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF363636),
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'berrry@gmail.com',
                  style: TextStyle(
                    fontSize: 16 * 1.2,
                    color: Color(0xFF8B8B8B),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.edit_outlined, size: 24, color: Color(0xFFFF4638)),
        ],
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({required this.item});

  final _SettingItemData item;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE3E3E3))),
      ),
      child: Row(
        children: [
          Icon(item.icon, size: 24, color: const Color(0xFF6C6C6C)),
          const SizedBox(width: 20),
          Expanded(
            child: Row(
              children: [
                Text(
                  item.label,
                  style: const TextStyle(
                    fontSize: 38 / 2,
                    color: Color(0xFF303030),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (item.badge != null) ...[
                  const SizedBox(width: 10),
                  Container(
                    width: 38,
                    height: 38,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFF4638),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      item.badge!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            size: 24,
            color: Color(0xFF6A6A6A),
          ),
        ],
      ),
    );
  }
}

class _SettingItemData {
  const _SettingItemData({required this.icon, required this.label, this.badge});

  final IconData icon;
  final String label;
  final String? badge;
}
