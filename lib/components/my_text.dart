import 'package:flutter/material.dart';
import 'package:scoreboard_manual/core/app_colors.dart';

class MyText extends StatelessWidget {
  final String text;
  final double? size;
  final Color? color;

  const MyText({super.key, required this.text, this.size, this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: 'SevenSegment',
        fontSize: size ?? 16,
        color: color ?? AppColors.primaryColor,
      ),
    );
  }
}
