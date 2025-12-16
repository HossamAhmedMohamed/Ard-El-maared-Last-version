

import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ColorPickerField extends StatefulWidget {
  final List<ProductVariationModel> initialVariations;
  final Function(List<ProductVariationModel>) onVariationsChanged;
  final double? basePrice;

  const ColorPickerField({
    super.key,
    this.initialVariations = const [],
    required this.onVariationsChanged,
    this.basePrice,
  });

  @override
  State<ColorPickerField> createState() => _ColorPickerFieldState();
}

class _ColorPickerFieldState extends State<ColorPickerField> {
  final Map<String, String> availableColors = {
    'أحمر': '#FF0000',
    'أزرق': '#0000FF',
    'أخضر': '#00FF00',
    'أصفر': '#FFFF00',
    'برتقالي': '#FFA500',
    'بنفسجي': '#800080',
    'وردي': '#FFC0CB',
    'بني': '#A52A2A',
    'رمادي': '#808080',
    'أسود': '#000000',
    'أبيض': '#FFFFFF',
    'سماوي': '#87CEEB',
    'كحلي': '#000080',
    'ذهبي': '#FFD700',
    'فضي': '#C0C0C0',
  };

  List<ProductVariationModel> variations = [];

  @override
  void initState() {
    super.initState();
    variations = List.from(widget.initialVariations);
  }

  Color hexToColor(String? colorCode) {
      if (colorCode == null || colorCode.isEmpty) {
      return Colors.grey;
    }
    final hexCode = colorCode.replaceAll('#', '');
    return Color(int.parse('FF$hexCode', radix: 16));
  }

  void _addColorVariation(String colorName, String colorCode) {
    setState(() {
      variations.add(
        ProductVariationModel(
          type: 'color',
          value: colorName,
          colorCode: colorCode,
          price:  widget.basePrice.toString() ,
          quantity: 0,
        ),
      );
      widget.onVariationsChanged(variations);
    });
  }

  void _removeColorVariation(int index) {
    setState(() {
      variations.removeAt(index);
      widget.onVariationsChanged(variations);
    });
  }

  void _updateVariation(int index, ProductVariationModel updatedVariation) {
    setState(() {
      variations[index] = updatedVariation;
      widget.onVariationsChanged(variations);
    });
  }

