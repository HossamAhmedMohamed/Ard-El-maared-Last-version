import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/categories/data/models/estates_details_model/real_estate_details_model.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/real_state_details_selected_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:url_launcher/url_launcher.dart';

class RealEstateDetailsItemWidget extends StatelessWidget {
  const RealEstateDetailsItemWidget({super.key, required this.realEstate});
  final RealEstatesDetailsItemModel realEstate;

  String getArabicLabel(String key) {
    switch (key) {
      case "area":
        return "م";
      case "rooms":
        return "غرف";
      case "elevator":
        return "أسانسير";
      case "bathrooms":
        return " حمام";
      case "floorNumber":
        return "رقم الدور";
      case "apartmentsPerFloor":
        return "عدد الشقق في الدور";
      case "airConditioner":
        return "مكيف";
      case "garage":
        return "جراج";
      default:
        return key;
    }
  }

  static const Map<String, String> detailsIcons = {
    "area": Assets.imagesCarbon,
    "rooms": Assets.imagesBed,
    "elevator": Assets.imagesElevator,
    "bathrooms": Assets.imagesBathroom,
    "floorNumber": Assets.imagesFloatingNumbers,
    "apartmentsPerFloor": Assets.imagesFloatingNumbers,
    "airConditioner": Assets.imagesAirConditioning,
    "garage": Assets.imagesGarage,
  };

  void openGoogleMaps({
    required double latitude,
    required double longitude,
  }) async {
    try {
      if (await MapLauncher.isMapAvailable(MapType.google)) {
        await MapLauncher.showMarker(
          mapType: MapType.google,
          coords: Coords(latitude, longitude),
          title: "Location",
        );
      } else {
        Fluttertoast.showToast(
          gravity: ToastGravity.TOP,
          backgroundColor: Colors.red,
          toastLength: Toast.LENGTH_LONG,
          textColor: Colors.white,
          fontSize: 16.sp,
          msg: "Google Maps is not available on this device.",
        );
      }
    } on MissingPluginException catch (_) {
      Fluttertoast.showToast(
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.red,
        toastLength: Toast.LENGTH_LONG,
        textColor: Colors.white,
        fontSize: 16.sp,
        msg:
            "لا يمكن فتح Google Maps على هذا الجهاز. حاول على جهاز بدعم Google Play.",
      );
    } catch (e) {
      Fluttertoast.showToast(
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.red,
        toastLength: Toast.LENGTH_LONG,
        textColor: Colors.white,
        fontSize: 16.sp,
        msg: "حدث خطأ غير متوقع: $e",
      );
    }
  }

  String timeAgoArabic(DateTime date) {
    final duration = DateTime.now().difference(date);

    if (duration.inSeconds < 60) {
      return "منذ ثوانٍ";
    } else if (duration.inMinutes < 2) {
      return "منذ دقيقة";
    } else if (duration.inMinutes < 60) {
      return "منذ ${duration.inMinutes} دقائق";
    } else if (duration.inHours < 2) {
      return "منذ ساعة";
    } else if (duration.inHours < 24) {
      return "منذ ${duration.inHours} ساعات";
    } else if (duration.inDays < 2) {
      return "منذ يوم";
    } else if (duration.inDays < 7) {
      return "منذ ${duration.inDays} أيام";
    } else {
      return "منذ ${duration.inDays ~/ 7} أسابيع";
    }
  }

