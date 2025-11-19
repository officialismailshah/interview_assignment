import 'package:assignment/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NavItem extends StatelessWidget {
  const NavItem({
    super.key,
    required this.icon,
    this.label,
    required this.index,
    required this.isSelected,
    this.isCenter = false,
  });
  final String icon;
  final String? label;
  final int index;
  final bool isSelected;
  final bool isCenter;

  @override
  Widget build(BuildContext context) {
    if (isCenter) {
      return Container(
        width: 64,
        height: 64,
        padding: .all(15),
        decoration: BoxDecoration(
          gradient: AppColors.gradient,
          borderRadius: .circular(20),
        ),
        child: SvgPicture.asset(icon, height: 20),
      );
    }

    return Column(
      mainAxisSize: .min,
      children: [
        SvgPicture.asset(
          icon,
          colorFilter: ColorFilter.mode(
            isSelected ? AppColors.black : AppColors.grey400,
            BlendMode.srcIn,
          ),
          height: 28,
        ),
        SizedBox(height: 4),
        Text(
          label ?? '',
          style: TextStyle(
            fontSize: 12,
            color: isSelected ? AppColors.black : AppColors.grey400,
            fontWeight: isSelected ? .w600 : .normal,
          ),
        ),
      ],
    );
  }
}
