import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/logic/cubit/get_ads_cubit/get_advertisements_cubit.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/widgets/ads_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AdvertisementsViewsScreen extends StatefulWidget {
  const AdvertisementsViewsScreen({super.key});

  @override
  State<AdvertisementsViewsScreen> createState() =>
      _AdvertisementsViewsScreenState();
}

class _AdvertisementsViewsScreenState extends State<AdvertisementsViewsScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    context.read<GetAdvertisementsCubit>().getAds();
    _scrollController.addListener(_onScroll);
    super.initState();
  }

  void _onScroll() {
    final cubit = context.read<GetAdvertisementsCubit>();
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent) {
      if (cubit.hasMore && !cubit.isLoadingMore && !cubit.hasLoadMoreError) {
        cubit.getAds(isLoadMore: true);
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final screenWidth = MediaQuery.of(context).size.width;
    // final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
 
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "الاعلانات المشاهدة",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w600,
                color: const Color(0xFF3F3D56),
                fontFamily: "Almarai",
              ),
            ),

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
          ),

          SliverToBoxAdapter(child: SizedBox(height: 15.h)),
 
          const AdsListView(),

   
          SliverToBoxAdapter(child: SizedBox(height: 100.h)),
        ],
      ),
    );
  }
}