  void _showColorDetailsBottomSheet(ProductVariationModel variation, int index) {
    final priceController = TextEditingController(
      text: widget.basePrice == null ? "0" : widget.basePrice.toString(),
    );
    final quantityController = TextEditingController(
      text: variation.quantity.toString(),
    );
    // final skuController = TextEditingController(
    //   text: variation.sku ?? '',
    // );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.r),
              topRight: Radius.circular(20.r),
            ),
          ),
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    width: 40.w,
                    height: 40.h,
                    decoration: BoxDecoration(
                      color: hexToColor(variation.colorCode ?? ""),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey.shade300, width: 2),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'تفاصيل اللون',
                          style: AppStyle.styleRegular14(context).copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 16.sp,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          variation.value,
                          style: AppStyle.styleRegular14(
                            context,
                          ).copyWith(color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close, size: 24.sp),
                  ),
                ],
              ),
              SizedBox(height: 24.h),

              // Price Field
              _buildInputField(
                label: 'السعر',
                controller: priceController,
                hint: 'أدخل السعر',
                prefix: 'ر.س',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              SizedBox(height: 16.h),

              // Quantity Field
              _buildInputField(
                label: 'الكمية المتوفرة',
                controller: quantityController,
                hint: 'أدخل الكمية',
                suffix: 'قطعة',
                keyboardType: TextInputType.number,
              ),

              SizedBox(height: 24.h),

              // Save Button
              SizedBox(
                width: double.infinity,
                height: 48.h,
                child: ElevatedButton(
                  onPressed: () {
                    final price = double.tryParse(priceController.text) ?? 0;
                    final quantity = int.tryParse(quantityController.text) ?? 0;

                    if (price <= 0 || quantity <= 0) {
                      Fluttertoast.showToast(
                        gravity: ToastGravity.TOP,
                        backgroundColor: Colors.red,
                        textColor: Colors.white,
                        fontSize: 16.sp,
                        msg: 'يرجى إدخال سعر وكمية صالحين للون ',
                      );
                      return;
                    }

                    _updateVariation(
                      index,
                      variation.copyWith(price: price.toString(), quantity: quantity),
                    );

                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    'حفظ التعديلات',
                    style: AppStyle.styleRegular14(context).copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required String hint,
    String? prefix,
    String? suffix,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppStyle.styleRegular14(
            context,
          ).copyWith(fontWeight: FontWeight.w500, color: Colors.black),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          inputFormatters: keyboardType == TextInputType.number
              ? [FilteringTextInputFormatter.digitsOnly]
              : null,
          decoration: InputDecoration(
            hintText: hint,
            prefixText: prefix != null ? '$prefix ' : null,
            suffixText: suffix != null ? ' $suffix' : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFD1D1DB)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFD1D1DB)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(
                color: AppColors.accentBlue,
                width: 2,
              ),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 12.h,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Text(
          "تحديد الألوان المتوفرة للمنتج",
          style: AppStyle.styleRegular14(
            context,
          ).copyWith(fontWeight: FontWeight.w500, color: Colors.black),
        ),
        SizedBox(height: 8.h),

        // Color Selector
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFD1D1DB), width: 1.w),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: PopupMenuButton<MapEntry<String, String>>(
            child: Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: [
                      if (variations.isEmpty)
                        Text(
                          'اختر لون',
                          style: AppStyle.styleRegular14(
                            context,
                          ).copyWith(color: Colors.grey.shade600),
                        )
                      else
                        ...variations.asMap().entries.map((entry) {
                          final index = entry.key;
                          final variation = entry.value;
                          final isComplete =
                            (double.tryParse(variation.price) ?? 0 ) > 0 && variation.quantity > 0;

                          return GestureDetector(
                            onTap: () =>
                                _showColorDetailsBottomSheet(variation, index),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.w,
                                vertical: 6.h,
                              ),
                              decoration: BoxDecoration(
                                color: isComplete
                                    ? const Color(0xFFDEEBFF)
                                    : Colors.orange.shade50,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(
                                  color: isComplete
                                      ? AppColors.accentBlue.withAlpha(30)
                                      : Colors.orange.shade300,
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 16.w,
                                    height: 16.h,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: hexToColor(variation.colorCode ?? ""),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 6.w),
                                  Text(
                                    variation.value,
                                    style: AppStyle.styleRegular14(context)
                                        .copyWith(
                                          color: const Color(0xFF3F3F50),
                                          fontSize: 13.sp,
                                        ),
                                  ),
                                  if (!isComplete) ...[
                                    SizedBox(width: 4.w),
                                    Icon(
                                      Icons.warning_rounded,
                                      size: 14.sp,
                                      color: Colors.orange.shade700,
                                    ),
                                  ],
                                  SizedBox(width: 6.w),
                                  GestureDetector(
                                    onTap: () => _removeColorVariation(index),
                                    child: Icon(
                                      Icons.close,
                                      size: 16.sp,
                                      color: const Color(0xFF8A8AA3),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                    ],
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.black,
                  size: 20.sp,
                ),
              ],
            ),
            itemBuilder: (context) {
              return availableColors.entries.map((entry) {
                bool isSelected = variations.any((v) => v.value == entry.key);
                return PopupMenuItem<MapEntry<String, String>>(
                  enabled: !isSelected,
                  value: entry,
                  child: Opacity(
                    opacity: isSelected ? 0.5 : 1.0,
                    child: Row(
                      children: [
                        Container(
                          width: 24.w,
                          height: 24.h,
                          decoration: BoxDecoration(
                            color: hexToColor(entry.value),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.grey.shade300,
                              width: 2,
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Text(
                            entry.key,
                            style: AppStyle.styleRegular13(
                              context,
                            ).copyWith(color: Colors.black),
                          ),
                        ),
                        if (isSelected)
                          Icon(
                            Icons.check_circle,
                            color: AppColors.accentBlue,
                            size: 20.sp,
                          ),
                      ],
                    ),
                  ),
                );
              }).toList();
            },
            onSelected: (MapEntry<String, String> colorEntry) {
              _addColorVariation(colorEntry.key, colorEntry.value);
              // Show bottom sheet immediately after selection
              _showColorDetailsBottomSheet(
                variations.last,
                variations.length - 1,
              );
            },
          ),
        ),

        // Summary Info
        if (variations.isNotEmpty) ...[
          SizedBox(height: 12.h),
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: Colors.blue.shade100),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  size: 18.sp,
                  color: AppColors.accentBlue,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    'اضغط على اللون لتعديل السعر والكمية',
                    style: AppStyle.styleRegular14(
                      context,
                    ).copyWith(fontSize: 12.sp, color: AppColors.accentBlue),
                  ),
                ),
              ],
            ),
          ),
        ],

        // Variations Summary Cards
        if (variations.isNotEmpty) ...[
          SizedBox(height: 16.h),
          Text(
            'ملخص الألوان المضافة (${variations.length})',
            style: AppStyle.styleRegular14(
              context,
            ).copyWith(fontWeight: FontWeight.w600, color: Colors.black),
          ),
          SizedBox(height: 12.h),
          ...variations.asMap().entries.map((entry) {
            final index = entry.key;
            final variation = entry.value;
            final isComplete = (double.tryParse(variation.price) ?? 0 )> 0 && variation.quantity > 0;

            return Container(
              margin: EdgeInsets.only(bottom: 12.h),
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isComplete
                      ? AppColors.accentBlue.withAlpha(30)
                      : Colors.orange.shade300,
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(10),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: InkWell(
                onTap: () => _showColorDetailsBottomSheet(variation, index),
                borderRadius: BorderRadius.circular(12.r),
                child: Row(
                  children: [
                    // Color Circle
                    Container(
                      width: 50.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: hexToColor(variation.colorCode ?? ""),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.grey.shade300,
                          width: 3,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: hexToColor(variation.colorCode ?? "").withAlpha(50),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),

                    // Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                variation.value,
                                style: AppStyle.styleRegular14(context)
                                    .copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                    ),
                              ),
                              SizedBox(width: 8.w),
                              if (!isComplete)
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 6.w,
                                    vertical: 2.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.orange.shade100,
                                    borderRadius: BorderRadius.circular(4.r),
                                  ),
                                  child: Text(
                                    'غير مكتمل',
                                    style: AppStyle.styleRegular14(context)
                                        .copyWith(
                                          fontSize: 10.sp,
                                          color: Colors.orange.shade800,
                                        ),
                                  ),
                                ),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Row(
                            children: [
                              _buildInfoChip(
                                icon: Icons.monetization_on_outlined,
                                label: isComplete
                                    ? '${variation.price} ر.س'
                                    : '---',
                                color: isComplete ? Colors.green : Colors.grey,
                              ),
                              SizedBox(width: 8.w),
                              _buildInfoChip(
                                icon: Icons.inventory_2_outlined,
                                label: isComplete
                                    ? '${variation.quantity} قطعة'
                                    : '---',
                                color: isComplete ? Colors.blue : Colors.grey,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Action Buttons
                    Column(
                      children: [
                        IconButton(
                          onPressed: () =>
                              _showColorDetailsBottomSheet(variation, index),
                          icon: Icon(
                            Icons.edit_outlined,
                            size: 20.sp,
                            color: AppColors.accentBlue,
                          ),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                        SizedBox(height: 8.h),
                        IconButton(
                          onPressed: () => _removeColorVariation(index),
                          icon: Icon(
                            Icons.delete_outline,
                            size: 20.sp,
                            color: Colors.red,
                          ),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ],
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14.sp, color: color),
          SizedBox(width: 4.w),
          Text(
            label,
            style: AppStyle.styleRegular14(context).copyWith(
              fontSize: 11.sp,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
