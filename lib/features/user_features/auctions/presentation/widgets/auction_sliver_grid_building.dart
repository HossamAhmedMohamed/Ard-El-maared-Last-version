import 'package:ardualmuearid/features/user_features/auctions/presentation/logic/cubit/get_auctions_cubit.dart';
import 'package:ardualmuearid/features/user_features/auctions/presentation/widgets/auction_grid_items_building.dart';
import 'package:ardualmuearid/features/user_features/auctions/presentation/widgets/empty_auctions.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/grid_view_item_skeletonizer.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AuctionSliverGridViewBuilding extends StatelessWidget {
  const AuctionSliverGridViewBuilding({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });

  final double screenWidth;
  final double screenHeight;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetAuctionsCubit, GetAuctionsState>(
      builder: (context, state) {
        if (state is GetAuctionsLoading) {
          return SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: screenWidth > 800 ? 3 : 2,
              childAspectRatio: (0.2.w / 0.36.h).clamp(0.5, 1),
              crossAxisSpacing: 15.w,
              mainAxisSpacing: 10.h,
            ),
            itemCount: 8,
            itemBuilder: (context, index) => const Skeletonizer(
              enabled: true,
              child: GridItemBuildingSkeleton(),
            ),
          );
        } else if (state is GetAuctionsSuccess) {
          final products = state.auctions;
          final cubit = context.watch<GetAuctionsCubit>();
          final bool isLoadingMore = cubit.isLoadingMore;
          final bool hasLoadMoreError = cubit.hasLoadMoreError;

          int extraItems = 0;
          if (isLoadingMore) {
            extraItems = 2;
          } else if (hasLoadMoreError) {
            extraItems = 1;
          }

          if (products.isEmpty) {
            return const EmptyAuctions();
          }

          return SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            sliver: SliverGrid.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: screenWidth > 800 ? 3 : 2,
                childAspectRatio: (0.215.w / 0.36.h).clamp(0.5, 1),
                crossAxisSpacing: 15.w,
                mainAxisSpacing: 10.h,
              ),
              itemCount: products.length + extraItems,
              itemBuilder: (context, index) {
                if (index < products.length) {
                  final product = products[index];
                  return GestureDetector(
                    onTap: () {
                      GoRouter.of(
                        context,
                      ).push(extra: product, AppRouter.auctionDetailsScreen);
                    },
                    child: AuctionGridItemBuilding(auction: product),
                  );
                } else if (isLoadingMore) {
                  return const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(child: CircularProgressIndicator()),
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
                            context.read<GetAuctionsCubit>().getAuctions(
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
            ),
          );
        } else if (state is GetAuctionsError) {
          return SliverToBoxAdapter(
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 40.h),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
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
                        context.read<GetAuctionsCubit>().getAuctions();
                      },
                      child: Text('Retry', style: TextStyle(fontSize: 16.sp)),
                    ),
                  ],
                ),
              ),
            ),
          );
        } else {
          return const SliverToBoxAdapter(child: SizedBox());
        }
      },
    );
  }
}
