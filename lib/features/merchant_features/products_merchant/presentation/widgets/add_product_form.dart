import 'dart:developer';
import 'dart:io';

import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/upload_photo.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/uploading_caption.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/create_merchant_product_cubit/create_merchant_product_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/get_merchant_products_cubit/get_merchant_products_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/add_product_brands_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/add_product_category_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/add_product_sub_categories_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/color_picker_field.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/countries_for_shown_product_picker_field.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/size_picker_field.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class AddProductForm extends StatefulWidget {
  const AddProductForm({super.key});

  @override
  State<AddProductForm> createState() => _AddProductFormState();
}

class _AddProductFormState extends State<AddProductForm> {
  File? productImage;

  File? anotherProductImage;
  List<File> anotherProductImages = [];

  final formKey = GlobalKey<FormState>();
  final TextEditingController productNameController = TextEditingController();
  final TextEditingController productDescriptionController =
      TextEditingController();

  final TextEditingController categoryController = TextEditingController();
  final TextEditingController subCategoryController = TextEditingController();
  final TextEditingController brandController = TextEditingController();
  final TextEditingController productPriceController = TextEditingController();
  final TextEditingController discountPriceController = TextEditingController();
  final TextEditingController productWeightController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  List<ProductVariationModel> colorVariations = [];
  List<ProductVariationModel> sizeVariations = [];
  List<String> selectedCountryCodes = [];

  List<File> _getAllImages() {
    List<File> allImages = [];

    // if (productImage != null) {
    //   allImages.add(productImage!);
    // }

    allImages.addAll(anotherProductImages);

    return allImages;
  }

  bool _isFormValid() {
    bool hasRequiredFields =
        productNameController.text.isNotEmpty &&
        productDescriptionController.text.isNotEmpty &&
        categoryController.text.isNotEmpty &&
        productPriceController.text.isNotEmpty &&
        quantityController.text.isNotEmpty &&
        productImage != null &&
        anotherProductImages.isNotEmpty;

    return hasRequiredFields;
  }

