import 'package:assignment/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ToolCard extends StatelessWidget {
  const ToolCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  final String icon;
  final String title;
  final String description;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: .all(20),
        decoration: BoxDecoration(color: color, borderRadius: .circular(20)),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                SvgPicture.asset(
                  icon,
                  // width: 32,
                  height: 40,
                ),
                Icon(Icons.arrow_forward, size: 24),
              ],
            ),
            Spacer(),
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: .bold,
                color: AppColors.black,
              ),
            ),
            SizedBox(height: 8),
            SizedBox(
              width: 120,
              child: Text(
                description,
                overflow: .ellipsis,
                maxLines: 3,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.grey700,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
