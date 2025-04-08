import 'package:flutter/material.dart';

class CustomImage extends StatelessWidget {
  const CustomImage({
    super.key,
    required this.image,

    required this.maxWidth,
    this.decoration,
  });

  final String image;

  final double maxWidth;
  final Decoration? decoration;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: AspectRatio(
        aspectRatio: 1,
        child: Container(decoration: decoration, child: Image.asset(image)),
      ),
    );
  }
}
