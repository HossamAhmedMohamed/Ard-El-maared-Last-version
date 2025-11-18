import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_response_model/competitions_response_model.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CompetitionsWidgets extends StatefulWidget {
  const CompetitionsWidgets({
    super.key,
    required this.screenWidth,
    required this.competition,
  });
  final double screenWidth;

  final List<CompetitionsResponseModel> competition;

  @override
  State<CompetitionsWidgets> createState() => _CompetitionsWidgetsState();
}

class _CompetitionsWidgetsState extends State<CompetitionsWidgets> {
  final List<Color> competitionColors = [
    const Color(0xFF0086D9),
    const Color(0xFFFF6B9D),
    const Color(0xFF9C27B0),
    const Color(0xFFFF9800),
    const Color(0xFF4CAF50),
    const Color(0xFFE91E63),
    const Color(0xFF00BCD4),
    const Color(0xFFFF5722),
    const Color(0xFF673AB7),
    const Color(0xFF009688),
    const Color(0xFFFFC107),
    const Color(0xFF3F51B5),
  ];

  @override
  void initState() {
    super.initState();

    competitionColors.shuffle();
  }

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      sliver: SliverMainAxisGroup(
        slivers: [
          SliverToBoxAdapter(
            child: Image.asset(
              Assets.imagesCompetitionsFeature,
              fit: BoxFit.cover,
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),
          SliverToBoxAdapter(
            child: Text(
              "احدث المسابقات",
              style: AppStyle.styleBold20(context).copyWith(
                color: Colors.black,
                fontFamily: "Almarai",
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),
          SliverGrid.builder(
            itemCount: widget.competition.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 5.w,
              mainAxisSpacing: 10.h,
              childAspectRatio: (0.6.w / 0.36.h).clamp(0.5, 1.5),
            ),
            itemBuilder: (context, index) {
              final containerColor = competitionColors[index % competitionColors.length];
              return Container(
                // height: screenWidth >= 800 ? 150.h : 120.h,
                decoration: BoxDecoration(
                  color: containerColor,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 10.h,
                      bottom: 0,
                      right: 0,
                      left: widget.screenWidth >= 800 ? 190.w : 80.w,
                      child: Image.asset(
                        Assets.imagesShadowPhotoAuctionsAndCompetions,
                        fit: BoxFit.fill,
                        width: 138.w,
                        height: 138.h,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(right: 12.w, left: 12.w),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          if (widget.competition[index].imageUrl != null &&
                              widget.competition[index].imageUrl != "") ...[
                            Expanded(
                              child: CustomCachedNetworkImage(
                                width: 83.w,
                                height: 100.h,
                                fit: BoxFit.cover,
                                imageUrl:
                                    widget.competition[index].imageUrl ?? "",
                              ),
                            ),
                            // SizedBox(width: 12.w),
                          ] else ...[
                            const Expanded(child: SizedBox()),
                            // SizedBox(width: 12.w),
                          ],

                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(left: 6.w),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  SizedBox(height: 20.h),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      FittedBox(
                                        child: Text(
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          "مسابقة",
                                          style:
                                              AppStyle.styleRegular14(
                                                context,
                                              ).copyWith(
                                                fontFamily: "Almarai",
                                                fontWeight: FontWeight.w800,
                                                color: Colors.white,
                                              ),
                                        ),
                                      ),
                                      FittedBox(
                                        child: Text(
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          widget.competition[index].title
                                              .split(" ")
                                              .skip(1)
                                              .join(" "),
                                          style:
                                              AppStyle.styleRegular14(
                                                context,
                                              ).copyWith(
                                                fontFamily: "Almarai",
                                                fontWeight: FontWeight.w800,
                                                color: Colors.white,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 15.h),
                                  GestureDetector(
                                    onTap: () {
                                      GoRouter.of(context).push(
                                        extra: widget.competition[index],
                                        AppRouter.aboutCompetitionsScreen,
                                      );
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8.w,
                                        vertical: 4.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(
                                          10.r,
                                        ),
                                      ),
                                      child: FittedBox(
                                        child: Text(
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          "شارك الآن",
                                          style:
                                              AppStyle.styleRegular12(
                                                context,
                                              ).copyWith(
                                                fontFamily: "Almarai",
                                                fontWeight: FontWeight.w400,
                                                color: const Color(0xFF3F3D56),
                                              ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10.h),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
