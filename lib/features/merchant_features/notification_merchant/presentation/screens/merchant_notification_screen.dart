import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/notifications/presentation/widgets/custom_notification_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class MerchantNotificationScreen extends StatelessWidget {
  const MerchantNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "الاشعارات",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w500,
                color: const Color(0xFF3F3D56),
              ),
            ),

            // leading: Icon(Icons.more_vert, size: 24.sp),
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

          SliverList.builder(
            itemCount: 5,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(bottom: 15.h),
                child: const CustomNotificationWidget(),
              );
            },
          ),
        ],
      ),
    );
  }
}





  // SliverToBoxAdapter(
  //           child: Column(
  //             children: [
  //               SizedBox(height: screenHeight * 0.24),
  //               Image.asset(
  //                 Assets.imagesEmptyNotification,
  //                 width: 92.w,
  //                 height: 92.h,
  //                 fit: BoxFit.contain,
  //               ),

  //               SizedBox(height: 5.h),

  //               Text("لا توجد إشعارات حاليا", style: AppStyle.styleSemiBold20(context).copyWith(
  //                 fontWeight: FontWeight.w500,
  //                 color: const Color(0xFF6C6C89),
  //               ),)
  //             ],
  //           ),
  //         ),
