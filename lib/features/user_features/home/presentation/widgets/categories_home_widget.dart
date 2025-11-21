import 'package:ardualmuearid/features/user_features/home/data/models/categories_home_model/categories_home_model.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_categories_cubit/home_categories_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/build_item_category.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/categories_home_skeletonizer.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CategoriesHomeWidget extends StatelessWidget {
  const CategoriesHomeWidget({super.key, required this.screenWidth});
  final double screenWidth;
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<HomeCategoriesCubit, HomeCategoriesState>(
        builder: (context, state) {
          if (state is HomeCategoriesLoading) {
            return CategoriesHomeSkeletonizer(screenWidth: screenWidth);
          }

          if (state is HomeCategoriesSuccess) {
            final categoriesList = state.categories;
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: () {
                  final int halfLength = (categoriesList.length / 2).ceil();
                  final List<CategoryHomeModel> firstRow = categoriesList.sublist(
                    0,
                    halfLength,
                  );
                  final List<CategoryHomeModel> secondRow = categoriesList.sublist(
                    halfLength,
                    categoriesList.length,
                  );

                  return List.generate(halfLength, (index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        right: index == 0 ? 20.w : 15.w,
                        left: index == halfLength - 1 ? 20.w : 0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (index < firstRow.length)
                            buildItem(
                              item: firstRow[index],
                              onTap: () {
                                GoRouter.of(
                                  context,
                                ).push(AppRouter.productsByCategoryScreen,
                                extra: {
                                  "categoryId": firstRow[index].id,
                                  "appBarTitle": firstRow[index].name
                                }
                                );
                              },
                              context: context,
                              screenWidth: screenWidth,
                            ),

                          secondRow.isEmpty
                              ? const SizedBox()
                              : SizedBox(height: 30.h),

                          if (index < secondRow.length)
                            buildItem(
                              item: secondRow[index],
                              onTap: () {
                                GoRouter.of(
                                  context,
                                ).push(AppRouter.productsByCategoryScreen,
                                extra: {
                                  "categoryId": secondRow[index].id,
                                  "appBarTitle": secondRow[index].name
                                }
                                );
                              },
                              context: context,
                              screenWidth: screenWidth,
                            ),
                        ],
                      ),
                    );
                  });
                }(),
              ),
            );
          }
          if (state is HomeCategoriesFailure) {
            return Center(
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
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
