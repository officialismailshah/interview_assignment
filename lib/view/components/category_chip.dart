import 'package:assignment/utils/colors.dart';
import 'package:flutter/material.dart';

class CategoryChip extends StatelessWidget {
  const CategoryChip({super.key, required this.label, required this.emoji});
  final String label;
  final String emoji;
  @override
  Widget build(BuildContext context) {
    final String selectedCategory = 'All';

    bool isSelected = selectedCategory == label;
    return Container(
      padding: .symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? Colors.black : AppColors.white,
        borderRadius: .circular(25),
      ),
      child: Row(
        mainAxisSize: .min,
        children: [
          if (emoji.isNotEmpty) ...[
            Text(emoji, style: TextStyle(fontSize: 16)),
            SizedBox(width: 6),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: .w600,
              color: isSelected ? AppColors.white : AppColors.black,
            ),
          ),
        ],
      ),
    );
  }
}
