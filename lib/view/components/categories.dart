import 'package:assignment/view/components/category_chip.dart';
import 'package:flutter/material.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: .horizontal,
      child: Row(
        children: [
          CategoryChip(label: 'All', emoji: ''),
          SizedBox(width: 12),
          CategoryChip(label: 'Academic', emoji: '🏛️'),
          SizedBox(width: 12),
          CategoryChip(label: 'Writing', emoji: '✍️'),
        ],
      ),
    );
  }
}
