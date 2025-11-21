import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class PlatformsScreen extends StatelessWidget {
  const PlatformsScreen({super.key, this.scrollController});
  final ScrollController? scrollController;
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return CustomScrollView(
      controller: scrollController,
      slivers: [
        SliverToBoxAdapter(child: SizedBox(height: 15.h)),

        SliverToBoxAdapter(
          child: Center(
            child: Container(
              width: 150.w,
              height: 5.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.r),
                color: const Color(0xFF344054).withAlpha(50),
              ),
            ),
          ),
        ),

        // const PlatFormSliverAppBar(),
        SliverToBoxAdapter(child: SizedBox(height: 30.h)),

        SliverToBoxAdapter(
          child: Center(
            child: Text(
              "لا توجد منصات الان",
              style: AppStyle.styleBold20(context).copyWith(
                color: Colors.black,
                fontFamily: "Almarai",
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        // SliverToBoxAdapter(
        //   child: Padding(
        //     padding: EdgeInsets.symmetric(horizontal: 20.w),
        //     child: Row(
        //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //       children: [
        //         Text(
        //           "المنصات",
        //           style: AppStyle.styleSemiBold20(
        //             context,
        //           ).copyWith(color: Colors.black, fontWeight: FontWeight.w500),
        //         ),

        //         // Row(
        //         //   children: [
        //         //     Container(
        //         //       height: 35.h,
        //         //       padding: EdgeInsets.symmetric(horizontal: 10.w),
        //         //       decoration: BoxDecoration(
        //         //         color: Colors.white,
        //         //         border: Border.all(
        //         //           color: const Color(0xFF6C6C89),
        //         //           width: 1.w,
        //         //         ),
        //         //         borderRadius: BorderRadius.circular(10.r),
        //         //       ),
        //         //       child: Row(
        //         //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //         //         children: [
        //         //           SvgPicture.asset(
        //         //             Assets.imagesSort,
        //         //             width: 16.w,
        //         //             height: 16.h,
        //         //             fit: BoxFit.contain,
        //         //           ),

        //         //           SizedBox(width: 5.w),

        //         //           Text(
        //         //             "ترتيب",
        //         //             style: AppStyle.styleRegular12(context).copyWith(
        //         //               fontFamily: "IBM Plex Sans Arabic",
        //         //               fontWeight: FontWeight.w400,
        //         //               color: const Color(0xFF6C6C89),
        //         //             ),
        //         //           ),
        //         //         ],
        //         //       ),
        //         //     ),

        //         //     SizedBox(width: 15.w),

        //         //     Container(
        //         //       height: 35.h,
        //         //       padding: EdgeInsets.symmetric(horizontal: 10.w),
        //         //       decoration: BoxDecoration(
        //         //         color: Colors.white,
        //         //         border: Border.all(
        //         //           color: const Color(0xFF6C6C89),
        //         //           width: 1.w,
        //         //         ),
        //         //         borderRadius: BorderRadius.circular(10.r),
        //         //       ),
        //         //       child: Row(
        //         //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //         //         children: [
        //         //           SvgPicture.asset(
        //         //             Assets.imagesFilter,
        //         //             width: 19.w,
        //         //             height: 19.h,
        //         //             fit: BoxFit.contain,
        //         //           ),

        //         //           SizedBox(width: 5.w),

        //         //           Text(
        //         //             "تصنيف",
        //         //             style: AppStyle.styleRegular12(context).copyWith(
        //         //               fontFamily: "IBM Plex Sans Arabic",
        //         //               fontWeight: FontWeight.w400,
        //         //               color: const Color(0xFF6C6C89),
        //         //             ),
        //         //           ),
        //         //         ],
        //         //       ),
        //         //     ),
        //         //   ],
        //         // ),
        //       ],
        //     ),
        //   ),
        // ),

        // SliverToBoxAdapter(child: SizedBox(height: 10.h)),

        // SliverList.builder(
        //   itemCount: 5,
        //   itemBuilder: (context, index) {
        //     return GestureDetector(
        //       onTap: () {
        //         GoRouter.of(context).push(AppRouter.platformDetailsScreen);
        //       },
        //       child: Container(
        //         margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
        //         padding: EdgeInsets.only(bottom: 8.h, top: 8.h, right: 8.w),
        //         decoration: BoxDecoration(
        //           color: Colors.white,
        //           borderRadius: BorderRadius.circular(10.r),
        //           border: Border.all(
        //             color: const Color(0xFFD1D1DB),
        //             width: 1.w,
        //           ),
        //         ),
        //         child: Stack(
        //           children: [
        //             Positioned(
        //               top: 6.h,
        //               left: 16.w,
        //               child: InkWell(
        //                 onTap: () {},
        //                 child: Container(
        //                   width: 28.w,
        //                   height: 28.h,
        //                   padding: EdgeInsets.all(3.r),
        //                   decoration: BoxDecoration(
        //                     color: Colors.white,
        //                     shape: BoxShape.circle,
        //                     border: Border.all(
        //                       color: const Color(0xFFD1D1DB),
        //                       width: 1.w,
        //                     ),
        //                   ),
        //                   child: Center(
        //                     child: SvgPicture.asset(
        //                       Assets.imagesNewwwInactiveHeart,
        //                       width: 17.w,
        //                       height: 17.h,
        //                     ),
        //                   ),
        //                 ),
        //               ),
        //             ),
        //             Column(
        //               crossAxisAlignment: CrossAxisAlignment.start,
        //               children: [
        //                 Row(
        //                   crossAxisAlignment: CrossAxisAlignment.start,
        //                   children: [
        //                     SizedBox(
        //                       width: screenWidth * 0.27,
        //                       height: screenWidth * 0.27 + 30.h,
        //                       child: ClipRRect(
        //                         borderRadius: BorderRadius.circular(12.r),
        //                         child: Image.asset(
        //                           Assets.imagesPlatform,
        //                           fit: BoxFit.cover,
        //                         ),
        //                       ),
        //                     ),
        //                     SizedBox(width: 15.w),
        //                     Expanded(
        //                       child: Column(
        //                         crossAxisAlignment: CrossAxisAlignment.start,
        //                         children: [
        //                           SizedBox(height: 6.h),
        //                           Row(
        //                             children: [
        //                               Expanded(
        //                                 child: Text(
        //                                   'مثقال للعود',
        //                                   style: AppStyle.styleSemiBold16(
        //                                     context,
        //                                   ).copyWith(color: Colors.black),
        //                                 ),
        //                               ),

        //                               SizedBox(width: 50.w),
        //                             ],
        //                           ),

        //                           Text(
        //                             'لأفخم العطور',
        //                             style: AppStyle.styleRegular12(context)
        //                                 .copyWith(
        //                                   color: AppColors.accentBlue,
        //                                   fontWeight: FontWeight.w500,
        //                                   fontFamily: "IBM Plex Sans Arabic",
        //                                 ),
        //                           ),

        //                           SizedBox(height: 4.w),

        //                           Row(
        //                             children: [
        //                               Text(
        //                                 '4.5',
        //                                 style: AppStyle.styleRegular14(
        //                                   context,
        //                                 ).copyWith(color: Colors.grey.shade600),
        //                               ),

        //                               // SizedBox(width: 5.w),
        //                               Icon(
        //                                 Icons.star,
        //                                 color: Colors.amber,
        //                                 size: 14.sp,
        //                               ),

        //                               SizedBox(width: 4.w),
        //                               Text(
        //                                 "(50  تقييم)",
        //                                 style: AppStyle.styleRegular12(context)
        //                                     .copyWith(
        //                                       color: const Color(0xFFF9B023),
        //                                     ),
        //                               ),
        //                             ],
        //                           ),

        //                           SizedBox(height: 8.h),
        //                           Padding(
        //                             padding: EdgeInsets.symmetric(
        //                               horizontal: 8.w,
        //                             ),
        //                             child: Text(
        //                               'هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربي',
        //                               style: AppStyle.styleRegular11(context)
        //                                   .copyWith(
        //                                     color: const Color(0xFF6C6C89),
        //                                     fontFamily: "IBM Plex Sans Arabic",
        //                                     fontWeight: FontWeight.w400,
        //                                   ),
        //                             ),
        //                           ),
        //                         ],
        //                       ),
        //                     ),
        //                   ],
        //                 ),

        //                 SizedBox(height: 10.h),
        //                 Row(
        //                   children: [
        //                     SizedBox(
        //                       width: screenWidth * 0.27,
        //                       child: CustomElevatedButton(
        //                         verticalPadding: 0.h,
        //                         horizontalPadding: 4.w,
        //                         height: screenWidth >= 800 ? 60.h : 29.h,
        //                         child: Text(
        //                           "عرض المنصة",
        //                           style: AppStyle.styleRegular12(context)
        //                               .copyWith(
        //                                 color: Colors.white,
        //                                 fontWeight: FontWeight.w700,
        //                               ),
        //                         ),
        //                         onPressed: () {
        //                           GoRouter.of(
        //                             context,
        //                           ).push(AppRouter.platformDetailsScreen);
        //                         },
        //                       ),
        //                     ),
        //                     SizedBox(width: 15.w),
        //                     Expanded(
        //                       child: Wrap(
        //                         spacing: 6.w,
        //                         runSpacing: 6.h,
        //                         children: [
        //                           _buildGrayButton('عطور ', context),
        //                           _buildGrayButton('مباخر', context),
        //                           _buildGrayButton('رشاشات', context),
        //                           GestureDetector(
        //                             onTap: () {
        //                               GoRouter.of(
        //                                 context,
        //                               ).push(AppRouter.platformDetailsScreen);
        //                             },
        //                             child: _buildGrayButton('المزيد', context),
        //                           ),
        //                         ],
        //                       ),
        //                     ),
        //                   ],
        //                 ),
        //               ],
        //             ),
        //           ],
        //         ),
        //       ),
        //     );
        //   },
        // ),

        // SliverToBoxAdapter(
        //   child: SizedBox(height: screenWidth >= 800 ? 150.h : 135.h),
        // ),
      ],
    );
  }

  // Widget _buildGrayButton(String text, BuildContext context) {
  //   return Container(
  //     padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
  //     decoration: BoxDecoration(
  //       color: text == 'المزيد'
  //           ? const Color(0xFFF2F2F2)
  //           : const Color(0xFF498EF5).withAlpha(60),
  //       borderRadius: BorderRadius.circular(15.r),
  //     ),
  //     child: FittedBox(
  //       child: Text(
  //         overflow: TextOverflow.ellipsis,
  //         maxLines: 1,
  //         text,
  //         style: AppStyle.styleRegular11(context).copyWith(
  //           color: text == 'المزيد'
  //               ? const Color(0xFF989898)
  //               : AppColors.accentBlue,
  //           fontFamily: "IBM Plex Sans Arabic",
  //           fontWeight: FontWeight.w600,
  //         ),
  //       ),
  //     ),
  //   );
  // }
}
