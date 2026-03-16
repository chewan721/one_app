import 'package:flutter/material.dart';

class HomeSectionHeader extends StatelessWidget {
  const HomeSectionHeader({
    super.key,
    required this.title,
    required this.actionText,
    this.dark = true,
    this.onActionTap,
  });

  final String title;
  final String actionText;
  final bool dark;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    final titleColor = dark ? const Color(0xFFB01762) : Colors.white;
    final actionColor = dark ? const Color(0xFF9A5B7F) : Colors.white;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              color: titleColor,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          InkWell(
            onTap: onActionTap,
            borderRadius: BorderRadius.circular(10),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
              child: Row(
                children: [
                  Text(
                    actionText,
                    style: TextStyle(color: actionColor, fontSize: 16),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: actionColor,
                    size: 24,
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

class HomeNetworkImage extends StatelessWidget {
  const HomeNetworkImage({
    super.key,
    required this.imageUrl,
    required this.fit,
    required this.placeholderColor,
    this.padding,
  });

  final String imageUrl;
  final BoxFit fit;
  final Color placeholderColor;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final isAsset = imageUrl.startsWith('assets/');

    final image = isAsset
        ? Image.asset(
            imageUrl,
            fit: fit,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (context, error, stackTrace) {
              return ColoredBox(
                color: placeholderColor,
                child: const Center(
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    color: Color(0xFF9B9B9B),
                  ),
                ),
              );
            },
          )
        : Image.network(
            imageUrl,
            fit: fit,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (context, error, stackTrace) {
              return ColoredBox(
                color: placeholderColor,
                child: const Center(
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    color: Color(0xFF9B9B9B),
                  ),
                ),
              );
            },
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) {
                return child;
              }

              return ColoredBox(
                color: placeholderColor,
                child: const Center(
                  child: SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              );
            },
          );

    if (padding == null) {
      return image;
    }

    return Padding(padding: padding!, child: image);
  }
}

