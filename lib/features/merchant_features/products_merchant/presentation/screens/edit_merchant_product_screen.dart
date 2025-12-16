import 'dart:developer';
import 'dart:io';
import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/upload_photo.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/uploading_caption.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/get_merchant_products_cubit/get_merchant_products_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/merchant_single_product_cubit/merchant_single_product_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/update_merchant_product_cubit/update_merchant_product_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/add_product_brands_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/add_product_sub_categories_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/color_picker_field.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/countries_for_shown_product_picker_field.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/edit_product_main_category_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/merchant_product_details_custom_sliver_appbar.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/size_picker_field.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

class EditMerchantProductScreen extends StatefulWidget {
  const EditMerchantProductScreen({super.key, required this.product});
  final MerchantSingleProductModel product;
  @override
  State<EditMerchantProductScreen> createState() =>
      _EditMerchantProductScreenState();
}

class _EditMerchantProductScreenState extends State<EditMerchantProductScreen> {
  File? productImage;

  File? anotherProductImage;

  late String? productMainImage;

  late List<String> anotherProductImages;
  List<File> editingProductImages = [];

  late String initialName;
  late String initialDescription;
  late String initialCategoryId;
  late String initialSubCategory;
  late String initialBrand;
  late double initialPrice;
  late double initialDiscountedPrice;
  late int initialQuantity;
  late double initialWeight;
  late String? initialMainImage;
  late List<String> initialGalleryImages;
  late List<String> initialCountryCodes;
  late List<ProductVariationModel> initialColorVariations;
  late List<ProductVariationModel> initialSizeVariations;

  bool _isFormValidAndChanged() {
    bool hasRequiredFields =
        productNameController.text.trim().isNotEmpty &&
        productDescriptionController.text.trim().isNotEmpty &&
        categoryController.text.trim().isNotEmpty &&
        productPriceController.text.trim().isNotEmpty &&
        productQuantityController.text.trim().isNotEmpty &&
        (productMainImage != null || productImage != null) &&
        (anotherProductImages.isNotEmpty || editingProductImages.isNotEmpty);

    if (!hasRequiredFields) {
      return false;
    }

    bool nameChanged = productNameController.text.trim() != initialName;

    bool descriptionChanged =
        productDescriptionController.text.trim() != initialDescription;

    bool categoryChanged = categoryController.text.trim() != initialCategoryId;

    bool subCategoryChanged =
        subCategoryController.text.trim() != initialSubCategory;

    bool brandChanged = brandController.text.trim() != initialBrand;

    bool priceChanged =
        (double.tryParse(productPriceController.text) ?? 0) != initialPrice;

    bool discountChanged =
        (double.tryParse(productDiscountController.text) ?? 0) !=
        initialDiscountedPrice;

    bool quantityChanged =
        (int.tryParse(productQuantityController.text) ?? 0) != initialQuantity;

    bool weightChanged =
        (double.tryParse(productWeightController.text) ?? 0) != initialWeight;

    bool mainImageChanged = productImage != null;

    bool galleryChanged =
        editingProductImages.isNotEmpty ||
        anotherProductImages.length != initialGalleryImages.length;

    bool countriesChanged = !_listEquals(
      selectedCountryCodes,
      initialCountryCodes,
    );

    bool colorVariationsChanged = !_variationsEquals(
      colorVariations,
      initialColorVariations,
    );

    bool sizeVariationsChanged = !_variationsEquals(
      sizeVariations,
      initialSizeVariations,
    );

    return nameChanged ||
        descriptionChanged ||
        categoryChanged ||
        subCategoryChanged ||
        brandChanged ||
        priceChanged ||
        discountChanged ||
        quantityChanged ||
        weightChanged ||
        mainImageChanged ||
        galleryChanged ||
        countriesChanged ||
        colorVariationsChanged ||
        sizeVariationsChanged;
  }

  bool _listEquals(List<String> list1, List<String> list2) {
    if (list1.length != list2.length) return false;
    for (int i = 0; i < list1.length; i++) {
      if (list1[i] != list2[i]) return false;
    }
    return true;
  }

  bool _variationsEquals(
    List<ProductVariationModel> list1,
    List<ProductVariationModel> list2,
  ) {
    if (list1.length != list2.length) return false;
    for (int i = 0; i < list1.length; i++) {
      if (list1[i].toJson().toString() != list2[i].toJson().toString()) {
        return false;
      }
    }
    return true;
  }

  final TextEditingController productNameController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController subCategoryController = TextEditingController();
  final TextEditingController brandController = TextEditingController();
  final TextEditingController productDescriptionController =
      TextEditingController();
  final TextEditingController productPriceController = TextEditingController();
  final TextEditingController productDiscountController =
      TextEditingController();
  final TextEditingController productQuantityController =
      TextEditingController();
  final TextEditingController productWeightController = TextEditingController();

