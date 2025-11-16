import 'dart:convert'; 
import 'dart:developer';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/cart/data/models/shipping_address_model/shipping_address_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/config/widgets/get_countries_and_cities_and_states_for_shipping.dart';
import 'package:ardualmuearid/config/widgets/phone_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';


class ShippingAddressScreen extends StatefulWidget {
  const ShippingAddressScreen({super.key});

  @override
  State<ShippingAddressScreen> createState() => _ShippingAddressScreenState();
}



class _ShippingAddressScreenState extends State<ShippingAddressScreen> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController address1Controller = TextEditingController();
  final TextEditingController address2Controller = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController postcodeController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  static const String _shippingAddressKey = 'shipping_address_data';

  bool loading = false;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadAndAskToUseSavedData();
    });
  }

  Future<void> _loadAndAskToUseSavedData() async {
    try {
      final String? savedDataJson = await sl<SecureCacheHelper>().getData(
        key: _shippingAddressKey,
      );

      if (savedDataJson != null && savedDataJson.isNotEmpty) {
        final savedAddress = ShippingAddress.fromJson(
          jsonDecode(savedDataJson),
        );

        if (mounted) {
          await _showUseSavedDataDialog(savedAddress);
        }
      }
    } catch (e) {
      if (kDebugMode) {
        log('Error loading and asking to use saved data: $e');
      }
    }
  }

  /// دالة لعرض Dialog
  Future<void> _showUseSavedDataDialog(ShippingAddress savedAddress) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          title:  Center(
            child: Text('بيانات محفوظة',
                style: AppStyle.styleRegular14(context).copyWith(
                  color: const Color(0xFF3F3D56),
                    fontFamily: "Almarai",
                ),
             textAlign: TextAlign.center),
          ),
          content:  SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(
                  'وجدنا بيانات شحن محفوظة. هل ترغب في استخدامها؟',
                  style: AppStyle.styleRegular14(context).copyWith(
                    color: const Color(0xFF3F3D56),
                    fontWeight: FontWeight.w500,
                    fontFamily: "Almarai",
                  ),
                  textAlign: TextAlign.right,
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('لا', style: AppStyle.styleRegular14(context).copyWith(
                color: const Color(0xFF3F3D56),
                  fontFamily: "Almarai",
              ),),
              onPressed: () {
                GoRouter.of(context).pop();
              },
            ),
            TextButton(
              child:  Text('نعم، استخدمها', style: AppStyle.styleRegular14(context).copyWith(
                color: const Color(0xFF3F3D56),
                  fontFamily: "Almarai",
              ),),
              onPressed: () {
                _populateControllers(savedAddress);
                GoRouter.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _populateControllers(ShippingAddress address) {
    fullNameController.text = address.fullName;
    emailController.text = address.email;
    _phoneNumberController.text = address.phoneNumber;
    address1Controller.text = address.address1;
    address2Controller.text = address.address2;
    cityController.text = address.city;
    stateController.text = address.state;
    postcodeController.text = address.postcode;
    countryController.text = address.country;
  }

  // void _clearAllControllers() {
  //   fullNameController.clear();
  //   emailController.clear();
  //   _phoneNumberController.clear();
  //   address1Controller.clear();
  //   address2Controller.clear();
  //   cityController.clear();
  //   stateController.clear();
  //   postcodeController.clear();
  //   countryController.clear();
  // }

  Future<void> _saveShippingData() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      loading = true;
    });

    final newAddress = ShippingAddress(
      fullName: fullNameController.text,
      email: emailController.text,
      phoneNumber: _phoneNumberController.text,
      address1: address1Controller.text,
      address2: address2Controller.text,
      city: cityController.text,
      state: stateController.text,
      postcode: postcodeController.text,
      country: countryController.text,
    );

    final String dataToSave = jsonEncode(newAddress.toJson());

    await sl<SecureCacheHelper>().saveData(
      key: _shippingAddressKey,
      value: dataToSave,
    );
    if (mounted) {
      Fluttertoast.showToast(
        backgroundColor: Colors.blue,
        textColor: Colors.white,
        gravity: ToastGravity.TOP,

        msg: 'تم حفظ البيانات بنجاح',
      );
      setState(() {
        loading = false;
      });
      GoRouter.of(context).pop(true);
    }
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    _phoneNumberController.dispose();
    stateController.dispose();
    address1Controller.dispose();
    address2Controller.dispose();
    cityController.dispose();
    postcodeController.dispose();
    countryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "عنوان التوصيل",
              style: AppStyle.styleRegular16(context).copyWith(
                fontFamily: "Almarai",
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
            ),
           
            leading: const SizedBox(),
            actions: [
              GestureDetector(
                onTap: () {
                  GoRouter.of(context).pop(context);
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Icon(
                    Icons.arrow_forward,
                    color: const Color(0xFF292D32),
                    size: 24.sp,
                  ),
                ),
              ),
            ],
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "أدخل عنوان التوصيل",
                    style: AppStyle.styleBold20(
                      context,
                    ).copyWith(color: Colors.black, fontFamily: "Almarai"),
                  ),

                  SizedBox(height: 10.h),

                  Text(
                    "أدخل بياناتك بدقة لضمان توصيل الطلب في الوقت المحدد.",
                    style: AppStyle.styleRegular14(
                      context,
                    ).copyWith(color: Colors.black, fontFamily: "Almarai"),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 40.h)),

          SliverToBoxAdapter(
            child: Form(
              key: _formKey,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Email Field
                    BuildFormLabeled(
                      controller: fullNameController,
                      label: "الاسم كامل",
                      hintText: "ادخل الاسم كامل",
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "ادخل الاسم ";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 25.h),

                    BuildFormLabeled(
                      controller: emailController,
                      label: "البريد الالكتروني",
                      hintText: "ادخل البريد الالكتروني",
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "ادخل البريد الالكتروني";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 25.h),

                    PhoneFormField(
                      phoneController: _phoneNumberController,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "ادخل رقم الجوال";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 25.h),

                    BuildFormLabeled(
                      controller: postcodeController,
                      label: "الرمز البريدي",
                      hintText: "ادخل الرمز البريدي",
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "ادخل الرمز البريدي";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 25.h),

                    BuildFormLabeled(
                      controller: address1Controller,
                      label: "العنوان الاول",
                      hintText: "ادخل العنوان الاول",
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "ادخل العنوان الاول";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 25.h),

                    BuildFormLabeled(
                      controller: address2Controller,
                      label: "العنوان الثاني",
                      hintText: "ادخل  العنوان الثاني",
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "ادخل  العنوان الثاني";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 25.h),

                    GetCountriesAndCitiesAndStatesForShipping(
                      countryController: countryController,
                      cityController: cityController,
                      stateController: stateController,
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          // --- تغيير بسيط هنا ---
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: CustomElevatedButtonWithoutGradient(
                elevation: 0,
                backgroundColor: AppColors.accentBlue,
                verticalPadding: 15.h,
                onPressed: _saveShippingData, 
                child: loading ? SizedBox(
                  height: 20.h,
                  width: 20.w,
                  child: const CircularProgressIndicator(color: Colors.white)) : Text(
                  "حفظ",
                  style: AppStyle.styleBold16(
                    context,
                  ).copyWith(color: Colors.white, fontFamily: "Almarai"),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ),
        ],
      ),
    );
  }
}
