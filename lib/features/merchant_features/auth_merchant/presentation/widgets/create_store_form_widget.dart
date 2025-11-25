import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/config/widgets/map_picker.dart';
import 'package:ardualmuearid/config/widgets/phone_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/core/utils/location_service.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/logic/cubit/create_store_cubit/create_store_cubit.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class CreateStoreForm extends StatefulWidget {
  const CreateStoreForm({super.key});

  @override
  State<CreateStoreForm> createState() => _CreateStoreFormState();
}

class _CreateStoreFormState extends State<CreateStoreForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController storeNameController = TextEditingController();
  final TextEditingController storeServiceController = TextEditingController();
  final TextEditingController storePhoneController = TextEditingController();
  final TextEditingController storeDescriptionController =
      TextEditingController();

  final TextEditingController _addressController = TextEditingController();
  double? selectedLat;
  double? selectedLng;

  Future<void> _openMapPicker() async {
    bool allowed = await LocationService.checkLocationPermission(context);
    if (!allowed) return;
    if (!mounted) {
      return;
    }
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => MapLocationPicker(
        onLocationSelected: (address, lat, lng) {
          setState(() {
            _addressController.text = address;
            selectedLat = lat;
            selectedLng = lng;
          });
        },
      ),
    );
  }

  @override
  void dispose() {
    storeNameController.dispose();
    storeServiceController.dispose();
    storePhoneController.dispose();
    storeDescriptionController.dispose();
    _addressController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Email Field
          BuildFormLabeled(
            controller: storeNameController,
            label: "اسم المتجر",
            hintText: "ادخل اسم المتجر",
            validator: (value) {
              if (value!.isEmpty) {
                return "ادخل اسم المتجر";
              }
              return null;
            },
          ),
          SizedBox(height: 25.h),

          BuildFormLabeled(
            controller: storeServiceController,
            label: "الخدمة التي يقدمها المتجر",
            hintText: "ادخل الخدمة ",
            validator: (value) {
              if (value!.isEmpty) {
                return "ادخل الخدمة التي يقدمها المتجر";
              }
              return null;
            },
          ),
          SizedBox(height: 25.h),

          PhoneFormField(
            text: "رقم تواصل للمتجر",
            phoneController: storePhoneController,
            validator: (value) {
              if (value!.isEmpty) {
                return "ادخل رقم التواصل";
              }
              return null;
            },
          ),
          SizedBox(height: 25.h),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    "نبذة عن المتجر",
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
                hintText: "نص تجريبي",
                maxLines: 7,
                maxLength: null,
                controller: storeDescriptionController,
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
              BuildFormLabeled(
                label: "عنوان المتجر",
                hintText: "ادخل عنوان المتجر",
                controller: _addressController,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "ادخل عنوان المتجر";
                  }
                  return null;
                },
              ),

              SizedBox(height: 10.h),

              InkWell(
                onTap: _openMapPicker,
                child: Row(
                  children: [
                    Icon(Icons.place, color: AppColors.accentBlue, size: 22.sp),
                    SizedBox(width: 5.w),
                    Text(
                      "تحديد علي الخريطة",
                      style: AppStyle.styleRegular16(
                        context,
                      ).copyWith(color: AppColors.accentBlue),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 45.h),

          BlocConsumer<CreateStoreCubit, CreateStoreState>(
            listener: (context, state) {
              if (state is CreateStoreSuccess) {
                GoRouter.of(
                  context,
                ).go(AppRouter.pendingMerchantRegisterScreen);
              }
              if (state is CreateStoreError) {
                Fluttertoast.showToast(
                  gravity: ToastGravity.TOP,
                  backgroundColor: Colors.red,
                  toastLength: Toast.LENGTH_LONG,
                  textColor: AppColors.white,
                  msg: state.error.message,
                );
              }
            },
            builder: (context, state) {
              final merchantId = context.read<CreateStoreCubit>().merchantId;
              return CustomElevatedButton(
                verticalPadding: 12.h,
                gradient: const LinearGradient(
                  colors: [AppColors.accentBlue, AppColors.accentBlue],
                ),
                onPressed: state is CreateStoreLoading
                    ? () {}
                    : () {
                        if (!_formKey.currentState!.validate()) {
                          return;
                        }
                        context.read<CreateStoreCubit>().createStore({
                          "merchantId": merchantId,
                          "name": storeNameController.text,
                          "serviceType": storeServiceController.text,
                          "contactPhone": storePhoneController.text,
                          "about": storeDescriptionController.text,
                          "addressText": _addressController.text,
                          "addressGeo": {
                            "lat": selectedLat,
                            "lng": selectedLng,
                          },
                        });
                      },
                child: state is CreateStoreLoading
                    ? SizedBox(
                        height: 20.h,
                        width: 20.w,
                        child: const CircularProgressIndicator(
                          color: AppColors.white,
                        ),
                      )
                    : Row(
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
              );
            },
          ),

          // SizedBox(height: 25.h),

          // CustomElevatedButton(
          //   verticalPadding: 12.h,
          //   gradient: const LinearGradient(
          //     colors: [Color(0xFFE3E3E3), Color(0xFFE3E3E3)],
          //   ),
          //   child: Row(
          //     children: [
          //       Text(
          //         "الخطوة السابقة",
          //         style: AppStyle.styleSemiBold20(
          //           context,
          //         ).copyWith(color: const Color(0xFF6C6C89)),
          //       ),
          //       SizedBox(width: 10.w),
          //       Icon(
          //         color: const Color(0xFF6C6C89),
          //         Icons.arrow_back_ios,
          //         size: 20.sp,
          //       ),
          //     ],
          //   ),
          //   onPressed: () {
          //     GoRouter.of(context).pop();
          //   },
          // ),

          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
