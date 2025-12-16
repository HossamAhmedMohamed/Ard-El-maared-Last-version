import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/categories_skeletonizer.dart';
import 'package:ardualmuearid/features/user_features/home/data/repository/home_repository.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_categories_cubit/home_categories_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/search_bar.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCategoriesCubit(sl<HomeRepository>()),
      child: const CategoriesScreenBody(),
    );
  }
}

class CategoriesScreenBody extends StatefulWidget {
  const CategoriesScreenBody({super.key});

  @override
  State<CategoriesScreenBody> createState() => _CategoriesScreenBodyState();
}

class _CategoriesScreenBodyState extends State<CategoriesScreenBody> {
  @override
  void initState() {
    context.read<HomeCategoriesCubit>().getCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          CustomSliverAppBar(
            appBarHeight: 60.h,
            leading: const SizedBox(),
            actions: const [],
      
            title: Text(
              "المعارض",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF3F3D56),
                fontFamily: "Almarai",
              ),
            ),
          ),
      
          SliverToBoxAdapter(child: SizedBox(height: 15.h)),
      
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: SearchAppBar(
                readOnly: true,
                onTap: () {},
                hintText: "عن ماذا تبحث؟",
                isShownSuffixIcon: const SizedBox(),
              ),
            ),
          ),
      
          SliverToBoxAdapter(child: SizedBox(height: 25.h)),
      
          BlocBuilder<HomeCategoriesCubit, HomeCategoriesState>(
            builder: (context, state) {
              if (state is HomeCategoriesLoading) {
                return CategoriesSkeletonizer(screenWidth: screenWidth);
              }
      
              if (state is HomeCategoriesSuccess) {
                final categories = state.categories;
                return SliverPadding(
                  padding: EdgeInsets.all(16.w),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      childAspectRatio: screenWidth >= 480
                          ? (0.23.w / 0.3.h).clamp(0.5, 1)
                          : (0.23.w / 0.36.h).clamp(0.5, 1),
                      crossAxisSpacing: 0.w,
                      mainAxisSpacing: 0.h,
                    ),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      return GestureDetector(
                        onTap: () {
                          GoRouter.of(context).push(
                            AppRouter.productsByCategoryScreen,
                            extra: {
                              "categoryId": categories[index].id,
                              "appBarTitle": categories[index].name,
                            },
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              width: screenWidth >= 800 ? 150.w : 73.w,
                              height: screenWidth >= 800 ? 150.h : 71.h,
      
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  color: const Color(0xFFD1D1DB),
                                  width: 1.w,
                                ),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Center(
                                child: CustomCachedNetworkImage(
                                  imageUrl: categories[index].imageUrl,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Center(
                              child: SizedBox(
                                width: screenWidth >= 800 ? 180.w : null,
                                child: Text(
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  categories[index].name,
                                  style: AppStyle.styleRegular13(context)
                                      .copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.accentBlue,
                                      ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }, childCount: categories.length),
                  ),
                );
              }
      
              if (state is HomeCategoriesFailure) {
                return SliverToBoxAdapter(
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
                            context.read<HomeCategoriesCubit>().getCategories();
                          },
                          child: Text('Retry', style: TextStyle(fontSize: 16.sp)),
                        ),
                      ],
                    ),
                  ),
                );
              }
      
              return const SliverToBoxAdapter(child: SizedBox());
            },
          ),
        ],
      ),
    );
  }
}
