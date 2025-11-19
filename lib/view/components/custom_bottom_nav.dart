import 'package:assignment/utils/colors.dart';
import 'package:assignment/view/components/nav_item.dart';
import 'package:flutter/material.dart';

class CustoBottomNav extends StatelessWidget {
  const CustoBottomNav({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: AppColors.white),
      child: SafeArea(
        child: Padding(
          padding: .symmetric(horizontal: 20, vertical: 12),
          child: Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              NavItem(
                icon: "assets/svg/home.svg",
                label: 'Home',
                isSelected: true,
                index: 0,
              ),
              NavItem(
                icon: "assets/svg/messages.svg",
                label: 'AI Tutor',
                isSelected: false,
                index: 1,
              ),
              NavItem(
                icon: "assets/svg/scanner.svg",
                isSelected: false,
                isCenter: true,
                index: 2,
              ),
              NavItem(
                icon: "assets/svg/tube.svg",
                isSelected: false,
                label: "Quiz",
    
                index: 3,
              ),
              NavItem(
                icon: "assets/svg/profile.svg",
                isSelected: false,
                label: "Me",
                index: 4,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
