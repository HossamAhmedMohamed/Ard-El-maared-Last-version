import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/logic/cubit/products_by_category_cubit/products_by_category_cubit.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/logic/cubit/sub_categories_cubit/sub_categories_cubit.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/logic/cubit/toggle_between_sub_categories_cubit/toggle_between_sub_categories_cubit.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/sliver_grid_view_products_by_categories.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
  @override
  void initState() {
    context.read<SubCategoriesCubit>().getSubCategoriesByCategoryId(
      id: widget.categoryId,
    );
    context.read<ProductsByCategoryCubit>().getProductsByCategoriesId(
      categoryId: widget.categoryId,
    );
    super.initState();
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
            actions: const [],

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
              if (subCatState is SubCategoriesLoaded) {
                final subCategoriesList = subCatState.subCategoriesList;
                if (subCategoriesList.isEmpty) {
                  return const SliverToBoxAdapter(child: SizedBox.shrink());
                }

                return BlocBuilder<
                  ToggleBetweenSubCategoriesCubit,
                  ToggleBetweenSubCategoriesState
                >(
                  builder: (context, toggleState) {
                    final String? currentSubCategoryId =
                        subCategoriesList.isNotEmpty
                        ? subCategoriesList[toggleState.index].id
                        : null;

                    return SliverMainAxisGroup(
                      // Use SliverMainAxisGroup to group multiple slivers
                      slivers: [
                        SliverToBoxAdapter(
                          child: Column(
                            children: [
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 15.w,
                                  ),
                                  child: Row(
                                    children: List.generate(
                                      subCategoriesList.length,
                                      (index) {
                                        bool isActive =
                                            toggleState.index == index;
                                        return Padding(
                                          padding: EdgeInsets.only(
                                            right: 15.w,
                                            left:
                                                subCategoriesList.length - 1 ==
                                                    index
                                                ? 15.w
                                                : 0,
                                          ),
                                          child: GestureDetector(
                                            onTap: () {
                                              final selectedId =
                                                  subCategoriesList[index].id;
                                              context
                                                  .read<
                                                    ToggleBetweenSubCategoriesCubit
                                                  >()
                                                  .toggleBetweenSubCategories(
                                                    index,
                                                  );
                                              context
                                                  .read<
                                                    ProductsByCategoryCubit
                                                  >()
                                                  .getProductsByCategoriesId(
                                                    categoryId:
                                                        widget.categoryId,
                                                    subCategoryId: selectedId,
                                                  );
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
                                                subCategoriesList[index].name,
                                                style:
                                                    AppStyle.styleRegular12(
                                                      context,
                                                    ).copyWith(
                                                      color: Colors.white,
                                                      fontFamily: "Almarai",
                                                    ),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20.h),
                            ],
                          ),
                        ),

                        SliverGridViewProductsByCategories(
                          screenWidth: screenWidth,
                          screenHeight: screenHeight,
                          categoryId: widget.categoryId,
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
