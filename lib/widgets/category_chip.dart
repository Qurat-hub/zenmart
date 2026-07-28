import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Selectable chip used for category filters and category pickers.
class CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        selectedColor: isDark
            ? AppColors.primaryOnDark.withValues(alpha: 0.25)
            : AppColors.primary.withValues(alpha: 0.15),
        labelStyle: TextStyle(
          color: selected
              ? (isDark ? AppColors.primaryOnDark : AppColors.primary)
              : (isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight),
          fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }
}
