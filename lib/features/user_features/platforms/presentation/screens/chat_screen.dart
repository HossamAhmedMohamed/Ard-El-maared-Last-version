import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/platforms/presentation/widgets/chat_message_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xFFF0F0F3),
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                CustomSliverAppBar(
                  pinned: true,

                  appBarHeight: 60.h,
                  title: Text(
                    "مراسلة المنصة",
                    style: AppStyle.styleRegular14(context).copyWith(
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF3F3D56),
                    ),
                  ),
                  leading: const SizedBox(),
                  actions: [
                    GestureDetector(
                      onTap: () {
                        GoRouter.of(context).pop();
                      },
                      child: Icon(
                        Icons.arrow_forward,
                        color: const Color(0xFF292D32),
                        size: 24.sp,
                      ),
                    ),
                  ],
                ),

                // Messages
                SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 5.h),
                      child: ChatMessageCard(index: index),
                    );
                  }, childCount: 26),
                ),

                // SliverToBoxAdapter(
                //   child: SizedBox(height: MediaQuery.of(context).viewInsets.bottom,),
                // )
              ],
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 6.h),
              color: Colors.white,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  SizedBox(width: 8.w),
                  Icon(
                    Icons.add,
                    size: 25.sp,
                    color: AppColors.accentBlue,
                  ),

                  SizedBox(width: 16.w),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: TextField(
                        style: AppStyle.styleRegular16(context).copyWith(
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF0D1217),
                        ),
                        maxLines: 5,
                        minLines: 1,
                        decoration:  InputDecoration(
                          border: InputBorder.none,
                          hintText: "اكتب رسالة",
                          filled: true,
                          fillColor: const Color(0xFFF0F0F3),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 14.h,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Padding(
                    padding: EdgeInsets.only(top: 5.h),
                    child: SvgPicture.asset(
                      fit: BoxFit.contain,
                      Assets.imagesSendChat,
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: MediaQuery.of(context).viewInsets.bottom,)
          
        ],
      ),
    );
  }
}
