import 'package:flutter/material.dart';
import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:medidocs/Features/splash/data/models/medidoc_page_model.dart';
import 'package:medidocs/core/utils/app_images.dart';

class CustomPageView extends StatelessWidget {
  CustomPageView({super.key, required this.pageController});

  final PageController pageController;

  final listOfPages = [
    const MedidocPageModel(
      image: Assets.imagesOnboarding1,
    ),
    const MedidocPageModel(
      image: Assets.imagesOnboarding2,
    ),
    const MedidocPageModel(
      image: Assets.imagesOnboarding3,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ExpandablePageView(
      controller: pageController,
      scrollDirection: Axis.horizontal,
      children: List.generate(
        listOfPages.length,
        (index) => FittedBox(
          fit: BoxFit.scaleDown,
          child: Image.asset(listOfPages[index].image)),
      ),
    );
  }
}
