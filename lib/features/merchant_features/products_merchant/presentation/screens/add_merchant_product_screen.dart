import 'dart:developer';
import 'dart:io';

import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/upload_photo.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/uploading_caption.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/add_merchant_product_custom_sliver_app_bar.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/color_picker_field.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/countries_for_shown_product_picker_field.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/size_picker_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddMerchantProductScreen extends StatefulWidget {
  const AddMerchantProductScreen({super.key});

  @override
  State<AddMerchantProductScreen> createState() =>
      _AddMerchantProductScreenState();
}

class _AddMerchantProductScreenState extends State<AddMerchantProductScreen> {
  File? productImage;

  File? anotherProductImage;
  List<File> anotherProductImages = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
          const AddMerchantProductCustomSliverAppBar(),
          SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  " ادخل بيانات منتجك",
                  style: AppStyle.styleBold24(context).copyWith(
                    color: AppColors.accentBlue,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: 10.h),
                Text(
                  " أدخل بيانات المنتج التي تريد اضافته",
                  style: AppStyle.styleRegular14(context).copyWith(
                    color: const Color(0xFF7A7A7A),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(
            child: Form(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BuildFormLabeled(
                      label: "اسم المنتج بالعربي",
                      hintText: "ادخل اسم المنتج بالعربي",
                    ),
                    SizedBox(height: 25.h),

                    const BuildFormLabeled(
                      label: "اسم المنتج بالأنجليزي",
                      hintText: "ادخل اسم المنتج بالأنجليزي",
                    ),
                    SizedBox(height: 25.h),

                    const BuildFormLabeled(
                      label: "القسم الرئيسي للمنتج",
                      hintText: "ادخل القسم الرئيسي للمنتج",
                    ),
                    SizedBox(height: 25.h),

                    const BuildFormLabeled(
                      label: "القسم الفرعي للمنتج",
                      hintText: "ادخل القسم الفرعي للمنتج",
                    ),
                    SizedBox(height: 25.h),

                    const BuildFormLabeled(
                      label: "ماركة المنتج اذا وجد",
                      hintText: "ادخل ماركة المنتج اذا وجد",
                    ),
                    SizedBox(height: 25.h),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "نبذة عن المنتج",
                              style: AppStyle.styleRegular14(context).copyWith(
                                fontWeight: FontWeight.w500,
                                fontFamily: "IBM Plex Sans Arabic",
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
                          hintText: "يمكنك كتابه وصف للمنتج",
                          maxLines: 7,
                          maxLength: null,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "من فضلك ادخل نص تجريبي";
                            }
                            return null;
                          },
                        ),
                      ],
                    ),

                    SizedBox(height: 25.h),

                    Column(
                      children: [
                        const UploadingCaption(
                          uploadingCaption: "أرفع الصورة الرئيسية للمنتج",
                        ),
                        SizedBox(height: 8.h),
                        UploadScreen(
                          text: "ارفع صورة لمنتجك",
                          imageType: 'product_image',
                          selectedImage: productImage,
                          onImageSelected: (File? image) {
                            setState(() {
                              productImage = image;
                              log(image!.path);
                            });
                          },
                        ),
                      ],
                    ),

                    SizedBox(height: 15.h),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const UploadingCaption(
                          uploadingCaption: "أرفع صور اخري للمنتج",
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
                              ? "ارفع صور اخري لمنتجك"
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

                    SizedBox(height: 10.h),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "سعر المنتج",
                          style: AppStyle.styleRegular14(context).copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        // Input field
                        CustomTextFormField(
                          hintText: "اكتب سعر المنتج",
                          prefixIcon: Padding(
                            padding: EdgeInsets.only(right: 12.w, left: 10.w),
                            child: Text(
                              "RS",
                              style: AppStyle.styleRegular14(context).copyWith(
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          suffixIcon: Padding(
                            padding: EdgeInsets.only(top: 12.h, left: 10.w),
                            child: Text(
                              "ريال سعودي",
                              style: AppStyle.styleRegular14(context).copyWith(
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 25.h),

                    const CountriesForShownProductPickerField(),
                    SizedBox(height: 25.h),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "وزن المنتج",
                          style: AppStyle.styleRegular14(context).copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        // Input field
                        const CustomTextFormField(
                          hintText: "وزن منتجك بالكيلوجرام",
                        ),
                      ],
                    ),

                    SizedBox(height: 25.h),

                    const ColorPickerField(),

                    SizedBox(height: 25.h),

                    const SizePickerField(),

                    SizedBox(height: 45.h),

                    CustomElevatedButtonWithoutGradient(
                      backgroundColor: AppColors.accentBlue,
                      verticalPadding: 16.h,
                      elevation: 0,
                      child: Text(
                        "اضافة المنتج",
                        style: AppStyle.styleRegular16(context).copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ),
        ],
      ),
    );
  }
}
