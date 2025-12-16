import 'package:ardualmuearid/features/user_features/categories/presentation/logic/cubit/real_estates_cubit/real_estates_cubit.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/empty_real_states.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/real_estate_list_view_building.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/real_estate_skeletonize.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/search_bar.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class RealEstateSliverListView extends StatelessWidget {
  const RealEstateSliverListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RealEstatesCubit, RealEstatesState>(
      builder: (context, state) {
        if (state is RealEstatesLoading) {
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

        if (state is RealEstatesLoaded) {
          final realEstates = state.realEstatesList;
          final cubit = context.watch<RealEstatesCubit>();
          final bool isLoadingMore = cubit.isLoadingMore;
          final bool hasLoadMoreError = cubit.hasLoadMoreError;

          int extraItems = 0;
          if (isLoadingMore) {
            extraItems = 2;
          } else if (hasLoadMoreError) {
            extraItems = 1;
          }

          if (realEstates.isEmpty) {
            return const EmptyRealStates();
          }
          return SliverMainAxisGroup(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: SearchAppBar(
                    readOnly: true,
                    onTap: () {
                      GoRouter.of(
                        context,
                      ).push(AppRouter.searchRealEstatesScreen);
                    },
                    hintText: "هل تبحث عن شئ معين ؟",
                    isShownSuffixIcon: const SizedBox(),
                  ),
                ),
              ),

              SliverToBoxAdapter(child: SizedBox(height: 30.h)),
              SliverList.builder(
                itemCount: realEstates.length + extraItems,
                itemBuilder: (context, index) {
                  if (index < realEstates.length) {
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: 30.h,
                        right: 15.w,
                        left: 15.w,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          GoRouter.of(context).push(
                            AppRouter.realEstateDetailsScreen,
                            extra: realEstates[index].id,
                          );
                        },
                        child: RealEstateListViewBuilding(
                          realEstate: realEstates[index],
                        ),
                      ),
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
                              context
                                  .read<RealEstatesCubit>()
                                  .getAllRealEstates(isLoadMore: true);
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }

                  return const SizedBox();
                },
              ),
            ],
          );
        }

        if (state is RealEstatesError) {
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
                      context.read<RealEstatesCubit>().getAllRealEstates();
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