  List<ProductVariationModel> colorVariations = [];
  List<ProductVariationModel> sizeVariations = [];
  List<String> selectedCountryCodes = [];

  List<File> _getAllImages() {
    List<File> allImages = [];

    if (anotherProductImage != null) {
      allImages.add(anotherProductImage!);
    }

    allImages.addAll(editingProductImages);

    return allImages;
  }

  @override
  void initState() {
    initialName = widget.product.name;
    initialDescription = widget.product.description;
    initialCategoryId = widget.product.categoryId;
    initialSubCategory = widget.product.subCategory ?? "";
    initialBrand = widget.product.brandId ?? "";
    initialPrice = double.tryParse(widget.product.price) ?? 0;
    initialDiscountedPrice =
        double.tryParse(widget.product.discountedPrice ?? "0") ?? 0;
    initialQuantity = widget.product.quantity;
    initialWeight = double.tryParse(widget.product.weightKg) ?? 0;
    initialMainImage = widget.product.mainImage;
    initialGalleryImages = List.from(widget.product.galleryImages);
    initialCountryCodes = List.from(widget.product.availableCountries);

    initialColorVariations = widget.product.variations
        .where((variation) => variation.type == 'color')
        .toList();

    initialSizeVariations = widget.product.variations
        .where((variation) => variation.type == 'size')
        .toList();
    productNameController.text = widget.product.name;
    categoryController.text = widget.product.categoryId;
    subCategoryController.text = widget.product.subCategory ?? "";
    brandController.text = widget.product.brandId ?? "";

    productDescriptionController.text = widget.product.description;
    productPriceController.text = widget.product.price.toString();
    productDiscountController.text = widget.product.discountedPrice.toString();
    productQuantityController.text = widget.product.quantity.toString();
    productWeightController.text = widget.product.weightKg.toString();
    productMainImage = widget.product.mainImage ?? "";
    anotherProductImages = widget.product.galleryImages;

    colorVariations = widget.product.variations
        .where((variation) => variation.type == 'color')
        .toList();
    sizeVariations = widget.product.variations
        .where((variation) => variation.type == 'size')
        .toList();

    selectedCountryCodes = widget.product.availableCountries;
    super.initState();
  }

