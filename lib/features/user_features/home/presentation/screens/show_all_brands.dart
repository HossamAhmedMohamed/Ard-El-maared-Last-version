import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_brands_cubit/home_brands_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/brands_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ShowAllBrands extends StatefulWidget {
  const ShowAllBrands({super.key});

  @override
  State<ShowAllBrands> createState() =>
      _ShowAllBrandsState();
}

class _ShowAllBrandsState extends State<ShowAllBrands> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    context.read<HomeBrandsCubit>().fetchAllBrands();
    _scrollController.addListener(_onScroll);
    super.initState();
  }

  void _onScroll() {
    final cubit = context.read<HomeBrandsCubit>();
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent) {
      if (cubit.hasMore && !cubit.isLoadingMore && !cubit.hasLoadMoreError) {
        cubit.fetchAllBrands(isLoadMore: true);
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
 
      body: RefreshIndicator(
        color: AppColors.accentBlue,
        onRefresh: () async {
          context.read<HomeBrandsCubit>().fetchAllBrands();
        },
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 10.h)),
            CustomSliverAppBar(
              appBarHeight: 60.h,
              title: Text(
                " الماركات",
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
         
            const BrandsListView(),
        
           
            SliverToBoxAdapter(child: SizedBox(height: 100.h)),
          ],
        ),
      ),
    );
  }
}
