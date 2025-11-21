import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeSliverAppBar extends StatelessWidget {
  const HomeSliverAppBar({
    super.key,
    this.isShownDivider,
    this.onSearchTap,
    this.readOnly,
  });

  final bool? isShownDivider;
  final VoidCallback? onSearchTap;
  final bool? readOnly;
  @override
  Widget build(BuildContext context) {
    return CustomSliverAppBar(
      title: Image.asset(
        width: 130.w,
        height: 60.h,
        Assets.imagesNewwwHomeAppBarLogo,
        fit: BoxFit.contain,
      ),
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        background: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Divider(
              //     height: 1,
              //     thickness: 1,
              //     color: Colors.grey.shade300,
              //   ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        Assets.imagesWaveHandPng,
                        width: 25.w,
                        height: 25.h,
                      ),

                      SizedBox(width: 10.w),

                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'مرحبا بك ',
                              style: AppStyle.styleRegular15(context).copyWith(
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF6C6C89),
                              ),
                            ),
                            // TextSpan(
                            //   text: 'مرحبا بك , ',
                            //   style: AppStyle.styleRegular15(context).copyWith(
                            //     fontWeight: FontWeight.w500,
                            //     color: const Color(0xFF6C6C89),
                            //   ),
                            // ),
                            // TextSpan(
                            //   text: 'محمد',
                            //   style: AppStyle.styleRegular15(context).copyWith(
                            //     fontWeight: FontWeight.w500,
                            //     color: AppColors.accentBlue,
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // Column(
                  //   crossAxisAlignment: CrossAxisAlignment.start,
                  //   children: [
                  //     Row(
                  //       children: [
                  //         Icon(
                  //           Icons.place_outlined,
                  //           size: 20.sp,
                  //           color: const Color(0xFF6C6C89),
                  //         ),

                  //         SizedBox(width: 10.w),

                  //         Text(
                  //           "توصيل الي",
                  //           style: AppStyle.styleRegular13(
                  //             context,
                  //           ).copyWith(color: const Color(0xFF6C6C89)),
                  //         ),
                  //       ],
                  //     ),

                  //     Padding(
                  //       padding: EdgeInsets.only(right: 30.w),
                  //       child: Text(
                  //         "شارع الملك فيصل",
                  //         style: AppStyle.styleRegular13(
                  //           context,
                  //         ).copyWith(color: Colors.black),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                ],
              ),

              SizedBox(height: 20.h),
              SearchAppBar(readOnly: readOnly, onTap: onSearchTap),

              SizedBox(height: 15.h),
            ],
          ),
        ),
      ),
    );
  }
}
