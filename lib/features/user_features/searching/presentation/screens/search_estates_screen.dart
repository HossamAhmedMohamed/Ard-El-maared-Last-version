import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/real_estate_list_view_building.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/real_estate_skeletonize.dart';
import 'package:ardualmuearid/features/user_features/searching/presentation/logic/cubit/search_estates_cubit/search_estates_cubit.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SearchEstatesScreen extends StatefulWidget {
  const SearchEstatesScreen({super.key});

  @override
  State<SearchEstatesScreen> createState() => _SearchProductsScreenState();
}

class _SearchProductsScreenState extends State<SearchEstatesScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  final ScrollController _scrollController = ScrollController();

  void _onScroll() {
    final cubit = context.read<SearchEstatesCubit>();
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent) {
      if (cubit.hasMore && !cubit.isLoadingMore && !cubit.hasLoadMoreError) {
        cubit.searchRealEstates(
          isLoadMore: true,
          query: _searchController.text,
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 15.h)),
          SliverAppBar(
            pinned: true,
            floating: false,
            automaticallyImplyLeading: false,
            backgroundColor: Colors.white,
            elevation: 0,
            scrolledUnderElevation: 0,
            title: CustomTextFormField(
              autoFocus: true,
              controller: _searchController,
              focusNode: _focusNode,
              hintText: "عن ماذا تبحث؟",
              onChanged: (value) {
                context.read<SearchEstatesCubit>().searchRealEstates(
                  query: value,
                );
                setState(() {
                  _searchController.text = value;
                });
              },
              prefixIcon: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: SvgPicture.asset(
                  Assets.imagesSearch,
                  width: 24.w,
                  height: 24.h,
                ),
              ),
            ),

            actions: [
              Padding(
                padding: EdgeInsets.only(left: 10.h),
                child: GestureDetector(
                  onTap: () {
                    GoRouter.of(context).pop();
                  },
                  child: Icon(
                    Icons.arrow_forward,
                    color: Colors.black,
                    size: 25.sp,
                  ),
                ),
              ),
            ],
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          BlocBuilder<SearchEstatesCubit, SearchEstatesState>(
            builder: (context, state) {
              if (state is SearchEstatesLoading) {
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

              if (state is SearchEstatesLoaded) {
                final realEstates = state.estates;
                final cubit = context.watch<SearchEstatesCubit>();
                final bool isLoadingMore = cubit.isLoadingMore;
                final bool hasLoadMoreError = cubit.hasLoadMoreError;

                int extraItems = 0;
                if (isLoadingMore) {
                  extraItems = 2;
                } else if (hasLoadMoreError) {
                  extraItems = 1;
                }

                return SliverList.builder(
                  itemCount: realEstates.length + extraItems,
                  itemBuilder: (context, index) {
                    if (index < realEstates.length) {
                      return GestureDetector(
                        onTap: () {
                          GoRouter.of(context).push(
                            AppRouter.realEstateDetailsScreen,
                            extra: realEstates[index].id,
                          );
                        },
                        child: RealEstateListViewBuilding(
                          isShown: false,
                          realEstate: realEstates[index],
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
                                    .read<SearchEstatesCubit>()
                                    .searchRealEstates(
                                      query: _searchController.text,
                                      isLoadMore: true);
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

              if (state is SearchEstatesError) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(state.error.icon, color: Colors.red, size: 50),
                        SizedBox(height: 20.h),
                        Text(
                          textAlign: TextAlign.center,
                          state.error.message,
                          style: TextStyle(fontSize: 16.sp, color: Colors.red),
                        ),
                        SizedBox(height: 10.h),

                        ElevatedButton(
                          onPressed: () {
                            context
                                .read<SearchEstatesCubit>()
                                .searchRealEstates(
                                  query: _searchController.text,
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
              return const SliverToBoxAdapter(child: SizedBox.shrink());
            },
          ),
        ],
      ),
    );
  }
}
