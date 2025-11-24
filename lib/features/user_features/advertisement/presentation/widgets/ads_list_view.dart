import 'package:ardualmuearid/features/user_features/advertisement/presentation/logic/cubit/get_ads_cubit/get_advertisements_cubit.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/widgets/ads_view_building.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/widgets/empty_ads.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/real_estate_skeletonize.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AdsListView extends StatelessWidget {
  const AdsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetAdvertisementsCubit, GetAdvertisementsState>(
      builder: (context, state) {
        if (state is GetAdvertisementsLoading) {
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

        if (state is GetAdvertisementsSuccess) {
          final ads = state.advertisementsModelList;
          final cubit = context.watch<GetAdvertisementsCubit>();
          final bool isLoadingMore = cubit.isLoadingMore;
          final bool hasLoadMoreError = cubit.hasLoadMoreError;

          int extraItems = 0;
          if (isLoadingMore) {
            extraItems = 2;
          } else if (hasLoadMoreError) {
            extraItems = 1;
          }

          if (ads.isEmpty) {
            return const EmptyAds();
          }
          return SliverList.builder(
            itemCount: ads.length + extraItems,
            itemBuilder: (context, index) {
              if (index < ads.length) {
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: 30.h,
                    right: 15.w,
                    left: 15.w,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      GoRouter.of(context).push(
                        AppRouter.advertisementsViewsDetails,
                        extra: ads[index],
                      );
                    },
                    child: AdsViewBuilding(ad: ads[index]),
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
                          context.read<GetAdvertisementsCubit>().getAds(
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

        if (state is GetAdvertisementsError) {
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
                      context.read<GetAdvertisementsCubit>().getAds();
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
