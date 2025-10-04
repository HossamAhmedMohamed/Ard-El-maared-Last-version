 
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/profile/data/models/profile_selection_model.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/widgets/profile_screen_body.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<ProfileSelectionModel> fristSelections = [
      ProfileSelectionModel(
        image: Assets.imagesPersonIcon,
        title: "المعلومات الشخصية",
        onTap: () {
          GoRouter.of(context).push(AppRouter.personalInfoScreen);
        },
        width: 22.w,
        height: 22.h,
      ),

      ProfileSelectionModel(
        image: Assets.imagesNewwwInactiveHeart,
        title: "المفضلة",
        onTap: () {
          GoRouter.of(context).push(AppRouter.favouritesScreen);
        },
        width: 22.w,
        height: 22.h,
      ),

      ProfileSelectionModel(
        image: Assets.imagesProfileCart,
        title: "العربة",
        onTap: () {
          GoRouter.of(context).push(AppRouter.cartScreen);
        },
        width: 28.w,
        height: 28.h,
      ),
    ];

    List<ProfileSelectionModel> secondSelections = [
      ProfileSelectionModel(
        image: Assets.imagesGlobal,
        title: "اللغة",
        onTap: () {},
        width: 20.w,
        height: 20.h,
      ),

      ProfileSelectionModel(
        image: Assets.imagesCurrencyDollar,
        title: "العملة",
        onTap: () {},
        width: 24.w,
        height: 24.h,
      ),

      ProfileSelectionModel(
        image: Assets.imagesLocation,
        title: "الدولة",
        onTap: () {},
        width: 22.w,
        height: 22.h,
      ),
    ];

    List<ProfileSelectionModel> thirdSelections = [
      ProfileSelectionModel(
        image: Assets.imagesProfilePlatform,
        title: "امتلك منصة بيع الان",
        onTap: () {},
        width: 26.w,
        height: 26.h,
      ),

      ProfileSelectionModel(
        image: Assets.imagesContactUs,
        title: "تواصل معنا",
        onTap: () {},
        width: 24.w,
        height: 24.h,
      ),

      ProfileSelectionModel(
        image: Assets.imagesCommonQuestions,
        title: "الاسئلة الشائعة",
        onTap: () {},
        width: 24.w,
        height: 24.h,
      ),
    ];

    List<ProfileSelectionModel> forthSelections = [
      ProfileSelectionModel(
        image: Assets.imagesSettings,
        title: "الاعدادت",
        onTap: () {},
        width: 24.w,
        height: 24.h,
      ),

      ProfileSelectionModel(
        image: Assets.imagesStarProfile,
        title: "قيمنا",
        onTap: () {},
        width: 20.w,
        height: 20.h,
      ),

      ProfileSelectionModel(
        image: Assets.imagesHelp,
        title: "المساعدة",
        onTap: () {},
        width: 24.w,
        height: 24.h,
      ),
    ];

    return CustomScrollView(
      slivers: [
        CustomSliverAppBar(
          appBarHeight: 60.h,
          title: Text(
            "حسابي",
            style: AppStyle.styleRegular14(context).copyWith(
              fontWeight: FontWeight.w500,
              color: const Color(0xFF3F3D56),
            ),
          ),

          leading: const SizedBox(),
          actions: const [],
        ),

        SliverToBoxAdapter(child: SizedBox(height: 25.h)),

        SliverToBoxAdapter(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: const Color(0xFFD1D1DB), width: 1.w),
            ),
            margin: EdgeInsets.symmetric(horizontal: 15.w),
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            child: Row(
              children: [
                ClipOval(
                  child: Image.asset(
                    width: 70.w,
                    height: 70.h,
                    fit: BoxFit.contain,
                    Assets.imagesProfilePhoto,
                  ),
                ),

                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 2.h),
                              Text(
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                "أحمد محمد",
                                style: AppStyle.styleRegular16(context)
                                    .copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                              SizedBox(height: 3.h),
                          
                              Text(
                                "مستخدم",
                                style: AppStyle.styleRegular12(context)
                                    .copyWith(
                                      color: const Color(0xFF545454),
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 15.h)),

        ProfileScreenBody(
          fristSelections: fristSelections,
          secondSelections: secondSelections,
          thirdSelections: thirdSelections,
          fourthSelections: forthSelections,
        ),
      ],
    );
  }
}
