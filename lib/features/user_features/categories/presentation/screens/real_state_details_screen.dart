import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/categories/data/models/real_state_filter_model.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/real_state_details_selected_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class RealStateDetailsScreen extends StatelessWidget {
  const RealStateDetailsScreen({super.key});

  static List<RealStateFilterModel> descriptions = [
    RealStateFilterModel(title: "4 غرف", image: Assets.imagesBed),
    RealStateFilterModel(title: "12 م 2", image: Assets.imagesCarbon),
    RealStateFilterModel(title: "12 م 2", image: Assets.imagesCarbon),
  ];
  @override
  Widget build(BuildContext context) {
    // final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "تفاصيل العقار",
              style: AppStyle.styleRegular16(
                context,
              ).copyWith(fontFamily: "Almarai", color: const Color(0xFF3F3D56)),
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

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const RealStateDetailsSelectedImages(),

                const SizedBox(height: 30),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              "بيت للبيع",
                              style: AppStyle.styleRegular16(context).copyWith(
                                fontFamily: "Almarai",
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF1851D5),
                              ),
                            ),
                          ),

                          SizedBox(width: 10.w),

                          Row(
                            children: [
                              Row(
                                children: [
                                  SvgPicture.asset(
                                    width: 18.w,
                                    height: 18.h,
                                    fit: BoxFit.contain,
                                    Assets.imagesClock,
                                  ),

                                  SizedBox(width: 4.w),

                                  Text(
                                    "منذ ساعه",
                                    style: AppStyle.styleRegular13(context)
                                        .copyWith(
                                          color: const Color(0xFF6C6C89),
                                          fontFamily: "Almarai",
                                        ),
                                  ),
                                ],
                              ),

                              SizedBox(width: 15.w),

                              Row(
                                children: [
                                  SvgPicture.asset(
                                    width: 18.w,
                                    height: 18.h,
                                    fit: BoxFit.contain,
                                    color: const Color(0xFF6C6C89),
                                    Assets.imagesViewAuction,
                                  ),

                                  SizedBox(width: 4.w),

                                  Text(
                                    "230 مشاهدة",
                                    style: AppStyle.styleRegular13(context)
                                        .copyWith(
                                          color: const Color(0xFF6C6C89),
                                          fontFamily: "Almarai",
                                        ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),

                      SizedBox(height: 15.h),

                      Padding(
                        padding: EdgeInsets.only(left: 10.w),
                        child: Text(
                          "للبيع بيت في صباح السالم 300 متر زاويه داخليه",
                          style: AppStyle.styleBold20(context).copyWith(
                            fontFamily: "Almarai",
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF3F3D56),
                          ),
                        ),
                      ),

                      SizedBox(height: 15.h),

                      Text(
                        "215,000 د .ك",
                        style: AppStyle.styleBold20(context).copyWith(
                          color: AppColors.accentBlue,
                          fontWeight: FontWeight.w700,
                          fontFamily: "Almarai",
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text(
                        "مواصفات الاعلان",
                        style: AppStyle.styleRegular15(context).copyWith(
                          color: const Color(0xFF3F3D56),
                          fontWeight: FontWeight.w700,
                          fontFamily: "Almarai",
                        ),
                      ),

                      SizedBox(height: 10.h),

                      Container(
                        padding: EdgeInsets.only(
                          left: 10.w,
                          right: 10.w,
                          top: 10.h,
                          bottom: 20.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                        ),

                        child: Wrap(
                          spacing: 13.w,
                          runSpacing: 10.h,
                          children: List.generate(
                            descriptions.length,
                            (index) => Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 5.h,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFDEEBFF),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    descriptions[index].image,
                                    width: 24.w,
                                    height: 24.h,
                                    fit: BoxFit.contain,
                                     
                                    ),
                                  SizedBox(width: 7.w),
                                  Text(
                                    descriptions[index].title,
                                    style: AppStyle.styleRegular16(context)
                                        .copyWith(
                                          color: AppColors.accentBlue,
                                          
                                          fontFamily: "Almarai",
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20.h),

                      Container(
                        padding: EdgeInsets.only(
                          left: 10.w,
                          right: 10.w,
                          top: 10.h,
                          bottom: 20.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "الوصف",
                              style: AppStyle.styleRegular15(context).copyWith(
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF3F3D56),
                                fontFamily: "Almarai",
                              ),
                            ),

                            SizedBox(height: 10.h),

                            Text(
                              "هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق. إذا كنت تحتاج إلى عدد أكبر من الفقرات يتيح لك مولد النص العربى زيادة عدد الفقرات كما تريد",
                              style: AppStyle.styleRegular14(context).copyWith(
                                color: const Color(0xFF6C6C89),

                                fontFamily: "Almarai",
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 20.h),

                      Container(
                        padding: EdgeInsets.only(
                          left: 10.w,
                          right: 10.w,
                          top: 10.h,
                          bottom: 20.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "الموقع",
                              style: AppStyle.styleRegular15(context).copyWith(
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF3F3D56),
                                fontFamily: "Almarai",
                              ),
                            ),

                            SizedBox(height: 10.h),

                            Row(
                              children: [
                                Icon(
                                  Icons.place_outlined,
                                  color: AppColors.accentBlue,
                                  size: 20.sp,
                                ),
                                SizedBox(width: 10.w),

                                Text(
                                  "الجهراء جنوب المطلاع 9 قطعة 3",
                                  style: AppStyle.styleRegular16(context)
                                      .copyWith(
                                        color: const Color(0xFF3F3D56),
                                        fontFamily: "Almarai",
                                      ),
                                ),
                              ],
                            ),

                            SizedBox(height: 10.h),

                            GestureDetector(
                              onTap: () {},
                              child: Image.asset(
                                width: double.infinity,
                                height: 160.h,
                                fit: BoxFit.cover,
                                Assets.imagesLocationOfAdvertisement,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 65.h),

                      Container(
                        padding: EdgeInsets.symmetric(vertical: 20.h),
                        color: Colors.white,
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  width: 33.w,
                                  height: 33.h,
                                  Assets.imagesMohamedAli,
                                ),

                                SizedBox(width: 10.w),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "محمد علي",
                                        style: AppStyle.styleRegular14(context)
                                            .copyWith(
                                              fontFamily: "Almarai",
                                              color: AppColors.accentBlue,
                                            ),
                                      ),

                                      SizedBox(height: 5.h),

                                      Row(
                                        children: [
                                          Text(
                                            '4.5',
                                            style:
                                                AppStyle.styleRegular12(
                                                  context,
                                                ).copyWith(
                                                  color: const Color(
                                                    0xFF484C52,
                                                  ),
                                                ),
                                          ),

                                          // SizedBox(width: 5.w),
                                          Icon(
                                            Icons.star,
                                            color: Colors.amber,
                                            size: 14.sp,
                                          ),

                                          SizedBox(width: 4.w),
                                          Text(
                                            "(50  تقييم)",
                                            style:
                                                AppStyle.styleRegular12(
                                                  context,
                                                ).copyWith(
                                                  color: const Color(
                                                    0xFFF9B023,
                                                  ),
                                                ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                SizedBox(width: 10.w),

                                Row(
                                  children: [
                                    InkWell(
                                      onTap: () {},
                                      child: Container(
                                        width: 40.w,
                                        height: 40.h,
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
                                            Assets.imagesWhatsapp,
                                            width: 28.w,
                                            height: 28.h,
                                          ),
                                        ),
                                      ),
                                    ),

                                    SizedBox(width: 15.w),

                                    InkWell(
                                      onTap: () {},
                                      child: Container(
                                        width: 40.w,
                                        height: 40.h,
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

                                    SizedBox(width: 10.w),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(height: 20.h),
                            SizedBox(
                              width: double.infinity,
                              child: CustomElevatedButton(
                                verticalPadding: 15.h,
                                child: Text(
                                  'اتصل الان',
                                  style: AppStyle.styleSemiBold16(context)
                                      .copyWith(
                                        fontWeight: FontWeight.w400,
                                        color: Colors.white,
                                        fontFamily: "Almarai",
                                      ),
                                ),
                                onPressed: () {},
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ),
        ],
      ),
    );
  }
}
