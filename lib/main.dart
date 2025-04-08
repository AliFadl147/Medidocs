import 'package:flutter/material.dart';
import 'package:medidocs/core/utils/app_colors.dart';
import 'package:medidocs/core/utils/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const Medidocs());
}

class Medidocs extends StatelessWidget {
  const Medidocs({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: AppRouter.router,
      theme: ThemeData(primaryColor: AppColors.kPrimaryColor),
    );
  }
}
