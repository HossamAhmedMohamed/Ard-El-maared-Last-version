import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/logic/cubit/real_estates_cubit/real_estates_cubit.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/advertisements_estates.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/real_estate_categories_widget.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/real_estate_sliver_list_view.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class RealEstateCategoryScreen extends StatefulWidget {
  const RealEstateCategoryScreen({super.key});

  @override
  State<RealEstateCategoryScreen> createState() =>
      _RealEstateCategoryScreenState();
}

class _RealEstateCategoryScreenState extends State<RealEstateCategoryScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    context.read<RealEstatesCubit>().getAllRealEstates();
    _scrollController.addListener(_onScroll);
    super.initState();
  }

  void _onScroll() {
    final cubit = context.read<RealEstatesCubit>();
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent) {
      if (cubit.hasMore && !cubit.isLoadingMore && !cubit.hasLoadMoreError) {
        cubit.getAllRealEstates(isLoadMore: true);
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final screenWidth = MediaQuery.of(context).size.width;
    // final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      // floatingActionButton: GestureDetector(
      //   onTap: () {
      //     GoRouter.of(context).push(AppRouter.addAdvertisementFirstPage);
      //   },
      //   child: Container(
      //     padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w),
      //     decoration: BoxDecoration(
      //       borderRadius: BorderRadius.circular(12.r),
      //       color: AppColors.accentBlue,
      //     ),
      //     child: Row(
      //       mainAxisAlignment: MainAxisAlignment.center,
      //       mainAxisSize: MainAxisSize.min,
      //       children: [
      //         Container(
      //           width: 27.w,
      //           height: 27.w,
      //           padding: EdgeInsets.all(3.r),
      //           decoration: const BoxDecoration(
      //             color: Colors.white,
      //             shape: BoxShape.circle,
      //           ),
      //           child: Icon(
      //             Icons.add,
      //             color: AppColors.accentBlue,
      //             size: 18.sp,
      //           ),
      //         ),

      //         SizedBox(width: 10.w),

      //         Text(
      //           "اضف اعلان",
      //           style: AppStyle.styleRegular14(context).copyWith(
      //             color: Colors.white,
      //             fontWeight: FontWeight.w700,
      //             fontFamily: "Almarai",
      //           ),
      //         ),
      //       ],
      //     ),
      //   ),
      // ),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "العقارات",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w400,
                color: const Color(0xFF3F3D56),
                fontFamily: "Almarai",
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

          SliverToBoxAdapter(child: SizedBox(height: 15.h)),

          // SliverToBoxAdapter(
          //   child: Padding(
          //     padding: EdgeInsets.symmetric(horizontal: 15.w),
          //     child: SearchAppBar(
          //       readOnly: true,
          //       onTap: () {},
          //       hintText: "هل تبحث عن شئ معين ؟",
          //       isShownSuffixIcon: const SizedBox(),
          //     ),
          //   ),
          // ),

          // SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          const RealEstateSliverListView(),

          // SliverToBoxAdapter(
          //   child: Padding(
          //     padding: EdgeInsets.symmetric(horizontal: 15.w),
          //     child: const EstateCategoriesWidget(),
          //   ),
          // ),

          // SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          // SliverToBoxAdapter(
          //   child: Padding(
          //     padding: EdgeInsets.symmetric(horizontal: 15.w),
          //     child: Row(
          //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //       children: [
          //         Text(
          //           "اعلانات مميزة",
          //           style: AppStyle.styleSemiBold20(context).copyWith(
          //             fontWeight: FontWeight.w700,
          //             fontFamily: "Almarai",
          //             color: const Color(0xFF3F3D56),
          //           ),
          //         ),

          //         Text(
          //           "عرض الكل",
          //           style: AppStyle.styleRegular13(context).copyWith(
          //             fontWeight: FontWeight.w400,
          //             fontFamily: "Almarai",
          //             color: AppColors.accentBlue,
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),

          // SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          // AdvertisementsEstates(
          //   screenWidth: screenWidth,
          //   screenHeight: screenHeight,
          // ),

          // SliverToBoxAdapter(child: SizedBox(height: 30.h)),
          // SliverToBoxAdapter(
          //   child: Padding(
          //     padding: EdgeInsets.symmetric(horizontal: 15.w),
          //     child: Row(
          //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //       children: [
          //         Text(
          //           "أحدث الاعلانات",
          //           style: AppStyle.styleSemiBold20(context).copyWith(
          //             fontWeight: FontWeight.w700,
          //             fontFamily: "Almarai",
          //             color: const Color(0xFF3F3D56),
          //           ),
          //         ),

          //         Text(
          //           "عرض الكل",
          //           style: AppStyle.styleRegular13(context).copyWith(
          //             fontWeight: FontWeight.w400,
          //             fontFamily: "Almarai",
          //             color: AppColors.accentBlue,
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),

          // SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          // AdvertisementsEstates(
          //   screenWidth: screenWidth,
          //   screenHeight: screenHeight,
          // ),

          SliverToBoxAdapter(child: SizedBox(height: 100.h)),
        ],
      ),
    );
  }
}
