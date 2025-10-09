import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/platforms/data/models/platform_filter_model.dart';
import 'package:ardualmuearid/features/user_features/platforms/presentation/widgets/about_plat_form.dart';
import 'package:ardualmuearid/features/user_features/platforms/presentation/widgets/platform_products.dart';
import 'package:ardualmuearid/features/user_features/platforms/presentation/widgets/platform_rating.dart';
import 'package:ardualmuearid/features/user_features/platforms/presentation/widgets/top_sales.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class PromoterPlatformDetailsScreen extends StatefulWidget {
  const PromoterPlatformDetailsScreen({super.key});

  @override
  State<PromoterPlatformDetailsScreen> createState() =>
      _PromoterPlatformDetailsScreenState();
}

class _PromoterPlatformDetailsScreenState
    extends State<PromoterPlatformDetailsScreen> {
  int selectedPlatformIndex = 0;
  int selectedIndex = 0;
  final List<String> tabs = [
    'منتجاتنا',
    'عن المنصة',
    'الأكثر شراء',
    'التقييمات',
  ];

  static List<Widget> platformFilterWidgets = [
    const PlatformProducts(),
    const AboutPlatForm(),
    const PlatFormTopSales(),
    const PlatformRating(),
  ];
  @override
  Widget build(BuildContext context) {
    List<PlatformFilterModel> platforms = [
      PlatformFilterModel(
        title: "منتجاتنا",
        onTap: () {
          setState(() {
            selectedPlatformIndex = 0;
          });
        },
      ),
      PlatformFilterModel(
        title: "عن المنصة",
        onTap: () {
          setState(() {
            selectedPlatformIndex = 1;
          });
        },
      ),
      PlatformFilterModel(
        title: "الاكثر شراء",
        onTap: () {
          setState(() {
            selectedPlatformIndex = 2;
          });
        },
      ),
      PlatformFilterModel(
        title: "التقييمات",
        onTap: () {
          setState(() {
            selectedPlatformIndex = 3;
          });
        },
      ),
    ];
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                CustomSliverAppBar(
                  appBarHeight: 60.h,
                  title: Text(
                    "تفاصيل المنصة",
                    style: AppStyle.styleRegular14(context).copyWith(
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF3F3D56),
                    ),
                  ),

                  leading: const SizedBox(),
                  actions: [
                    GestureDetector(
                      onTap: () {
                        GoRouter.of(context).pop(context);
                      },
                      child: Icon(
                        Icons.arrow_forward,
                        color: const Color(0xFF292D32),
                        size: 24.sp,
                      ),
                    ),
                  ],
                ),

                // SliverToBoxAdapter(child: SizedBox(height: 20.h)),
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          SizedBox(
                            width: screenWidth,
                            height: screenWidth - 120.h,
                            child: Image.asset(
                              Assets.imagesPlatform,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            left: 20.w,
                            top: 20.h,
                            child: InkWell(
                              onTap: () {},
                              child: Container(
                                width: 35.w,
                                height: 35.h,
                                padding: EdgeInsets.all(3.r),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color(0xFFD1D1DB),
                                    width: 1.w,
                                  ),
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    Assets.imagesNewwwInactiveHeart,
                                    width: 24.w,
                                    height: 24.h,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 20.h),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              child: Row(
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "مثقال للعود",
                                        style: AppStyle.styleSemiBold20(
                                          context,
                                        ).copyWith(color: Colors.black),
                                      ),

                                      // SizedBox(height: 8.h),
                                      Text(
                                        "لافخم العطور",
                                        style: AppStyle.styleRegular12(context)
                                            .copyWith(
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.accentBlue,
                                            ),
                                      ),
                                    ],
                                  ),

                                  const Spacer(),

                                  InkWell(
                                    onTap: () {
                                      GoRouter.of(
                                        context,
                                      ).push(AppRouter.chatScreen);
                                    },
                                    child: Container(
                                      width: 37.w,
                                      height: 37.h,
                                      padding: EdgeInsets.all(3.r),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: const Color(0xFFD1D1DB),
                                          width: 1.w,
                                        ),
                                      ),
                                      child: Center(
                                        child: SvgPicture.asset(
                                          Assets.imagesChat,
                                          width: 24.w,
                                          height: 24.h,
                                        ),
                                      ),
                                    ),
                                  ),

                                  SizedBox(width: 15.w),

                                  InkWell(
                                    onTap: () {},
                                    child: Container(
                                      width: 37.w,
                                      height: 37.h,
                                      padding: EdgeInsets.all(3.r),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: const Color(0xFFD1D1DB),
                                          width: 1.w,
                                        ),
                                      ),
                                      child: Center(
                                        child: SvgPicture.asset(
                                          Assets.imagesSharePlatform,
                                          width: 20.w,
                                          height: 20.h,
                                        ),
                                      ),
                                    ),
                                  ),

                                  SizedBox(width: 10.w),
                                ],
                              ),
                            ),

                            SizedBox(height: 20.h),

                            Container(
                              clipBehavior: Clip.antiAlias,
                              width: screenWidth,
                              height: 60.h,
                              // padding: EdgeInsets.all(2.r),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: const Color(0xFFD1D1DB),
                                  width: 1.w,
                                ),
                              ),

                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: List.generate(
                                    platforms.length,
                                    (index) => GestureDetector(
                                      onTap: platforms[index].onTap,
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 20.w,
                                        ),
                                        decoration: BoxDecoration(
                                          color: index == selectedPlatformIndex
                                              ? AppColors.accentBlue.withAlpha(
                                                  10,
                                                )
                                              : Colors.transparent,
                                          border: index == selectedPlatformIndex
                                              ? Border(
                                                  bottom: BorderSide(
                                                    color: AppColors.accentBlue,
                                                    width: 1.5.w,
                                                  ),
                                                )
                                              : null,
                                        ),

                                        child: Center(
                                          child: Text(
                                            platforms[index].title,
                                            style:
                                                AppStyle.styleRegular14(
                                                  context,
                                                ).copyWith(
                                                  fontWeight:
                                                      index ==
                                                          selectedPlatformIndex
                                                      ? FontWeight.w600
                                                      : FontWeight.w400,
                                                  color:
                                                      index ==
                                                          selectedPlatformIndex
                                                      ? AppColors.accentBlue
                                                      : const Color(0xFF6C6C89),
                                                ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: 20.h),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                platformFilterWidgets[selectedPlatformIndex],

                SliverToBoxAdapter(
                  child: SizedBox(
                    height: MediaQuery.of(context).viewInsets.bottom,
                  ),
                ),
              ],
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              color: const Color(0xFFFAFAFA),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      top: 20.h,
                      left: 15.w,
                      right: 15.w,
                      bottom: 20.h,
                    ),
                    child: CustomElevatedButtonWithoutGradient(
                      elevation: 0,
                      backgroundColor: const Color(0xFF008000),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "ترويج للمنصة",
                            style: AppStyle.styleRegular16(context).copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          SizedBox(width: 10.w),

                          SvgPicture.asset(
                            Assets.imagesActiveTarweeg,
                            width: 20.w,
                            height: 20.h,
                            fit: BoxFit.contain,
                          ),
                        ],
                      ),
                      onPressed: () {
                        GoRouter.of(context).push(AppRouter.platformForPromotingScreen);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
