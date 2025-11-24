 
import 'dart:developer';
import 'dart:io';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/upload_photo.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/uploading_caption.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/logic/cubit/add_ad_cubit/add_ad_cubit.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class AddAdvertisementThirdScreen extends StatefulWidget {
  const AddAdvertisementThirdScreen({
    super.key,
    this.categoryId,
    this.type,
    required this.countries,
    required this.cities,
    required this.address,
    required this.price,
    required this.description,
  });
  final String? categoryId;
  final String? type;
  final List<String> countries;
  final List<String> cities;
  final String address;
  final String price;
  final String description;
  @override
  State<AddAdvertisementThirdScreen> createState() =>
      _AddAdvertisementThirdScreenState();
}

class _AddAdvertisementThirdScreenState
    extends State<AddAdvertisementThirdScreen> {
  File? storeImage;

  File? anotherProductImage;
  List<File> anotherProductImages = [];

  List<File> _getAllImages() {
    List<File> allImages = [];

    if (storeImage != null) {
      allImages.add(storeImage!);
    }

    allImages.addAll(anotherProductImages);

    return allImages;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "اضافة صور",
              style: AppStyle.styleRegular16(context).copyWith(
              fontWeight: FontWeight.w700,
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

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "أرفع صورة الاعلان",
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontFamily: "Almarai",
                          color: AppColors.black,
                        ),
                      ),
                      SizedBox(width: 5.w),
                      Text(
                        "*",
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontWeight: FontWeight.w500,
                          fontFamily: "IBM Plex Sans Arabic",
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 8.h),

                  Text(
                    "اعرض منتجك بأفضل شكل — أضف صورة تُظهر جودته.",
                    style: AppStyle.styleRegular14(context).copyWith(
                      fontFamily: "Almarai",
                      color: const Color(0xFF3F3D56),
                    ),
                  ),

                  SizedBox(height: 8.h),
                  UploadScreen(
                    text: "ارفع صورة اعلانك",
                    imageType: 'store',
                    selectedImage: storeImage,
                    onImageSelected: (File? image) {
                      setState(() {
                        storeImage = image;
                        log(image!.path);
                      });
                    },
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const UploadingCaption(
                        uploadingCaption: "أرفع صور اخري لاعلانك",
                      ),
                      SizedBox(height: 8.h),

                      ...anotherProductImages.asMap().entries.map((entry) {
                        int index = entry.key;
                        File image = entry.value;

                        return Padding(
                          padding: EdgeInsets.only(bottom: 10.h),
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12.r),
                                child: Image.file(
                                  image,
                                  height: 300.h,
                                  width: double.infinity,
                                  fit: BoxFit.contain,
                                ),
                              ),

                              Positioned(
                                top: 8.h,
                                right: 8.w,
                                child: Container(
                                  padding: EdgeInsets.all(4.r),
                                  decoration: const BoxDecoration(
                                    color: Colors.black54,
                                    shape: BoxShape.circle,
                                  ),
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        anotherProductImages.removeAt(index);
                                      });
                                    },
                                    child: Icon(
                                      Icons.close,
                                      color: Colors.white,
                                      size: 20.sp,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),

                      UploadScreen(
                        isShownImage: const SizedBox(),
                        text: anotherProductImages.isEmpty
                            ? "ارفع صور اخري لاعلانك"
                            : "ارفع صورة اضافية",
                        imageType: 'another_product_image',
                        selectedImage: null,
                        onImageSelected: (File? image) {
                          if (image != null) {
                            setState(() {
                              anotherProductImages.add(image);
                              log('Added image: ${image.path}');
                              log(
                                'Total images: ${anotherProductImages.length}',
                              );
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          // SliverToBoxAdapter(
          //   child: Padding(
          //     padding: EdgeInsets.symmetric(horizontal: 15.w),
          //     child: Column(
          //       crossAxisAlignment: CrossAxisAlignment.start,
          //       children: [
          //         Row(
          //           children: [
          //             Text(
          //               "أرفع فيديو لاعلان",
          //               style: AppStyle.styleRegular14(context).copyWith(
          //                 fontFamily: "Almarai",
          //                 color: AppColors.black,
          //               ),
          //             ),
          //             SizedBox(width: 5.w),
          //             Text(
          //               "*",
          //               style: AppStyle.styleRegular14(context).copyWith(
          //                 fontWeight: FontWeight.w500,
          //                 fontFamily: "IBM Plex Sans Arabic",
          //                 color: AppColors.primaryColor,
          //               ),
          //             ),
          //           ],
          //         ),

          //         SizedBox(height: 8.h),

          //         Text(
          //           "الفيديو يساعد المشتري على رؤية التفاصيل الحقيقية للمنتج",
          //           style: AppStyle.styleRegular14(context).copyWith(
          //             fontFamily: "Almarai",
          //             color: const Color(0xFF3F3D56),
          //           ),
          //         ),

          //         SizedBox(height: 8.h),
          //         UploadScreen(
          //           text: "ارفع فيديو اعلانك",
          //           imageType: 'store',
          //           selectedImage: storeImage,
          //           onImageSelected: (File? image) {
          //             setState(() {
          //               storeImage = image;
          //               log(image!.path);
          //             });
          //           },
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  BlocConsumer<AddAdCubit, AddAdState>(
                    listener: (context, state) {
                      if (state is AddAdSuccess) {
                        GoRouter.of(context).push(AppRouter.sendAddSuccess);
                      }
                      if (state is AddAdError) {
                        Fluttertoast.showToast(
                          gravity: ToastGravity.TOP,
                          backgroundColor: Colors.red,
                          textColor: AppColors.white,
                          fontSize: 16.sp,
                          msg: state.error.message,
                        );
                      }
                    },
                    builder: (context, state) {
                      return CustomElevatedButton(
                        verticalPadding: 12.h,
                        gradient: const LinearGradient(
                          colors: [AppColors.accentBlue, AppColors.accentBlue],
                        ),
                        onPressed: state is AddAdLoading
                            ? () {}
                            : () async {
                                if (_getAllImages().isEmpty) {
                                  Fluttertoast.showToast(
                                    gravity: ToastGravity.TOP,
                                    backgroundColor: Colors.red,
                                    textColor: AppColors.white,
                                    fontSize: 16.sp,
                                    msg: "يرجى إضافة صورة واحدة على الأقل",
                                  );
                                  return;
                                }

                                final images = await Future.wait(
                                  _getAllImages().map(
                                    (image) async =>
                                        await MultipartFile.fromFile(
                                          image.path,
                                          filename: image.path.split('/').last,
                                        ),
                                  ),
                                );

                                final formData = FormData.fromMap({
                                  "title_ar": "اعلان",
                                  "description_ar": widget.description,
                                  "productPrice":
                                      double.tryParse(widget.price) ?? 0.0,
                                  "currency": "KWD",
                                  "type": widget.type,
                                  "plan": "featured",
                                  "categoryId": widget.categoryId,
                                  "targetCountries": widget.countries,
                                  "targetGovernorates": widget.cities,
                                  "adPrice": 50.00,
                                  "displayOrder": 1,
                                  "appLocation": "home",
                                  "bannerSize": "large",
                                  "images": images,
                                });

                                context.read<AddAdCubit>().addAd(
                                  data: formData,
                                );
                              },
                        child: state is AddAdLoading
                            ? SizedBox(
                                width: 20.w,
                                height: 20.w,
                                child: const CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              )
                            : Row(
                                children: [
                                  Text(
                                    "انشر الاعلان",
                                    style: AppStyle.styleSemiBold20(
                                      context,
                                    ).copyWith(color: AppColors.white),
                                  ),
                                  SizedBox(width: 10.w),
                                  Icon(
                                    color: Colors.white,
                                    Icons.arrow_forward_ios,
                                    size: 20.sp,
                                  ),
                                ],
                              ),
                      );
                    },
                  ),

                  SizedBox(height: 25.h),

                  CustomElevatedButton(
                    verticalPadding: 12.h,
                    gradient: const LinearGradient(
                      colors: [Color(0xFFE3E3E3), Color(0xFFE3E3E3)],
                    ),
                    child: Row(
                      children: [
                        Text(
                          "الخطوة السابقة",
                          style: AppStyle.styleSemiBold20(
                            context,
                          ).copyWith(color: const Color(0xFF6C6C89)),
                        ),
                        SizedBox(width: 10.w),
                        Icon(
                          color: const Color(0xFF6C6C89),
                          Icons.arrow_back_ios,
                          size: 20.sp,
                        ),
                      ],
                    ),
                    onPressed: () {
                      GoRouter.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
