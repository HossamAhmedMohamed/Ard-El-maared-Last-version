import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AdsSuccessScreen extends StatelessWidget {
  const AdsSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: CustomScrollView(
          slivers: [
            CustomSliverAppBar(
              appBarHeight: 60.h,
              title: Text(
                "اضافة الاعلان بنجاح",
                style: AppStyle.styleRegular16(context).copyWith(
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF3F3D56),
                  fontFamily: "Almarai",
                ),
              ),

              leading: const SizedBox(),
              actions: const [],
            ),

            SliverToBoxAdapter(child: SizedBox(height: 60.h)),

            SliverToBoxAdapter(
              child: Container(
                width: 102.w,
                height: 102.h,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.green,
                ),
                child: Center(
                  child: Icon(Icons.check, color: Colors.white, size: 50.sp),
                ),
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: 20.h)),

            SliverToBoxAdapter(
              child: Text(
                textAlign: TextAlign.center,
                "تم إرسال إعلانك بنجاح!",
                style: AppStyle.styleBold20(
                  context,
                ).copyWith(color: AppColors.accentBlue, fontFamily: "Almarai"),
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: 10.h)),

            SliverToBoxAdapter(
              child: Text(
                textAlign: TextAlign.center,
                "اعلانك  قيد المراجعة من قبل الإدارة ,  سيتم إشعارك فور الموافقة أو في حال وجود ملاحظات.⏳ ",
                style: AppStyle.styleRegular16(
                  context,
                ).copyWith(color: AppColors.black, fontFamily: "Almarai"),
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: 40.h)),

            SliverToBoxAdapter(
              child: CustomElevatedButton(
                verticalPadding: 12.h,
                gradient: const LinearGradient(
                  colors: [AppColors.accentBlue, AppColors.accentBlue],
                ),
                onPressed: () {
                  GoRouter.of(context).goNamed(AppRouter.selectingFromBottomNavBar);
                },
                child: Row(
                  children: [
                    Text(
                      "الذهاب للصفحة الرئيسية",
                      style: AppStyle.styleSemiBold20(
                        context,
                      ).copyWith(color: AppColors.white),
                    ),
                    SizedBox(width: 10.w),
                    Icon(
                      color: Colors.white,
                      Icons.arrow_forward_ios,
                      size: 20.sp,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