  @override
  Widget build(BuildContext context) {
    final detailsMap = realEstate.details?.toMap() ?? {};
    List<Map<String, String>> detailsList = detailsMap.entries.map((e) {
      return {"key": e.key, "value": e.value.toString()};
    }).toList();

    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RealStateDetailsSelectedImages(
            images: realEstate.galleryImageUrls ?? [],
          ),

          const SizedBox(height: 30),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        realEstate.type == "sale" ? "للبيع" : "",
                        style: AppStyle.styleRegular16(context).copyWith(
                          fontFamily: "Almarai",
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1851D5),
                        ),
                      ),
                    ),

                    SizedBox(width: 10.w),

                    Row(
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(
                              width: 18.w,
                              height: 18.h,
                              fit: BoxFit.contain,
                              Assets.imagesClock,
                            ),

                            SizedBox(width: 4.w),

                            Text(
                              timeAgoArabic(
                                DateTime.parse(realEstate.createdAt ?? ""),
                              ),
                              style: AppStyle.styleRegular13(context).copyWith(
                                color: const Color(0xFF6C6C89),
                                fontFamily: "Almarai",
                              ),
                            ),
                          ],
                        ),

                        SizedBox(width: 15.w),

                        Row(
                          children: [
                            SvgPicture.asset(
                              width: 18.w,
                              height: 18.h,
                              fit: BoxFit.contain,
                              color: const Color(0xFF6C6C89),
                              Assets.imagesViewAuction,
                            ),

                            SizedBox(width: 4.w),

                            Text(
                              "${realEstate.views} مشاهدة",
                              style: AppStyle.styleRegular13(context).copyWith(
                                color: const Color(0xFF6C6C89),
                                fontFamily: "Almarai",
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 15.h),

                Padding(
                  padding: EdgeInsets.only(left: 10.w),
                  child: Text(
                    realEstate.title ?? "",
                    style: AppStyle.styleBold20(context).copyWith(
                      fontFamily: "Almarai",
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF3F3D56),
                    ),
                  ),
                ),

                // SizedBox(height: 10.h),

                // Padding(
                //   padding: EdgeInsets.only(left: 10.w),
                //   child: Text(
                //     realEstate.description ?? "",
                //     style: AppStyle.styleBold16(context).copyWith(
                //       fontFamily: "Almarai",
                //       fontWeight: FontWeight.w400,
                //       color: const Color(0xFF3F3D56),
                //     ),
                //   ),
                // ),
                SizedBox(height: 15.h),

                Text(
                  "${realEstate.price} د .ك",
                  style: AppStyle.styleBold20(context).copyWith(
                    color: AppColors.accentBlue,
                    fontWeight: FontWeight.w700,
                    fontFamily: "Almarai",
                  ),
                ),

                const SizedBox(height: 20),

                // Text(
                //   "مواصفات الاعلان",
                //   style: AppStyle.styleRegular15(context).copyWith(
                //     color: const Color(0xFF3F3D56),
                //     fontWeight: FontWeight.w700,
                //     fontFamily: "Almarai",
                //   ),
                // ),
                SizedBox(height: 10.h),

                Container(
                  padding: EdgeInsets.only(
                    left: 10.w,
                    right: 10.w,
                    top: 10.h,
                    bottom: 20.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "مواصفات الاعلان",
                        style: AppStyle.styleRegular15(context).copyWith(
                          color: const Color(0xFF3F3D56),
                          fontWeight: FontWeight.w700,
                          fontFamily: "Almarai",
                        ),
                      ),

                      SizedBox(height: 20.h),
                      Wrap(
                        spacing: 13.w,
                        runSpacing: 10.h,
                        children: List.generate(detailsList.length, (index) {
                          final key = detailsList[index]["key"];
                          final value = detailsList[index]["value"];
                          return Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 5.h,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFDEEBFF),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  detailsIcons[key] ?? Assets.imagesCarbon,
                                  width: 24.w,
                                  height: 24.h,
                                  fit: BoxFit.contain,
                                ),
                                SizedBox(width: 7.w),
                                Text(
                                  key == "elevator" && value == "true"
                                      ? getArabicLabel(
                                          detailsList[index]["key"]!,
                                        )
                                      : key == "elevator" && value == "false"
                                      ? ""
                                      : "${value ?? ""}  ${getArabicLabel(key ?? "")}",
                                  style: AppStyle.styleRegular16(context)
                                      .copyWith(
                                        color: AppColors.accentBlue,
                                        fontFamily: "Almarai",
                                      ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20.h),

                Container(
                  padding: EdgeInsets.only(
                    left: 10.w,
                    right: 10.w,
                    top: 10.h,
                    bottom: 20.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "الوصف",
                        style: AppStyle.styleRegular15(context).copyWith(
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF3F3D56),
                          fontFamily: "Almarai",
                        ),
                      ),

                      SizedBox(height: 10.h),

                      Text(
                        realEstate.description ?? "",
                        style: AppStyle.styleRegular14(context).copyWith(
                          color: const Color(0xFF6C6C89),

                          fontFamily: "Almarai",
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20.h),

                Container(
                  padding: EdgeInsets.only(
                    left: 10.w,
                    right: 10.w,
                    top: 10.h,
                    bottom: 20.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "الموقع",
                        style: AppStyle.styleRegular15(context).copyWith(
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF3F3D56),
                          fontFamily: "Almarai",
                        ),
                      ),

                      SizedBox(height: 10.h),

                      Row(
                        children: [
                          Icon(
                            Icons.place_outlined,
                            color: AppColors.accentBlue,
                            size: 20.sp,
                          ),
                          SizedBox(width: 10.w),

                          Text(
                            realEstate.location?.address ?? "",
                            style: AppStyle.styleRegular16(context).copyWith(
                              color: const Color(0xFF3F3D56),
                              fontFamily: "Almarai",
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 10.h),

                      GestureDetector(
                        onTap: () {
                          openGoogleMaps(
                            latitude: realEstate.location?.lat ?? 0.0,
                            longitude: realEstate.location?.lng ?? 0.0,
                          );
                        },
                        child: Image.asset(
                          width: double.infinity,
                          height: 160.h,
                          fit: BoxFit.cover,
                          Assets.imagesLocationOfAdvertisement,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 65.h),

                Container(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  color: Colors.white,
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          realEstate.publisher?.profilePicture == null
                              ? Icon(
                                  Icons.person,
                                  color: AppColors.black,
                                  size: 33.sp,
                                )
                              : CustomCachedNetworkImage(
                                  width: 33.w,
                                  height: 33.h,
                                  fit: BoxFit.cover,
                                  imageUrl:
                                      realEstate.publisher?.profilePicture ??
                                      "",
                                ),

                          SizedBox(width: 10.w),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  realEstate.publisher?.username ?? "",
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
                                      realEstate.publisher?.totalPoints ?? "",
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
                                      "(${realEstate.publisher?.totalReferrals}  تقييم)",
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
                                  final phone =
                                      realEstate.publisher?.phone ?? "";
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
                              path: realEstate.publisher?.phone ?? "",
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
