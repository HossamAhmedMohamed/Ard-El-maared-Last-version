import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/features/user_features/platforms/presentation/widgets/platform_bottom_sheet.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class MapScreenWithPlatforms extends StatelessWidget {
  const MapScreenWithPlatforms({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(Assets.imagesPlatformMap, fit: BoxFit.fill),
      
          Positioned(
            top: screenHeight * 0.25,
            left: screenWidth * 0.5,
            child: GestureDetector(
              onTap: () {
                GoRouter.of(context).push(AppRouter.platformDetailsScreen);
              },
              child: Image.asset(
                width: 67.w,
                height: 67.h,
                fit: BoxFit.cover,
                Assets.images3ood,
              ),
            ),
          ),
      
           
          Positioned(
            top: screenHeight * 0.4,
            left: screenWidth * 0.2,
            child: GestureDetector(
              onTap: () {
                GoRouter.of(context).push(AppRouter.platformDetailsScreen);
              },
              child: Image.asset(
                width: 67.w,
                height: 67.h,
                fit: BoxFit.cover,
                Assets.imagesDokan,
              ),
            ),
          ),
      
         
          Positioned(
            top: screenHeight * 0.5,
            right: screenWidth * 0.15,  
            child: GestureDetector(
              onTap: () {
                GoRouter.of(context).push(AppRouter.platformDetailsScreen);
              },
              child: Image.asset(
                width: 67.w,
                height: 67.h,
                fit: BoxFit.cover,
                Assets.imagesDokan,
              ),
            ),
          ),
          DraggableBottomSheet(
            screenHeight: screenHeight,
            screenWidth: screenWidth,
          ),
        ],
      ),
    );
  }
}
