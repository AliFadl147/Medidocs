import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomSvgPicture extends StatelessWidget {
  const CustomSvgPicture({
    super.key,
    required this.image,
    this.color,
    required this.maxWidth,
    this.decoration,
  });

  final String image;
  final Color? color;
  final double maxWidth;
  final Decoration? decoration;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: AspectRatio(
        aspectRatio: 1,
        child: Container(
          decoration: decoration,
          child: SvgPicture.asset(image),
        ),
      ),
    );
  }
}
