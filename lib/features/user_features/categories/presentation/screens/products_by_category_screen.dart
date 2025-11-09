import 'dart:developer';

import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/categories/data/models/sub_categories_model/sub_categories_model.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/logic/cubit/products_by_category_cubit/products_by_category_cubit.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/logic/cubit/sub_categories_cubit/sub_categories_cubit.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/logic/cubit/toggle_between_sub_categories_cubit/toggle_between_sub_categories_cubit.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/categories_skeletonizer.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/sliver_grid_view_products_by_categories.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProductsByCategoryScreen extends StatefulWidget {
  const ProductsByCategoryScreen({
    super.key,
    required this.categoryId,
    required this.appBarTitle,
  });
  final String categoryId;
  final String appBarTitle;
  @override
  State<ProductsByCategoryScreen> createState() =>
      _ProductsByCategoryScreenState();
}

class _ProductsByCategoryScreenState extends State<ProductsByCategoryScreen> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    context.read<SubCategoriesCubit>().getSubCategoriesByCategoryId(
      id: widget.categoryId,
    );
    context.read<ProductsByCategoryCubit>().getProductsByCategoriesId(
      categoryId: widget.categoryId,
    );
    scrollController.addListener(_onScroll);
    super.initState();
  }

  @override
  void dispose() {
    scrollController.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    final cubit = context.read<ProductsByCategoryCubit>();

    if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent * 0.9 &&
        !cubit.isLoadingMore &&
        cubit.hasMore) {
      cubit.getProductsByCategoriesId(
        categoryId: widget.categoryId,
        subCategoryId: widget.categoryId,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),

      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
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

            title: Text(
              widget.appBarTitle,
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w500,
                color: const Color(0xFF3F3D56),
                fontFamily: "Almarai",
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          BlocBuilder<SubCategoriesCubit, SubCategoriesState>(
            builder: (context, subCatState) {
              if (subCatState is SubCategoriesLoading) {
                return CategoriesSkeletonizer(screenWidth: screenWidth);
              }

              if (subCatState is SubCategoriesError) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          subCatState.error.icon,
                          color: Colors.red,
                          size: 50,
                        ),

                        SizedBox(height: 20.h),
                        Text(
                          subCatState.error.message,
                          style: TextStyle(fontSize: 16.sp, color: Colors.red),
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: 10.h),

                        ElevatedButton(
                          onPressed: () {
                            context
                                .read<SubCategoriesCubit>()
                                .getSubCategoriesByCategoryId(
                                  id: widget.categoryId,
                                );

                            context
                                .read<ProductsByCategoryCubit>()
                                .getProductsByCategoriesId(
                                  categoryId: widget.categoryId,
                                );
                          },
                          child: Text(
                            'Retry',
                            style: TextStyle(fontSize: 16.sp),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
              if (subCatState is SubCategoriesLoaded) {
                log("SubCategoriesLoaded");
                final originalSubCategoriesList = subCatState.subCategoriesList;

                final dummyCategory = CategoryModel(
                  id: '',
                  name: '',
                  slug: '',
                  isActive: false,
                  isHidden: false,
                  imageUrl: '',
                  imagePublicId: '',
                  createdAt: DateTime.now(),
                  updatedAt: DateTime.now(),
                );

                final allItem = SubCategoriesModel(
                  id: 'all',
                  name: 'الكل',
                  slug: 'all',
                  isActive: true,
                  isHidden: false,
                  categoryId: widget.categoryId,
                  category: dummyCategory,
                  createdAt: DateTime.now(),
                  updatedAt: DateTime.now(),
                );
                final displayList = [allItem, ...originalSubCategoriesList];

                return BlocBuilder<
                  ToggleBetweenSubCategoriesCubit,
                  ToggleBetweenSubCategoriesState
                >(
                  builder: (context, toggleState) {
                    final String? currentSubCategoryId;

                    if (toggleState.index == 0 || displayList.isEmpty) {
                      currentSubCategoryId = null;
                    } else {
                      currentSubCategoryId = displayList[toggleState.index].id;
                    }

                    return SliverMainAxisGroup(
                      slivers: [
                        SliverToBoxAdapter(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (displayList.isNotEmpty &&
                                  displayList.length > 1) ...[
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,

                                    children: List.generate(displayList.length, (
                                      index,
                                    ) {
                                      bool isActive =
                                          toggleState.index == index;
                                      return Padding(
                                        padding: EdgeInsets.only(
                                          right: 15.w,
                                          left: displayList.length - 1 == index
                                              ? 15.w
                                              : 0,
                                        ),
                                        child: GestureDetector(
                                          onTap: toggleState.index == index
                                              ? () {}
                                              : () {
                                                  context
                                                      .read<
                                                        ToggleBetweenSubCategoriesCubit
                                                      >()
                                                      .toggleBetweenSubCategories(
                                                        index,
                                                      );

                                                  if (index == 0) {
                                                    context
                                                        .read<
                                                          ProductsByCategoryCubit
                                                        >()
                                                        .getProductsByCategoriesId(
                                                          categoryId:
                                                              widget.categoryId,
                                                        );
                                                  } else {
                                                    final selectedId =
                                                        displayList[index].id;
                                                    context
                                                        .read<
                                                          ProductsByCategoryCubit
                                                        >()
                                                        .getProductsByCategoriesId(
                                                          categoryId:
                                                              widget.categoryId,
                                                          subCategoryId:
                                                              selectedId,
                                                        );
                                                  }
                                                },
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 15.w,
                                              vertical: 10.h,
                                            ),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8.r),
                                              color: isActive
                                                  ? const Color(
                                                      0xFF345A93,
                                                    ).withAlpha(15)
                                                  : Colors.white,
                                              border: Border.all(
                                                color: isActive
                                                    ? AppColors.accentBlue
                                                    : const Color(0xFFDEDEDE),
                                                width: 1.w,
                                              ),
                                            ),
                                            child: Text(
                                              // نستخدم displayList لعرض الاسم
                                              displayList[index].name,
                                              style:
                                                  AppStyle.styleRegular12(
                                                    context,
                                                  ).copyWith(
                                                    color: AppColors.accentBlue,
                                                    fontFamily: "Almarai",
                                                  ),
                                            ),
                                          ),
                                        ),
                                      );
                                    }),
                                  ),
                                ),
                                SizedBox(height: 20.h),
                              ],
                            ],
                          ),
                        ),
                        SliverGridViewProductsByCategories(
                          screenWidth: screenWidth,
                          screenHeight: screenHeight,
                          categoryId: widget.categoryId,
                          // نمرر القيمة التي حسبناها في الأعلى
                          subCategoryId: currentSubCategoryId,
                        ),
                      ],
                    );
                  },
                );
              }

              return const SliverToBoxAdapter(child: SizedBox.shrink());
            },
          ),
        ],
      ),
    );
  }
}
