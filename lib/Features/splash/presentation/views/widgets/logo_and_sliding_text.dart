import 'package:flutter/material.dart';
import 'package:medidocs/Features/splash/presentation/views/widgets/sliding_text.dart';
import 'package:medidocs/core/utils/app_images.dart';
import 'package:medidocs/core/utils/size_config.dart';

class LogoAndSlidingText extends StatelessWidget {
  const LogoAndSlidingText({super.key, required this.slidingAnimation});

  final Animation<Offset> slidingAnimation;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Image.asset(
                Assets.imagesLogo,
                width: SizeConfig.width * 0.25,
                height: SizeConfig.width * 0.25,
              ),
            ),
          ),
          SizedBox(height: 16,),
          SlidingText(slidingAnimation: slidingAnimation),
        ],
      ),
    );
  }
}
