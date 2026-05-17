import 'package:convo_contacts/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import '../../core/constants/app_sizes.dart';

class AppBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AppBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return currentIndex == 3
        ? SizedBox.shrink()
        : SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width * .11,
              ),
              child: Container(
                color: Colors.transparent,
                margin: const EdgeInsets.only(
                  bottom: AppSpacing.lg,
                ), // 24px from bottom
                child: Container(
                  padding: const EdgeInsets.only(
                    left: AppSpacing.sm, // 8px
                    right: AppSpacing.sm, // 20px
                    top: AppSpacing.md, // 8px
                    bottom: AppSpacing.md, // 8px
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary, // #7132f4
                    borderRadius: BorderRadius.circular(
                      30,
                    ), // 30px border radius
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildNavItem(
                        context,
                        icon: Icons.person_outline_outlined,
                        label: 'Contacts',
                        index: 0,
                      ),
                      _buildNavItem(
                        context,
                        icon: Icons.favorite_border,
                        label: 'Favorites',
                        index: 1,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? AppSpacing.xl : 0, // 20px when selected
          vertical: AppSpacing.sm + AppSpacing.sm, // 12px (4px + 8px)
        ),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(24), // 24px border radius
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: !isSelected ? AppSpacing.lg : 0.0,
              ),
              child: Icon(_getIcon(icon),
              color: isSelected ? Colors.black : Colors.white,
              ),
            ),
            if (isSelected) ...[
              const SizedBox(width: AppSpacing.sm), // 4px gap
              Text(label),
            ],
          ],
        ),
      ),
    );
  }

  IconData _getIcon(IconData icon) {
    if (icon == Icons.person_outline_outlined) return Icons.person_outline_outlined;
    if (icon == Icons.favorite_border) return Icons.favorite_border;
    return Icons.people_outline_outlined; // Return empty string to trigger fallback
  }
}
