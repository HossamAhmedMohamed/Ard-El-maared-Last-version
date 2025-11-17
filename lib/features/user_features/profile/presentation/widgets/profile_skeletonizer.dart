import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileLoadingSkeletonizer extends StatelessWidget {
  const ProfileLoadingSkeletonizer({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        CustomSliverAppBar(
          appBarHeight: 60.h,
          title: Text(
            "معلوماتي الشخصية",
            style: AppStyle.styleRegular14(
              context,
            ).copyWith(fontWeight: FontWeight.w500, color: Colors.black),
          ),
          leading: Padding(
            padding: EdgeInsets.all(13.r),
            child: GestureDetector(
              onTap: () {},
              child: SvgPicture.asset(
                Assets.imagesEditInfo,
                width: 24.w,
                height: 24.h,
                fit: BoxFit.contain,
              ),
            ),
          ),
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

        SliverToBoxAdapter(child: SizedBox(height: 25.h)),
        SliverToBoxAdapter(
          child: Skeletonizer(
            enabled: true,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Text("صورتك الشخصية", style: AppStyle.styleBold16(context)),
                  Center(
                    child: Container(

                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,

                       
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          Assets.imagesProfilePhoto,
                          height: 148.h,
                          width: 148.w,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),

                  // Text(
                  //   "",
                  //   style: AppStyle.styleBold16(context),
                  // ),
                  SizedBox(height: 20.h),

                  Text(
                    "Full Name",
                    style: AppStyle.styleRegular16(
                      context,
                    ).copyWith(color: Colors.black),
                  ),

                  SizedBox(height: 8.h),

                  const CustomTextFormField(
                    enabled: false,
                    initialValue: "محمد صلاح",
                  ),

                  SizedBox(height: 20.h),

                  Text(
                    "Email",
                    style: AppStyle.styleRegular16(
                      context,
                    ).copyWith(color: Colors.black),
                  ),

                  SizedBox(height: 8.h),

                  const CustomTextFormField(
                    enabled: false,
                    initialValue: "محمد صلاح",
                  ),

                  SizedBox(height: 20.h),

                  Text(
                    "Phone Number",
                    style: AppStyle.styleRegular16(
                      context,
                    ).copyWith(color: Colors.black),
                  ),

                  SizedBox(height: 8.h),

                  const CustomTextFormField(
                    enabled: false,
                    initialValue: "محمد صلاح",
                  ),

                  SizedBox(height: 30.h),

                  // Row(
                  //   children: [
                  //     SvgPicture.asset(Assets.imagesPlay),

                  //     SizedBox(width: 10.w),

                  //     Text(
                  //       " انت مشترك في التسويق بالعمولة",
                  //       style: AppStyle.styleRegular14(
                  //         context,
                  //       ).copyWith(color: Colors.black),
                  //     ),
                  //     SizedBox(width: 10.w),
                  //     Container(
                  //       padding: EdgeInsets.symmetric(
                  //         horizontal: 10.w,
                  //         vertical: 8.h,
                  //       ),
                  //       decoration: ShapeDecoration(
                  //         shape: RoundedRectangleBorder(
                  //           borderRadius: BorderRadius.circular(12.r),
                  //         ),
                  //         color: const Color(0xFF03B603),
                  //       ),

                  //       child: Text(
                  //         "عرض نشاطك",
                  //         style: AppStyle.styleRegular14(
                  //           context,
                  //         ).copyWith(color: Colors.white),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
