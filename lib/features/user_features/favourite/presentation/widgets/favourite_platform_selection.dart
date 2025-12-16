import 'package:ardualmuearid/config/widgets/custom_box_decoration.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/logic/cubit/get_wish_list_cubit/get_wish_list_cubit.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/widgets/empty_favourite_screen.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/widgets/platform_skeletonizer_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

class FavouritePlatformSelection extends StatefulWidget {
  const FavouritePlatformSelection({super.key});

  @override
  State<FavouritePlatformSelection> createState() =>
      _FavouritePlatformSelectionState();
}

class _FavouritePlatformSelectionState
    extends State<FavouritePlatformSelection> {
  @override
  void initState() {
    context.read<GetWishListCubit>().getWishList(type: "STORE");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetWishListCubit, GetWishListState>(
      builder: (context, state) {
        if (state is GetWishListLoading) {
          return const SliverToBoxAdapter(child: PlatformOrProducSkeletonizerWidget());
        }
    
        if (state is GetWishListSuccess) {
          final wishListItems = state.wishListItems;
    
          if (wishListItems.isEmpty) {
            return const SliverToBoxAdapter(child: EmptyFavouriteScreen(isPlatform: true));
          }
          return SliverToBoxAdapter(
            child: Column(
              children: List.generate(wishListItems.length, (index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 25.h),
                  child: Container(
                    decoration: getContainerBoxDecoration(),
                
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 10.h,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8.r),
                            child: CachedNetworkImage(
                                width: 101.w,
                              height: 101.h,
                              fit: BoxFit.cover,
                              imageUrl:
                                  wishListItems[index].product!.mainImage ?? "",
                              imageBuilder: (context, imageProvider) => Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.0),
                                  image: DecorationImage(
                                    image: imageProvider,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              placeholder: (context, url) => Skeletonizer(
                                enabled: true,
                                child: Image.asset(
                                  Assets.imagesPerfuiemOrange,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              errorWidget: (context, url, error) =>
                                  const Center(child: Icon(Icons.error)),
                            ),
                          ),
                        ),
                
                        SizedBox(width: 12.w),
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: EdgeInsets.only(left: 15.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            wishListItems[index]
                                                .product!
                                                .nameAr,
                                            style:
                                                AppStyle.styleRegular16(
                                                  context,
                                                ).copyWith(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                          ),
                
                                          Text(
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            wishListItems[index]
                                                .product!
                                                .descriptionAr,
                                            style:
                                                AppStyle.styleRegular12(
                                                  context,
                                                ).copyWith(
                                                  color: AppColors.accentBlue,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                
                                    Container(
                                      padding: EdgeInsets.all(4.r),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: const Color(0xFFD1D1DB),
                                          width: 1.w,
                                        ),
                                      ),
                                      child: SvgPicture.asset(
                                        width: 20.w,
                                        height: 20.h,
                                        fit: BoxFit.contain,
                                        Assets.imagesNewwwActiveHeart,
                                      ),
                                    ),
                                  ],
                                ),
                
                                SizedBox(height: 5.h),
                
                                const Row(
                                  children: [
                                    Expanded(
                                      child: Divider(color: Color(0xFFDEDEDE)),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 5.h),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          wishListItems[index]
                                              .product!
                                              .avgRating,
                                          style:
                                              AppStyle.styleRegular12(
                                                context,
                                              ).copyWith(
                                                color: const Color(0xFF484C52),
                                              ),
                                        ),
                
                                        // SizedBox(width: 5.w),
                                        Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 14.sp,
                                        ),
                
                                        SizedBox(width: 4.w),
                                        Text(
                                          "(${wishListItems[index].product!.reviewCount}  تقييم)",
                                          style:
                                              AppStyle.styleRegular12(
                                                context,
                                              ).copyWith(
                                                color: const Color(0xFFF9B023),
                                              ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          );
        }
    
        if (state is GetWishListError) {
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
                      context.read<GetWishListCubit>().getWishList(
                        type: "STORE",
                      );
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