  @override
  void dispose() {
    productNameController.dispose();
    categoryController.dispose();
    subCategoryController.dispose();
    brandController.dispose();
    productDescriptionController.dispose();
    productPriceController.dispose();
    productDiscountController.dispose();
    productQuantityController.dispose();
    productWeightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isButtonEnabled = _isFormValidAndChanged();
    log(isButtonEnabled.toString());
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
          MerchantProductDetailsCustomSliverAppBar(
            product: widget.product,
            // leading: SizedBox(),
            title: "تعديل المنتج",
          ),

          SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "تعديل بيانات منتجك",
                  style: AppStyle.styleBold24(context).copyWith(
                    color: AppColors.accentBlue,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          SliverToBoxAdapter(
            child: Form(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BuildFormLabeled(
                      onChanged: (value) {
                        setState(() {});
                      },
                      controller: productNameController,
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

                    EditProductMainCategoryWidget(
                      categoryController: categoryController,
                    ),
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
                          uploadingCaption: " الصورة الرئيسية للمنتج",
                        ),
                        SizedBox(height: 8.h),
                        productMainImage != null
                            ? Padding(
                                padding: EdgeInsets.only(bottom: 10.h),
                                child: Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12.r),
                                      child: CustomCachedNetworkImage(
                                        height: 300.h,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        imageUrl: productMainImage ?? "",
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
                                              productMainImage = null;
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
                              )
                            : UploadScreen(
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
                      children: [
                        const UploadingCaption(
                          uploadingCaption: " صور اخري للمنتج",
                        ),
                        SizedBox(height: 8.h),
                        if (anotherProductImages.isNotEmpty &&
                            anotherProductImages != [])
                          ...anotherProductImages.map((entry) {
                            return Padding(
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12.r),
                                    child: CustomCachedNetworkImage(
                                      height: 300.h,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                      imageUrl: entry,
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
                                            anotherProductImages.removeAt(
                                              anotherProductImages.indexOf(
                                                entry,
                                              ),
                                            );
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

                        ...editingProductImages.asMap().entries.map((entry) {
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
                                          editingProductImages.removeAt(index);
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
                                editingProductImages.add(image);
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
                          controller: productPriceController,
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
                          onChanged: (value) {
                            setState(() {});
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
                          style: AppStyle.styleRegular14(context).copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        // Input field
                        CustomTextFormField(
                          controller: productDiscountController,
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
                      controller: productQuantityController,
                      onChanged: (value) {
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
                        CustomTextFormField(
                          onChanged: (value) {
                            setState(() {});
                          },
                          controller: productWeightController,
                          hintText: "وزن منتجك بالكيلوجرام",
                        ),
                      ],
                    ),

                    SizedBox(height: 25.h),

                    CountriesForShownProductPickerField(
                      label: " الدول التي تريد أن يظهر المنتج بها",
                      initialCountryCodes: selectedCountryCodes,
                      onCountriesChanged: (countryCodes) {
                        setState(() {
                          selectedCountryCodes = countryCodes;
                        });
                      },
                    ),

                    SizedBox(height: 25.h),

                    ColorPickerField(
                      initialVariations: colorVariations,
                      basePrice:
                          (double.tryParse(productDiscountController.text)) ??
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
                          (double.tryParse(productDiscountController.text)) ??
                          double.tryParse(productPriceController.text),
                      onVariationsChanged: (variations) {
                        setState(() {
                          sizeVariations = variations;
                        });
                      },
                    ),
                    SizedBox(height: 45.h),

                    BlocConsumer<
                      UpdateMerchantProductCubit,
                      UpdateMerchantProductState
                    >(
                      listener: (context, state) {
                        if (state is UpdateMerchantProductFailure) {
                          Fluttertoast.showToast(
                            backgroundColor: Colors.red,
                            textColor: AppColors.white,
                            fontSize: 16.sp,
                            gravity: ToastGravity.TOP,
                            toastLength: Toast.LENGTH_LONG,
                            msg: state.error.message,
                          );
                        }

                        if (state is UpdateMerchantProductSuccess) {
                          Fluttertoast.showToast(
                            backgroundColor: Colors.green,
                            textColor: AppColors.white,
                            fontSize: 16.sp,
                            gravity: ToastGravity.TOP,
                            toastLength: Toast.LENGTH_LONG,
                            msg: "تم تحديث المنتج بنجاح",
                          );

                          context
                              .read<MerchantSingleProductCubit>()
                              .fetchSingleMerchantProduct(
                                productId: widget.product.id,
                              );
                          context
                              .read<GetMerchantProductsCubit>()
                              .getMerchantProducts();
                        }
                      },
                      builder: (context, state) {
                        return CustomElevatedButtonWithoutGradient(
                          backgroundColor: !isButtonEnabled
                              ? Colors.grey
                              : AppColors.accentBlue,
                          verticalPadding: 16.h,
                          elevation: 0,
                          onPressed: !isButtonEnabled
                              ? () {}
                              : state is UpdateMerchantProductLoading
                              ? () {}
                              : () async {
                                  final galleryImages =
                                      editingProductImages == []
                                      ? anotherProductImages
                                      : await Future.wait(
                                          _getAllImages().map(
                                            (image) async =>
                                                await MultipartFile.fromFile(
                                                  image.path,
                                                  filename: image.path
                                                      .split('/')
                                                      .last,
                                                ),
                                          ),
                                        );

                                  final mainImage = productImage == null
                                      ? productMainImage
                                      : await MultipartFile.fromFile(
                                          productImage!.path,
                                          filename: productImage!.path
                                              .split('/')
                                              .last,
                                        );
                                  final formData = FormData.fromMap({
                                    "name": productNameController.text,
                                    "description":
                                        productDescriptionController.text,
                                    "categoryId": categoryController.text,
                                    "subCategoryId": subCategoryController.text,
                                    "brandId": brandController.text,
                                    "price":
                                        double.tryParse(
                                          productPriceController.text,
                                        ) ??
                                        0,

                                    "discountedPrice":
                                        double.tryParse(
                                          productDiscountController.text,
                                        ) ??
                                        0,
                                    "quantity":
                                        int.tryParse(
                                          productQuantityController.text,
                                        ) ??
                                        0,
                                    "weight_kg":
                                        double.tryParse(
                                          productWeightController.text,
                                        ) ??
                                        0,
                                    "availableCountries": selectedCountryCodes,
                                    "variations":
                                        [...colorVariations, ...sizeVariations]
                                            .map(
                                              (variation) => variation.toJson(),
                                            )
                                            .toList(),

                                    "mainImage": mainImage,
                                    "gallery": galleryImages,
                                  });

                                  if (context.mounted) {
                                    context
                                        .read<UpdateMerchantProductCubit>()
                                        .updateMerchantProduct(
                                          updatedData: formData,
                                          productId: widget.product.id,
                                        );
                                  }
                                },
                          child: state is UpdateMerchantProductLoading
                              ? SizedBox(
                                  width: 20.w,
                                  height: 20.h,
                                  child: const CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                                )
                              : Text(
                                  "حفظ المنتج",
                                  style: AppStyle.styleRegular16(context)
                                      .copyWith(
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
