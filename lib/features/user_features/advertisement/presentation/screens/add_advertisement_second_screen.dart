

import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AddAdvertisementSecondScreen extends StatefulWidget {
  const AddAdvertisementSecondScreen({
    super.key,
    this.categoryId,
    this.type,
    required this.countries,
    required this.cities,
  });
  final String? categoryId;
  final String? type;
  final List<String> countries;
  final List<String> cities;

  @override
  State<AddAdvertisementSecondScreen> createState() =>
      _AddAdvertisementSecondScreenState();
}

class _AddAdvertisementSecondScreenState
    extends State<AddAdvertisementSecondScreen> {
  final TextEditingController addressController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  void dispose() {
    addressController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,

      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "تفاصيل اعلان",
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
                  BuildFormLabeled(
                    onChanged: (value) {
                      setState(() {
                        addressController.text = value;
                      });
                    },
                    style: AppStyle.styleRegular14(
                      context,
                    ).copyWith(fontFamily: "Almarai", color: Colors.black),
                    label: "عنوان الاعلان",
                    hintText: "ادخل عنوان الاعلان",
                    controller: addressController,
                  ),

                  SizedBox(height: 25.h),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "سعر المنتج",
                        style: AppStyle.styleRegular14(context).copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontFamily: "Almarai",
                        ),
                      ),
                      SizedBox(height: 8.h),
                      // Input field
                      CustomTextFormField(
                        onChanged: (value) {
                          setState(() {
                            priceController.text = value;
                          });
                        },
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(color: Colors.black, fontFamily: "Almarai"),
                        hintText: "اكتب سعر المنتج",
                        controller: priceController,
                        prefixIcon: Padding(
                          padding: EdgeInsets.only(right: 12.w, left: 10.w),
                          child: Text(
                            "KWD",
                            style: AppStyle.styleRegular14(context).copyWith(
                              color: Colors.black,
                              fontFamily: "Almarai",
                            ),
                          ),
                        ),
                        // suffixIcon: Padding(
                        //   padding: EdgeInsets.only(top: 12.h, left: 10.w),
                        //   child: Text(
                        //     "",
                        //     style: AppStyle.styleRegular14(context).copyWith(
                        //       color: Colors.black,
                        //       fontFamily: "Almarai",
                        //     ),
                        //   ),
                        // ),
                      ),
                    ],
                  ),

                  SizedBox(height: 25.h),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "وصف الاعلان",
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
                      CustomTextFormField(
                        onChanged: (value) {
                          setState(() {
                            descriptionController.text = value;
                          });
                        },
                        controller: descriptionController,
                        hintText: "يمكنك كتابه وصف لاعلان هنا",
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(color: Colors.black, fontFamily: "Almarai"),
                        maxLines: 7,
                        maxLength: null,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "من فضلك ادخل وصف الاعلان";
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomElevatedButton(
                    verticalPadding: 12.h,
                    gradient: LinearGradient(
                      colors:
                          addressController.text.isEmpty ||
                              priceController.text.isEmpty ||
                              descriptionController.text.isEmpty
                          ? [Colors.grey, Colors.grey]
                          : [AppColors.accentBlue, AppColors.accentBlue],
                    ),
                    onPressed:
                        addressController.text.isEmpty ||
                            priceController.text.isEmpty ||
                            descriptionController.text.isEmpty
                        ? () {}
                        : () {
                            GoRouter.of(context).push(
                              extra: {
                                "categoryId": widget.categoryId,
                                "type": widget.type,
                                "countries": widget.countries,
                                "cities": widget.cities,
                                "address": addressController.text,
                                "price": priceController.text,
                                "description": descriptionController.text,
                              },
                              AppRouter.addAdvertisementThirdPage,
                            );
                          },
                    child: Row(
                      children: [
                        Text(
                          "الخطوة التالي",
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

          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ),
        ],
      ),
    );
  }
}
