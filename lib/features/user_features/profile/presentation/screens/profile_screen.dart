import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/profile/data/models/profile_selection_model.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/widgets/profile_header_skeletonizer.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/widgets/profile_screen_body.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../logic/cubit/get_profile_cubit/get_profile_cubit.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    context.read<GetProfileCubit>().getMyProfile();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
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
        title: "طلباتي",
        onTap: () {
          GoRouter.of(context).push(AppRouter.ordersScreen);
        },
        width: 28.w,
        height: 28.h,
      ),

        ProfileSelectionModel(
        image: Assets.imagesInActiveMenuNavBar,

        title: "المعارض",
        onTap: () {
          GoRouter.of(context).push(AppRouter.categories);
        },
        width: 24.w,
        height: 24.h,
      ),

      ProfileSelectionModel(
        image: Assets.imagesAuctionProfile,

        title: "المزادات",
        onTap: () {
          GoRouter.of(context).push(AppRouter.auctionScreen);
        },
        width: 24.w,
        height: 24.h,
      ),

      ProfileSelectionModel(
        image: Assets.imagesAdvertisementsUserProfileScreen,

        title: "الاعلانات",
        onTap: () {
          GoRouter.of(context).push(AppRouter.advertisementsViews);
        },
        width: 24.w,
        height: 24.h,
      ),

      ProfileSelectionModel(
        image: Assets.imagesEstatesUserProfileScreen,
        title: "العقارات",
        onTap: () {
          GoRouter.of(context).push(AppRouter.realEstateScreen);
        },
        width: 24.w,
        height: 24.h,
      ),

    

      ProfileSelectionModel(
        image: Assets.imagesMagazine,

        title: "المجلة",
        onTap: () {
          GoRouter.of(context).push(AppRouter.magazine);
        },
        width: 22.w,
        height: 22.h,
      ),
      ProfileSelectionModel(
        image: Assets.imagesWalletUser,

        title: "المحفظة",
        onTap: () {
          GoRouter.of(context).push(AppRouter.wallet);
        },
        width: 24.w,
        height: 24.h,
      ),
    ];

    List<ProfileSelectionModel> secondSelections = [
      // ProfileSelectionModel(
      //   image: Assets.imagesCurrencyDollar,
      //   title: "العملة",
      //   onTap: () {
      //     GoRouter.of(context).push(AppRouter.currenciesScreen);
      //   },
      //   width: 24.w,
      //   height: 24.h,
      // ),

      // ProfileSelectionModel(
      //   image: Assets.imagesFlag,
      //   title: "الدولة",
      //   onTap: () {},
      //   width: 20.w,
      //   height: 20.h,
      // ),
      ProfileSelectionModel(
        image: Assets.imagesLocation,
        title: "العنوان",
        onTap: () {
          GoRouter.of(context).push(AppRouter.shippingAddressScreen);
        },
        width: 22.w,
        height: 22.h,
      ),

      ProfileSelectionModel(
        image: Assets.imagesPromoterUserProfileScreen,
        title: "امتلك منصة بيع الان",
        onTap: () {
          GoRouter.of(context).push(AppRouter.merchantRegisterFirstPage);
        },
        width: 26.w,
        height: 26.h,
      ),

      ProfileSelectionModel(
        image: Assets.imagesPromoteUserProfileScreen,
        title: "كن مروج معنا الان",
        onTap: () {
          GoRouter.of(context).push(AppRouter.promoterRegister);
        },
        width: 24.w,
        height: 24.h,
      ),
    ];

    List<ProfileSelectionModel> thirdSelections = [
      ProfileSelectionModel(
        image: Assets.imagesStarProfile,
        title: "قيمنا",
        onTap: () {},
        width: 20.w,
        height: 20.h,
      ),

      ProfileSelectionModel(
        image: Assets.imagesDocumentRules,
        title: "الشروط والأحكام",
        onTap: () {
          GoRouter.of(context).push(AppRouter.documentRulesScreen);
        },
        width: 24.w,
        height: 24.h,
      ),

      ProfileSelectionModel(
        image: Assets.imagesPrivacyPoliciysvg,
        title: "سياسة الخصوصية",
        onTap: () {
          GoRouter.of(context).push(AppRouter.privacyPolicyScreen);
        },
        width: 24.w,
        height: 24.h,
      ),

      // ProfileSelectionModel(
      //   image: Assets.imagesCommonQuestions,
      //   title: "الاسئلة الشائعة",
      //   onTap: () {},
      //   width: 24.w,
      //   height: 24.h,
      // ),
    ];

    List<ProfileSelectionModel> forthSelections = [
      // ProfileSelectionModel(
      //   image: Assets.imagesSettings,
      //   title: "الاعدادت",
      //   onTap: () {},
      //   width: 24.w,
      //   height: 24.h,
      // ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "حسابي",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF3F3D56),
                fontFamily: "Almarai",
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
              child: BlocBuilder<GetProfileCubit, GetProfileState>(
                builder: (context, state) {
                  if (state is GetProfileLoading) {
                    return const ProfileHeaderSkeletonizer();
                  }

                  if (state is GetProfileLoaded) {
                    final profile = state.profile;
                    return Row(
                      children: [
                        ClipOval(
                          child:
                              profile.profilePicture == null ||
                                  profile.profilePicture!.isEmpty
                              ? Image.asset(
                                  width: 60.w,
                                  height: 60.h,
                                  fit: BoxFit.cover,
                                  Assets.imagesProfilePhoto,
                                )
                              : CustomCachedNetworkImage(
                                  height: 60.h,
                                  width: 60.w,
                                  fit: BoxFit.cover,
                                  imageUrl: profile.profilePicture ?? "",
                                ),
                        ),

                        SizedBox(width: 10.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 2.h),
                                      Text(
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        profile.username,
                                        style: AppStyle.styleRegular16(context)
                                            .copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),
                                      SizedBox(height: 3.h),

                                      Text(
                                        profile.role,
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
                    );
                  }
                  return const SizedBox();
                },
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

          SliverToBoxAdapter(child: SizedBox(height: 15.h)),

          SliverToBoxAdapter(
            child: GestureDetector(
              onTap: () async {
                Future.wait([
                  sl<SecureCacheHelper>().removeData(key: 'accessToken'),
                  sl<SecureCacheHelper>().removeData(key: 'role'),
                  sl<SecureCacheHelper>().removeData(key: 'userName'),
                  sl<SecureCacheHelper>().removeData(key: 'email'),
                ]);
                GoRouter.of(context).go(AppRouter.login);
              },
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 15.w),
                padding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 15.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(15),
                      spreadRadius: 2,
                      blurRadius: 4,
                      offset: Offset(0, 2.h),
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    SvgPicture.asset(
                      Assets.imagesLogout,
                      width: 24.w,
                      height: 24.h,
                      fit: BoxFit.contain,
                    ),

                    SizedBox(width: 10.w),

                    Text(
                      "تسجيل الخروج",
                      style: AppStyle.styleRegular14(context).copyWith(
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                        fontFamily: "Almarai",
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: screenWidth >= 800 ? 150.h : 135.h),
          ),
        ],
      ),
    );
  }
}
