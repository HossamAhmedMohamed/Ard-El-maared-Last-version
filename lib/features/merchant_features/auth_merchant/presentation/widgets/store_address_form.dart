import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/map_picker.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/core/utils/location_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StoreAddressForm extends StatefulWidget {
  const StoreAddressForm({super.key, this.label, this.hintText});

  final String? label;
  final String? hintText;
  @override
  State<StoreAddressForm> createState() => _StoreAddressFormState();
}

class _StoreAddressFormState extends State<StoreAddressForm> {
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
  Widget build(BuildContext context) {
    return Column(
      children: [
        BuildFormLabeled(
          label: widget.label ?? "عنوان المتجر",
          hintText: widget.hintText ?? "ادخل عنوان المتجر",
          controller: _addressController,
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
    );
  }
}
