import 'dart:ui';

import 'package:assignment/utils/colors.dart';

class DummyData {
  DummyData({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });
  final String icon;
  final String title;
  final String description;
  final Color color;
}

final List<DummyData> tools = [
  DummyData(
    icon: 'assets/svg/math.svg',
    title: 'Maths',
    description: 'See step-by-step answers of any problem',
    color: AppColors.milkWhite,
  ),
  DummyData(
    icon: 'assets/svg/globe.svg',
    title: 'Science',
    description: 'Get complex topics explained in simpler terms',
    color: AppColors.milkWhite,
  ),
  DummyData(
    icon: 'assets/svg/page.svg',
    title: 'Write Articles',
    description: 'Create paragraph, essays and stories in seconds',
    color: AppColors.milkWhite,
  ),
  DummyData(
    icon: 'assets/svg/logo.svg',
    title: 'Check Grammar',
    description: 'Write with better fluency and zero mistakes',
    color: AppColors.milkWhite,
  ),
  DummyData(
    icon: 'assets/svg/language.svg',
    title: 'Translate',
    description: 'Learn new languages without going to a tutor.',
    color: AppColors.milkWhite,
  ),
  DummyData(
    icon: 'assets/svg/message.svg',
    title: 'Write Email',
    description: 'Save time by composing mail with appropriate tone',
    color: AppColors.milkWhite,
  ),
];
