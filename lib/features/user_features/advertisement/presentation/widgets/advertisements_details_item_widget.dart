import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/advertisement/data/models/advertisements_model/ads_model.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/real_state_details_selected_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:url_launcher/url_launcher.dart';

class AdvertisementsDetailsItemWidget extends StatelessWidget {
  const AdvertisementsDetailsItemWidget({super.key, required this.ad});
  final AdvertisementsModel ad;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RealStateDetailsSelectedImages(images: ad.imageUrls),

          const SizedBox(height: 30),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ad.titleAr,

                  style: AppStyle.styleRegular16(context).copyWith(
                    color: const Color(0xFF3F3D56),
                    fontWeight: FontWeight.w600,
                    fontFamily: "Almarai",
                  ),
                  // textDirection: TextDirection.ltr
                  // ,
                ),

                SizedBox(height: 8.h),

                Text(
                  ad.descriptionAr,

                  style: AppStyle.styleRegular14(context).copyWith(
                    color: const Color(0xFF3F3D56),
                    fontFamily: "Almarai",
                  ),
                  // textDirection: TextDirection.ltr
                  // ,
                ),

                SizedBox(height: 12.h),

                Text(
                  "${ad.productPrice} ${ad.currency}",
                  style: AppStyle.styleRegular16(context).copyWith(
                    color: AppColors.accentBlue,
                    fontWeight: FontWeight.w700,
                    fontFamily: "Almarai",
                  ),
                ),

                SizedBox(height: 12.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          ad.clicksCount.toString(),
                          style: AppStyle.styleRegular15(context).copyWith(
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

                    SizedBox(width: 20.w),

                    Row(
                      children: [
                        Text(
                          ad.viewsCount.toString(),
                          style: AppStyle.styleRegular15(context).copyWith(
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
                  ],
                ),

                SizedBox(height: 40.h),

                Container(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  color: Colors.white,
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ad.createdBy.profilePicture == null
                              ? Icon(
                                  Icons.person,
                                  color: AppColors.black,
                                  size: 33.sp,
                                )
                              : CustomCachedNetworkImage(
                                  width: 33.w,
                                  height: 33.h,
                                  fit: BoxFit.cover,
                                  imageUrl: ad.createdBy.profilePicture ?? "",
                                ),

                          SizedBox(width: 10.w),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  ad.createdBy.username ,
                                  style: AppStyle.styleRegular14(context)
                                      .copyWith(
                                        fontFamily: "Almarai",
                                        color: AppColors.accentBlue,
                                      ),
                                ),

                                SizedBox(height: 5.h),

                                Row(
                                  children: [
                                    Text(
                                      ad.createdBy.totalPoints ,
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
                                      "(${ad.createdBy.totalReferrals}  تقييم)",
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

                          Row(
                            children: [
                              InkWell(
                                onTap: () async {
                                  final phone = ad.createdBy.phone ;
                                  final url = Uri.parse("https://wa.me/$phone");

                                  if (await canLaunchUrl(url)) {
                                    await launchUrl(
                                      url,
                                      mode: LaunchMode.externalApplication,
                                    );
                                  } else {
                                    Fluttertoast.showToast(
                                      backgroundColor: Colors.red,
                                      gravity: ToastGravity.TOP,
                                      textColor: Colors.white,
                                      msg: "Unable to open WhatsApp",
                                    );
                                  }
                                },
                                child: Container(
                                  width: 40.w,
                                  height: 40.h,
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
                                      Assets.imagesWhatsapp,
                                      width: 28.w,
                                      height: 28.h,
                                    ),
                                  ),
                                ),
                              ),

                              // SizedBox(width: 15.w),

                              // InkWell(
                              //   onTap: () {},
                              //   child: Container(
                              //     width: 40.w,
                              //     height: 40.h,
                              //     padding: EdgeInsets.all(3.r),
                              //     decoration: BoxDecoration(
                              //       color: Colors.white,
                              //       shape: BoxShape.circle,
                              //       border: Border.all(
                              //         color: const Color(0xFFD1D1DB),
                              //         width: 1.w,
                              //       ),
                              //     ),
                              //     child: Center(
                              //       child: SvgPicture.asset(
                              //         Assets.imagesChat,
                              //         width: 24.w,
                              //         height: 24.h,
                              //       ),
                              //     ),
                              //   ),
                              // ),
                              SizedBox(width: 20.w),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      SizedBox(
                        width: double.infinity,
                        child: CustomElevatedButton(
                          verticalPadding: 15.h,
                          child: Text(
                            'اتصل الان',
                            style: AppStyle.styleSemiBold16(context).copyWith(
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                              fontFamily: "Almarai",
                            ),
                          ),
                          onPressed: () async {
                            final Uri url = Uri(
                              scheme: 'tel',
                              path: ad.createdBy.phone,
                            );

                            if (await canLaunchUrl(url)) {
                              await launchUrl(
                                url,
                                mode: LaunchMode.externalApplication,
                              );
                            } else {
                              Fluttertoast.showToast(
                                backgroundColor: Colors.red,
                                gravity: ToastGravity.TOP,
                                textColor: Colors.white,
                                msg: "Unable to open dialer",
                              );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
