import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:marquee/marquee.dart';

class ShowYourAdvertisementWidget extends StatelessWidget {
  const ShowYourAdvertisementWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: GestureDetector(
        onTap: () {
          GoRouter.of(context).push(AppRouter.advertisementsViews);
        },
        child: Column(
          children: [
            Image.asset(Assets.imagesDiscountsHome, fit: BoxFit.cover),
            Container(
              height: 50, 
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                     Color(0xFF3546D7),
                     Color(0xFF345A93)
               
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
              ),  
              child: Marquee(
               
                text:
                    '   اعرض اعلاناتك الان                ✨           ',
                style: AppStyle.styleRegular16(context).copyWith(
                  color: Colors.white,
                  fontFamily: "Almarai",
                ),
                 
                velocity: 50.0,
               
                blankSpace: 0.w,
               
                pauseAfterRound: const Duration(seconds: 0),
             
                textDirection: TextDirection.rtl,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