  @override
  void dispose() {
    productNameController.dispose();
    productDescriptionController.dispose();
    categoryController.dispose();
    subCategoryController.dispose();
    brandController.dispose();
    productPriceController.dispose();
    quantityController.dispose();
    discountPriceController.dispose();

    productWeightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isButtonEnabled = _isFormValid();
    log("isButtonEnabled: $isButtonEnabled");
    return Form(
      key: formKey,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BuildFormLabeled(
              controller: productNameController,
              onChanged: (value) {
                setState(() {});
              },
              label: "اسم المنتج ",
              hintText: "ادخل اسم المنتج ",
              validator: (value) {
                if (value!.isEmpty) {
                  return "من فضلك ادخل اسم المنتج";
                }
                return null;
              },
            ),

            SizedBox(height: 25.h),

            AddProductCategoryWidget(categoryController: categoryController),
            SizedBox(height: 25.h),

            AddProductSubCategoriesWidget(
              subCategoryController: subCategoryController,
            ),
            SizedBox(height: 25.h),

            AddProductBrandsWidget(brandController: brandController),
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
                  onChanged: (value) {
                    setState(() {});
                  },
                  controller: productDescriptionController,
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
                        log('Total images: ${anotherProductImages.length}');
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
                Row(
                  children: [
                    Text(
                      "سعر المنتج",
                      style: AppStyle.styleRegular14(context).copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(width: 5.w),
                    Text(
                      "*",
                      style: AppStyle.styleRegular14(context).copyWith(
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                // Input field
                CustomTextFormField(
                  controller: productPriceController,
                  hintText: "اكتب سعر المنتج",
                  onChanged: (_) {
                    setState(() {});
                  },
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
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "من فضلك ادخل سعر المنتج";
                    }
                    return null;
                  },
                ),
              ],
            ),

            SizedBox(height: 25.h),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "سعر الخصم للمنتج",
                  style: AppStyle.styleRegular14(
                    context,
                  ).copyWith(color: Colors.black, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 8.h),
                // Input field
                CustomTextFormField(
                  controller: discountPriceController,
                  hintText: "اكتب سعر الخصم",
                  onChanged: (_) {
                    setState(() {});
                  },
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
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "من فضلك ادخل سعر المنتج";
                    }
                    return null;
                  },
                ),
              ],
            ),

            SizedBox(height: 25.h),

            BuildFormLabeled(
              controller: quantityController,
              onChanged: (_) {
                setState(() {});
              },
              label: "كمية المنتج ",
              hintText: "ادخل  كمية المنتج ",
              validator: (value) {
                if (value!.isEmpty) {
                  return "من فضلك ادخل كمية المنتج";
                }
                return null;
              },
            ),

            SizedBox(height: 25.h),

            CountriesForShownProductPickerField(
              initialCountryCodes: selectedCountryCodes,
              onCountriesChanged: (countryCodes) {
                setState(() {
                  selectedCountryCodes = countryCodes;
                });
                log('Selected Country Codes: $countryCodes');
              },
            ),
            SizedBox(height: 25.h),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "وزن المنتج",
                  style: AppStyle.styleRegular14(
                    context,
                  ).copyWith(color: Colors.black, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 8.h),
                // Input field
                CustomTextFormField(
                  onChanged: (_) {
                    setState(() {});
                  },
                  controller: productWeightController,
                  hintText: "وزن منتجك بالكيلوجرام",
                ),
              ],
            ),

            SizedBox(height: 25.h),

            ColorPickerField(
              initialVariations: colorVariations,
              basePrice:
                  (double.tryParse(discountPriceController.text)) ??
                  double.tryParse(productPriceController.text),
              onVariationsChanged: (variations) {
                setState(() {
                  colorVariations = variations;
                });
              },
            ),

            SizedBox(height: 25.h),

            SizePickerField(
              initialVariations: sizeVariations,
              basePrice:
                  (double.tryParse(discountPriceController.text)) ??
                  double.tryParse(productPriceController.text),
              onVariationsChanged: (variations) {
                setState(() {
                  sizeVariations = variations;
                });
              },
            ),

            SizedBox(height: 45.h),

            BlocConsumer<
              CreateMerchantProductCubit,
              CreateMerchantProductState
            >(
              listener: (context, state) {
                if (state is CreateMerchantProductSuccess) {
                  GoRouter.of(context).pop();
                  context
                      .read<GetMerchantProductsCubit>()
                      .getMerchantProducts();
                  Fluttertoast.showToast(
                    gravity: ToastGravity.TOP,
                    backgroundColor: Colors.green,
                    textColor: AppColors.white,
                    fontSize: 16.sp,
                    msg: "تم اضافة المنتج بنجاح",
                  );
                }
                if (state is CreateMerchantProductFailure) {
                  Fluttertoast.showToast(
                    gravity: ToastGravity.TOP,
                    toastLength: Toast.LENGTH_LONG,
                    backgroundColor: Colors.red,
                    textColor: Colors.white,
                    fontSize: 16.sp,
                    msg: state.error.message,
                  );
                }
              },
              builder: (context, state) {
                return CustomElevatedButtonWithoutGradient(
                  backgroundColor: !isButtonEnabled
                      ? Colors.grey
                      : AppColors.accentBlue,
                  verticalPadding: 16.h,
                  elevation: 0,
                  onPressed: state is CreateMerchantProductLoading
                      ? () {}
                      : !isButtonEnabled
                      ? () {}
                      : () async {
                          final allVariations = [
                            ...colorVariations,
                            ...sizeVariations,
                          ];
                          if (_getAllImages().isEmpty) {
                            Fluttertoast.showToast(
                              gravity: ToastGravity.TOP,
                              backgroundColor: Colors.red,
                              textColor: AppColors.white,
                              fontSize: 16.sp,
                              msg: "يرجى إضافة صور للمنتج",
                            );
                            return;
                          }

                          if (productImage == null) {
                            Fluttertoast.showToast(
                              gravity: ToastGravity.TOP,
                              backgroundColor: Colors.red,
                              textColor: AppColors.white,
                              fontSize: 16.sp,
                              msg: "يرجى إضافة صور للمنتج",
                            );
                            return;
                          }

                          final images = await Future.wait(
                            _getAllImages().map(
                              (image) async => await MultipartFile.fromFile(
                                image.path,
                                filename: image.path.split('/').last,
                              ),
                            ),
                          );

                          final mainImage = await MultipartFile.fromFile(
                            productImage!.path,
                            filename: productImage!.path.split('/').last,
                          );
                          // for (var country in selectedCountryCodes) {
                          //   formData.fields.add(
                          //     MapEntry("availableCountries[]", country),
                          //   );
                          // }

                          final formData = FormData.fromMap({
                            "name": productNameController.text,
                            "description": productDescriptionController.text,
                            "price":
                                double.tryParse(productPriceController.text) ??
                                productPriceController.text,
                            if (discountPriceController.text.isNotEmpty)
                              "discountedPrice":
                                  double.tryParse(
                                    discountPriceController.text,
                                  ) ??
                                  discountPriceController.text,
                            "quantity": quantityController.text,
                            "countryAvailabilityType": "SPECIFIC", 
                            "availableCountries[]": selectedCountryCodes,
                            "categoryId": categoryController.text,
                            if (subCategoryController.text.isNotEmpty)
                              "subCategoryId": subCategoryController.text,
                            if (brandController.text.isNotEmpty)
                              "brandId": brandController.text,
                            if (productWeightController.text.isNotEmpty)
                              "weight_kg": productWeightController.text,
                            
                            if (colorVariations.isNotEmpty ||
                                sizeVariations.isNotEmpty)
                              "variations": allVariations
                                  .map((variation) => variation.toJson())
                                  .toList(),
                            "mainImage": mainImage,
                            "gallery": images,
                          });
                          if (context.mounted) {
                            context
                                .read<CreateMerchantProductCubit>()
                                .createMerchantProduct(productData: formData);
                          }
                        },
                  child: state is CreateMerchantProductLoading
                      ? SizedBox(
                          height: 20.h,
                          width: 20.w,
                          child: const CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          "اضافة المنتج",
                          style: AppStyle.styleRegular16(context).copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
