import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_expansion_tile.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/config/widgets/rating_data.dart';
import 'package:ardualmuearid/config/widgets/rating_widget.dart';
import 'package:ardualmuearid/config/widgets/review_container.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class PromoterProductDetails extends StatefulWidget {
  const PromoterProductDetails({super.key});

  @override
  State<PromoterProductDetails> createState() => _PromoterProductDetailsState();
}

class _PromoterProductDetailsState extends State<PromoterProductDetails> {
  final pageController = PageController();

  // final TextEditingController _reviewController = TextEditingController();

  int currentIndex = 0;
  int counter = 1;

  void _updateCounter(int value) {
    setState(() {
      counter = value;
    });
  }

  Widget _buildCounterButton(IconData icon, bool isPlus) {
    return Container(
      width: 25.w,
      height: 25.h,
      decoration: BoxDecoration(
        color: isPlus ? AppColors.accentBlue : Colors.white,
        borderRadius: BorderRadius.circular(50.r),
        border: Border.all(color: const Color(0xFF6C6C89), width: 0.5.w),
      ),
      child: Icon(
        icon,
        size: 14.sp,
        color: isPlus ? Colors.white : const Color(0xFF6C6C89),
      ),
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    // _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "تفاصيل المنتج",
              style: AppStyle.styleRegular14(context).copyWith(
                fontWeight: FontWeight.w500,
                color: const Color(0xFF3F3D56),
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

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 317.h,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: 15.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: const Color(0xFFDEDEDE),
                      width: 1.w,
                    ),
                  ),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10.r),
                        child: PageView.builder(
                          controller: pageController,
                          onPageChanged: (index) {
                            setState(() {
                              currentIndex = index;
                            });
                          },
                          itemCount: 3,
                          itemBuilder: (context, index) {
                            return Image.asset(
                              // color: Colors.black,
                              Assets.imagesPerfuiemOrange,
                              height: 317.h,
                              fit: BoxFit.fill,
                            );
                          },
                        ),
                      ),

                      Positioned(
                        left: 20.w,
                        top: 8.h,
                        child: InkWell(
                          onTap: () {},
                          child: Container(
                            width: 31.w,
                            height: 31.h,
                            padding: EdgeInsets.all(3.r),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFD1D1DB),
                                width: 1.w,
                              ),
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                Assets.imagesNewwwInactiveHeart,
                                width: 20.w,
                                height: 20.h,
                              ),
                            ),
                          ),
                        ),
                      ),

                      Positioned(
                        right: 16.w,
                        bottom: 15.h,
                        child: SvgPicture.asset(
                          Assets.imagesShare,
                          width: 60.w,
                          height: 60.h,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 10.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    3,
                    (index) => Container(
                      margin: EdgeInsets.symmetric(horizontal: 2.w),
                      width: currentIndex == index ? 26.w : 7.w,
                      height: currentIndex == index ? 5.h : 7.h,
                      decoration: BoxDecoration(
                        color: currentIndex == index
                            ? AppColors.accentBlue
                            : const Color(0xFFD8D8D8),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        "OUD ISPAHAN",
                                        style: AppStyle.styleSemiBold20(context)
                                            .copyWith(
                                              color: const Color(0xFF3F3D56),
                                            ),
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 15.h),

                                Row(
                                  children: [
                                    Text(
                                      "350",
                                      style: AppStyle.styleBold20(
                                        context,
                                      ).copyWith(color: AppColors.accentBlue),
                                    ),
                                    SizedBox(width: 8.w),
                                    Text(
                                      '500',
                                      style: AppStyle.styleRegular13(context)
                                          .copyWith(
                                            color: const Color(0xFFB0B0B0),
                                            decoration:
                                                TextDecoration.lineThrough,
                                            decorationColor: const Color(
                                              0xFFB0B0B0,
                                            ),
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 15.h),

                                Row(
                                  children: [
                                    Text(
                                      '4.5',
                                      style: AppStyle.styleRegular12(context)
                                          .copyWith(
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
                                      "(50  تقييم)",
                                      style: AppStyle.styleRegular12(context)
                                          .copyWith(
                                            color: const Color(0xFFF9B023),
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          SizedBox(width: 10.w),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    "230",
                                    style: AppStyle.styleRegular15(context)
                                        .copyWith(
                                          color: const Color(0xFF6C6C89),
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),

                                  SizedBox(width: 4.w),

                                  SvgPicture.asset(
                                    Assets.imagesViewAuction,
                                    width: 16.w,
                                    height: 16.h,
                                    fit: BoxFit.contain,
                                  ),
                                ],
                              ),

                              SizedBox(height: 14.h),

                              Row(
                                children: [
                                  Text(
                                    "40",
                                    style: AppStyle.styleRegular15(context)
                                        .copyWith(
                                          color: const Color(0xFF6C6C89),
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),

                                  SizedBox(width: 4.w),

                                  SvgPicture.asset(
                                    Assets.imagesCartAuction,
                                    width: 19.w,
                                    height: 19.h,
                                    fit: BoxFit.contain,
                                  ),
                                ],
                              ),
                              SizedBox(height: 14.h),

                              Row(
                                children: [
                                  Text(
                                    "21",
                                    style: AppStyle.styleRegular15(context)
                                        .copyWith(
                                          color: const Color(0xFF6C6C89),
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),

                                  SizedBox(width: 4.w),

                                  SvgPicture.asset(
                                    Assets.imagesHeartAuction,
                                    width: 17.w,
                                    height: 17.h,
                                    fit: BoxFit.contain,
                                  ),
                                ],
                              ),

                              SizedBox(height: 14.h),

                              Row(
                                children: [
                                  Text(
                                    "40",
                                    style: AppStyle.styleRegular15(context)
                                        .copyWith(
                                          color: const Color(0xFF6C6C89),
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),

                                  SizedBox(width: 4.w),

                                  SvgPicture.asset(
                                    Assets.imagesShareAuction,
                                    width: 19.w,
                                    height: 19.h,
                                    fit: BoxFit.contain,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),

                      SizedBox(height: 35.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "الكمية",
                            style: AppStyle.styleRegular15(context).copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 15.w,
                              vertical: 10.h,
                            ),
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.r),
                                side: BorderSide(
                                  color: const Color(0xFFDEDEDE),
                                  width: 0.84.w,
                                ),
                              ),
                              color: Colors.white,
                            ),
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    if (counter < 100) {
                                      _updateCounter(counter + 1);
                                    }
                                  },
                                  child: _buildCounterButton(Icons.add, true),
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(
                                    horizontal: 15.w,
                                  ),
                                  child: Center(
                                    child: Text(
                                      '$counter',
                                      style: AppStyle.styleRegular13(context)
                                          .copyWith(
                                            fontFamily: "Inter",
                                            color: AppColors.accentBlue,
                                          ),
                                    ),
                                  ),
                                ),

                                GestureDetector(
                                  onTap: () {
                                    if (counter > 1) {
                                      _updateCounter(counter - 1);
                                    }
                                  },
                                  child: _buildCounterButton(
                                    Icons.remove,
                                    false,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15.h),

                      const Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: Color(0xFFDEDEDE),
                              thickness: 1,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      Align(
                        alignment: Alignment.centerRight,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "الوصف",
                              style: AppStyle.styleRegular15(context).copyWith(
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),

                            SizedBox(height: 10.h),

                            Text(
                              "هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن",
                              style: AppStyle.styleRegular14(context).copyWith(
                                color: const Color(0xFF6C6C89),
                                fontWeight: FontWeight.w500,
                                fontFamily: "Cairo",
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 20.h),

                      const CustomExpansionTile(
                        title: "طريقة الاستعمال",
                        content:
                            "هذه حقيقة مثبتة لا يمكن تغييرها هذه حقيقة مثبتة لا يمكن تغييرها هذه حقيقة مثبتة لا يمكن تغييرها هذه حقيقة مثبتة لا يمكن تغييرها هذه حقيقة مثبتة هذه حقيقة مثبتة لا يمكن تغييرها هذه حقيقة مثبتة لا يمكن تغييرها هذه حقيقة مثبتة لا يمكن تغييرها هذه حقيقة مثبتة لا يمكن تغييرها هذه حقيقة مثبتة",
                      ),

                      SizedBox(height: 20.h),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "التقييمات والاراء",
                            style: AppStyle.styleSemiBold20(context).copyWith(
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),

                          SizedBox(height: 20.h),
                          const RatingWidget(
                            averageRating: 4.5,
                            totalReviews: 85,
                            ratings: [
                              RatingData(stars: 5, count: 45),
                              RatingData(stars: 4, count: 25),
                              RatingData(stars: 3, count: 10),
                              RatingData(stars: 2, count: 3),
                              RatingData(stars: 1, count: 2),
                            ],
                          ),

                          SizedBox(height: 10.h),

                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: SizedBox(
                              height: screenWidth > 800 ? 200.h : 150.h,
                              child: Row(
                                children: List.generate(
                                  6,
                                  (index) => Padding(
                                    padding: EdgeInsets.only(
                                      left: 15.w,
                                      right: 0.w,
                                      bottom: 10.h,
                                    ),
                                    child: ReviewContainer(
                                      userName: "نهال",
                                      reviewText:
                                          "منتج رائع يستحق الشراء هناك حقيقة مثبتة منذ زمن طويل",
                                      reviewDate: DateTime.now(),
                                      rating: 4,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          CustomTextFormField(
                            hintText: "اضف تعليقا",
                            suffixIcon: Padding(
                              padding: EdgeInsets.all(13.r),
                              child: SvgPicture.asset(
                                Assets.imagesSendRate,
                                width: 20.w,
                                height: 20.h,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 20.h),
                      SizedBox(
                        width: double.infinity,
                        child: CustomElevatedButton(
                          verticalPadding: 15.h,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'أضف للعربة',
                                style: AppStyle.styleSemiBold16(context)
                                    .copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                              ),

                              SizedBox(width: 10.w),

                              SvgPicture.asset(
                                Assets.imagesShoppingCartWhite,
                                width: 22.w,
                                height: 22.h,
                              ),
                            ],
                          ),
                          onPressed: () {},
                        ),
                      ),


                        SizedBox(height: 20.h),
                      SizedBox(
                        width: double.infinity,
                        child: CustomElevatedButtonWithoutGradient(
                          verticalPadding: 15.h,
                          backgroundColor: const Color(0xFF008000),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'ترويج',
                                style: AppStyle.styleSemiBold16(context)
                                    .copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                              ),

                              SizedBox(width: 10.w),

                              SvgPicture.asset(
                                Assets.imagesActiveTarweeg,
                                width: 20.w,
                                height: 20.h,
                              ),
                            ],
                          ),
                          onPressed: () {
                            GoRouter.of(context).push(AppRouter.productForPromotingScreen);
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20.h),
              ],
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ),
        ],
      ),
    );
  }
}
