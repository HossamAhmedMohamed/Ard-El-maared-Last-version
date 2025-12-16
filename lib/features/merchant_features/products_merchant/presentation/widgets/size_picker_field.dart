// lib/features/products/presentation/widgets/size_picker_field.dart

import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/variations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

class SizePickerField extends StatefulWidget {
  final List<ProductVariationModel> initialVariations;
  final Function(List<ProductVariationModel>) onVariationsChanged;
  final double? basePrice;

  const SizePickerField({
    super.key,
    this.initialVariations = const [],
    required this.onVariationsChanged,
    this.basePrice,
  });

  @override
  State<SizePickerField> createState() => _SizePickerFieldState();
}

class _SizePickerFieldState extends State<SizePickerField> {
  final Map<String, List<String>> availableSizes = {
    'مقاسات حروف': ['XS', 'S', 'M', 'L', 'XL', '2XL', '3XL', '4XL', '5XL'],
    'مقاسات أرقام': [
      '28',
      '29',
      '30',
      '31',
      '32',
      '33',
      '34',
      '35',
      '36',
      '37',
      '38',
      '39',
      '40',
      '41',
      '42',
      '43',
      '44',
      '45',
      '46',
    ],
  };

  List<ProductVariationModel> variations = [];
  String? selectedCategory;

  @override
  void initState() {
    super.initState();
    variations = List.from(widget.initialVariations);
  }

  void _addSizeVariation(String size) {
    setState(() {
      variations.add(
        ProductVariationModel(
          type: 'size',
          value: size,
          price: widget.basePrice.toString(),
          quantity: 0,
        ),
      );
      widget.onVariationsChanged(variations);
    });
  }

  void _removeSizeVariation(int index) {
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

  void _showSizeDetailsBottomSheet(ProductVariationModel variation, int index) {
    final priceController = TextEditingController(
      text: widget.basePrice == null ? "0" : widget.basePrice.toString(),
    );
    final quantityController = TextEditingController(
      text: variation.quantity.toString(),
    );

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
                    width: 50.w,
                    height: 50.h,
                    decoration: BoxDecoration(
                      color: AppColors.accentBlue.withAlpha(20),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: AppColors.accentBlue.withAlpha(100),
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        variation.value,
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 18.sp,
                          color: AppColors.accentBlue,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'تفاصيل المقاس',
                          style: AppStyle.styleRegular14(context).copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 16.sp,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          'مقاس ${variation.value}',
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
              SizedBox(height: 16.h),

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
                        msg: 'يرجى ادخال السعر والكمية',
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

  String _getSizeCategory(String size) {
    for (var entry in availableSizes.entries) {
      if (entry.value.contains(size)) {
        return entry.key;
      }
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Text(
          "تحديد المقاسات المتوفرة للمنتج",
          style: AppStyle.styleRegular14(
            context,
          ).copyWith(fontWeight: FontWeight.w500, color: Colors.black),
        ),
        SizedBox(height: 8.h),

        // Size Selector
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFD1D1DB), width: 1.w),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: PopupMenuButton<String>(
            child: Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: [
                      if (variations.isEmpty)
                        Text(
                          'اختر مقاس',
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
                                _showSizeDetailsBottomSheet(variation, index),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 6.h,
                              ),
                              decoration: BoxDecoration(
                                color: isComplete
                                    ? const Color(0xFFDEEBFF)
                                    : Colors.orange.shade50,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(
                                  color: isComplete
                                      ? AppColors.accentBlue.withAlpha(100)
                                      : Colors.orange.shade300,
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    variation.value,
                                    style: AppStyle.styleRegular14(context)
                                        .copyWith(
                                          color: const Color(0xFF3F3F50),
                                          fontWeight: FontWeight.w600,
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
                                    onTap: () => _removeSizeVariation(index),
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
              List<PopupMenuEntry<String>> menuItems = [];

              availableSizes.forEach((category, sizes) {
                // Category Header
                menuItems.add(
                  PopupMenuItem<String>(
                    enabled: false,
                    child: Text(
                      category,
                      style: AppStyle.styleRegular14(context).copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.accentBlue,
                      ),
                    ),
                  ),
                );

                // Sizes
                for (var size in sizes) {
                  bool isSelected = variations.any((v) => v.value == size);
                  menuItems.add(
                    PopupMenuItem<String>(
                      enabled: !isSelected,
                      value: size,
                      child: Opacity(
                        opacity: isSelected ? 0.5 : 1.0,
                        child: Row(
                          children: [
                            Container(
                              width: 35.w,
                              height: 35.h,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.accentBlue.withAlpha(20)
                                    : Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.accentBlue
                                      : Colors.grey.shade300,
                                  width: 1.5,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  size,
                                  style: AppStyle.styleRegular13(context)
                                      .copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: isSelected
                                            ? AppColors.accentBlue
                                            : Colors.black,
                                      ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Text(
                                'مقاس $size',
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
                    ),
                  );
                }

                // Divider between categories
                if (category != availableSizes.keys.last) {
                  menuItems.add(const PopupMenuDivider());
                }
              });

              return menuItems;
            },
            onSelected: (String size) {
              _addSizeVariation(size);
              // Show bottom sheet immediately after selection

              _showSizeDetailsBottomSheet(
                variations.last,
                variations.length - 1,
              );
            },
          ),
        ),

        // Info Message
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
                    'اضغط على المقاس لتعديل السعر والكمية',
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
            'ملخص المقاسات المضافة (${variations.length})',
            style: AppStyle.styleRegular14(
              context,
            ).copyWith(fontWeight: FontWeight.w600, color: Colors.black),
          ),
          SizedBox(height: 12.h),
          ...variations.asMap().entries.map((entry) {
            final index = entry.key;
            final variation = entry.value;
            final isComplete = (double.tryParse(variation.price) ?? 0 ) > 0 && variation.quantity > 0;
            final category = _getSizeCategory(variation.value);

            return Container(
              margin: EdgeInsets.only(bottom: 12.h),
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isComplete
                      ? AppColors.accentBlue.withAlpha(100)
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
                onTap: () => _showSizeDetailsBottomSheet(variation, index),
                borderRadius: BorderRadius.circular(12.r),
                child: Row(
                  children: [
                    // Size Box
                    Container(
                      width: 50.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: AppColors.accentBlue.withAlpha(20),
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(
                          color: AppColors.accentBlue.withAlpha(100),
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          variation.value,
                          style: AppStyle.styleRegular14(context).copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                            color: AppColors.accentBlue,
                          ),
                        ),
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
                                'مقاس ${variation.value}',
                                style: AppStyle.styleRegular14(context)
                                    .copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                    ),
                              ),
                              SizedBox(width: 8.w),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 6.w,
                                  vertical: 2.h,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(4.r),
                                ),
                                child: Text(
                                  category,
                                  style: AppStyle.styleRegular14(context)
                                      .copyWith(
                                        fontSize: 9.sp,
                                        color: Colors.grey.shade600,
                                      ),
                                ),
                              ),
                              if (!isComplete) ...[
                                SizedBox(width: 4.w),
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
                              _showSizeDetailsBottomSheet(variation, index),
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
                          onPressed: () => _removeSizeVariation(index),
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
        color: color.withAlpha(20),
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
