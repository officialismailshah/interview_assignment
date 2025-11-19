import 'package:assignment/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Row(
          children: [
            Text(
              'Hello ',
              style: TextStyle(
                fontSize: 36,
                fontWeight: .w300,
                color: AppColors.grey600,
              ),
            ),
            Text(
              'John',
              style: TextStyle(
                fontSize: 36,
                fontWeight: .bold,
                color: Colors.black,
              ),
            ),
            Text('👋', style: TextStyle(fontSize: 36)),
          ],
        ),
        Container(
          padding: .symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.peachOrange,
            borderRadius: .circular(25),
          ),
          child: Row(
            children: [
              Container(
                padding: .all(4),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(
                  'assets/svg/coin.svg',
                  width: 16,
                  height: 16,
                ),
              ),
              SizedBox(width: 8),
              Text(
                '5',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: .bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
