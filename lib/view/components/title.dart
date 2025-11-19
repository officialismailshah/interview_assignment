import 'package:assignment/utils/colors.dart';
import 'package:flutter/material.dart';

class CustomTitle extends StatelessWidget {
  const CustomTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Your ',
            style: TextStyle(
              fontSize: 32,
              fontWeight: .w300,
              color: AppColors.grey600,
            ),
          ),
          TextSpan(
            text: 'Homework Toolkit',
            style: TextStyle(
              fontSize: 32,
              fontWeight: .bold,
              color: AppColors.black,
            ),
          ),
        ],
      ),
    );
  }
}