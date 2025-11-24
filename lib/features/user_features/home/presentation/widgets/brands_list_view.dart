import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/real_estate_skeletonize.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_brands_cubit/home_brands_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/brands_list_view_building.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BrandsListView extends StatelessWidget {
  const BrandsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBrandsCubit, HomeBrandsState>(
      builder: (context, state) {
        if (state is HomeBrandsLoading) {
          return SliverList.builder(
            itemCount: 10,
            itemBuilder: (context, index) {
              return const Skeletonizer(
                enabled: true,
                child: RealEstateSkeletonize(),
              );
            },
          );
        }

        if (state is HomeBrandsLoaded) {
          final brands = state.brands;
          final cubit = context.watch<HomeBrandsCubit>();
          final bool isLoadingMore = cubit.isLoadingMore;
          final bool hasLoadMoreError = cubit.hasLoadMoreError;

          int extraItems = 0;
          if (isLoadingMore) {
            extraItems = 2;
          } else if (hasLoadMoreError) {
            extraItems = 1;
          }

          return SliverList.builder(
            itemCount: brands.length + extraItems,
            itemBuilder: (context, index) {
              if (index < brands.length) {
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: 30.h,
                    right: 15.w,
                    left: 15.w,
                  ),
                  child: BrandsListViewBuilding(brand: brands[index]),
                );
              } else if (isLoadingMore) {
                return const Skeletonizer(
                  enabled: true,
                  child: RealEstateSkeletonize(),
                );
              } else if (hasLoadMoreError) {
                return Padding(
                  padding: EdgeInsets.only(right: 15.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error, color: Colors.red),
                      TextButton(
                        onPressed: () {
                          context.read<HomeBrandsCubit>().fetchAllBrands(
                            isLoadMore: true,
                          );
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              return const SizedBox();
            },
          );
        }

        if (state is HomeBrandsError) {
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
                      context.read<HomeBrandsCubit>().fetchAllBrands();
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
    );
  }
}
