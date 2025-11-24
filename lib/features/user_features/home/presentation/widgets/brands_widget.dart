import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_brands_cubit/home_brands_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/brands_widget_skeletonizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BrandsWidget extends StatelessWidget {
  const BrandsWidget({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });

  final double screenWidth;
  final double screenHeight;

  @override
  Widget build(BuildContext context) {
    // double childAspectRatio = (0.22.w / 0.36.h).clamp(0.5, 1);
    // double itemWidth = screenWidth > 800
    //     ? (screenWidth / 3) - 30.w
    //     : (screenWidth / 2) - 30.w;
    // double itemHeight = itemWidth / childAspectRatio;

    return SliverToBoxAdapter(
      child: BlocBuilder<HomeBrandsCubit, HomeBrandsState>(
        builder: (context, state) {
          if (state is HomeBrandsLoading) {
            return BrandsWidgetSkeletonizer(
              screenWidth: screenWidth,
              screenHeight: screenHeight,
            );
          }

          if (state is HomeBrandsError) {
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
                      context.read<HomeBrandsCubit>().fetchAllBrands();
                    },
                    child: Text('Retry', style: TextStyle(fontSize: 16.sp)),
                  ),
                ],
              ),
            );
          }

          if (state is HomeBrandsLoaded) {
            final brands = state.brands;
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                height: 210.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: List.generate(brands.length >= 20 ? 20 : brands.length, (index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        right: 15.w,
                        left: index == brands.length - 1 ? 15.w : 0,
                      ),
                      child: GestureDetector(
                        onTap: () {},
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.r),
                          child: AspectRatio(
                            aspectRatio: 167.w / 210.h,
                            child: CustomCachedNetworkImage(
                              imageUrl: brands[index].logoUrl ?? '',
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
