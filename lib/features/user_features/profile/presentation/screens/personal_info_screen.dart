import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/logic/cubit/get_profile_cubit/get_profile_cubit.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/widgets/profile_skeletonizer.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  @override
  void initState() {
    context.read<GetProfileCubit>().getMyProfile();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: BlocBuilder<GetProfileCubit, GetProfileState>(
        builder: (context, state) {
          if (state is GetProfileLoading) {
            return const ProfileLoadingSkeletonizer();
          }

          if (state is GetProfileLoaded) {
            final profile = state.profile;
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: SizedBox(height: 10.h)),
                CustomSliverAppBar(
                  appBarHeight: 60.h,
                  title: Text(
                    "معلوماتي الشخصية",
                    style: AppStyle.styleRegular14(context).copyWith(
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  leading: Padding(
                    padding: EdgeInsets.all(13.r),
                    child: GestureDetector(
                      onTap: () {
                        GoRouter.of(context).push(
                          extra: {
                            "fullName": profile.username,
                            "photo": profile.profilePicture,
                            "phone": profile.phone,
                            "email": profile.email,
                          },
                          AppRouter.editPersonalInfoScreen,
                        );
                      },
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
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "صورتك الشخصية",
                          style: AppStyle.styleBold14(context).copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        Center(
                          child: Container(
                            padding: EdgeInsets.all(3.r),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.accentBlue,
                                width: 1.w,
                              ),
                            ),
                            child: ClipOval(
                              child:
                                  profile.profilePicture == null ||
                                      profile.profilePicture!.isEmpty
                                  ? Image.asset(
                                      Assets.imagesProfilePhoto,
                                      height: 148.h,
                                      width: 148.w,
                                      fit: BoxFit.cover,
                                    )
                                  : CustomCachedNetworkImage(
                                      height: 148.h,
                                      width: 148.w,
                                      fit: BoxFit.cover,
                                      imageUrl: profile.profilePicture ?? "",
                                    ),
                            ),
                          ),
                        ),

                        SizedBox(height: 20.h),

                        Text(
                          "البيانات الشخصية",
                          style: AppStyle.styleBold14(context).copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        SizedBox(height: 20.h),

                        Text(
                          "الاسم",
                          style: AppStyle.styleRegular14(
                            context,
                          ).copyWith(color: const Color(0xFF484C52)),
                        ),

                        SizedBox(height: 8.h),

                        CustomTextFormField(
                          enabled: false,
                          initialValue: profile.username,
                        ),

                        SizedBox(height: 20.h),

                        Text(
                          "البريد الالكتروني",
                          style: AppStyle.styleRegular14(
                            context,
                          ).copyWith(color: const Color(0xFF484C52)),
                        ),

                        SizedBox(height: 8.h),

                        CustomTextFormField(
                          enabled: false,
                          initialValue: profile.email,
                        ),

                        SizedBox(height: 20.h),

                        Text(
                          "رقم الهاتف",
                          style: AppStyle.styleRegular14(
                            context,
                          ).copyWith(color: const Color(0xFF484C52)),
                        ),

                        SizedBox(height: 8.h),

                        CustomTextFormField(
                          enabled: false,
                          initialValue: profile.phone,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }

          if (state is GetProfileError) {
            return CustomScrollView(
              slivers: [
                CustomSliverAppBar(
                  appBarHeight: 60.h,
                  title: Text(
                    "معلوماتي الشخصية",
                    style: AppStyle.styleRegular14(context).copyWith(
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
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

                SliverToBoxAdapter(child: SizedBox(height: 25.h)),
                SliverToBoxAdapter(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(state.error.icon, color: Colors.red, size: 50),

                        SizedBox(height: 20.h),
                        Text(
                          state.error.message,
                          style: TextStyle(fontSize: 16.sp, color: Colors.red),
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: 10.h),

                        ElevatedButton(
                          onPressed: () {
                            context.read<GetProfileCubit>().getMyProfile();
                          },
                          child: Text(
                            'Retry',
                            style: TextStyle(fontSize: 16.sp),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
          return Container();
        },
      ),
    );
  }
}
