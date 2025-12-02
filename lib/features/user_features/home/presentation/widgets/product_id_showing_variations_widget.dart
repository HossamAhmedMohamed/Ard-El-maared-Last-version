import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/sub_models/variations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VariationsWidget extends StatefulWidget {
  final List<Variation> variations;
  final Function(Variation? variation)? onColorSelected;
  final Function(Variation? variation)? onSizeSelected;

  const VariationsWidget({
    super.key,
    required this.variations,
    this.onColorSelected,
    this.onSizeSelected,
  });

  @override
  State<VariationsWidget> createState() => _VariationsWidgetState();
}

class _VariationsWidgetState extends State<VariationsWidget> {
  final Map<String, List<Variation>> _groupedVariations = {};

  Variation? _selectedColor;
  Variation? _selectedSize;

  @override
  void initState() {
    super.initState();
    _groupAndSortVariations();
  }

  void _groupAndSortVariations() {
    for (var variation in widget.variations) {
      if (!_groupedVariations.containsKey(variation.type)) {
        _groupedVariations[variation.type] = [];
      }

      _groupedVariations[variation.type]!.add(variation);
    }

    if (_groupedVariations.containsKey('size')) {
      _groupedVariations['size']!.sort((a, b) {
        final numA =
            double.tryParse(a.value.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
        final numB =
            double.tryParse(b.value.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
        return numA.compareTo(numB);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.variations.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: _groupedVariations.entries.map((entry) {
        final String type = entry.key;
        final List<Variation> variationsList = entry.value;
        return Padding(
          padding: EdgeInsets.only(bottom: 20.h),
          child: _buildVariationSection(type, variationsList),
        );
      }).toList(),
    );
  }

  Widget _buildVariationSection(String type, List<Variation> variationsList) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          type == 'color' ? 'اللون' : 'المقاس',
          style: AppStyle.styleRegular15(
            context,
          ).copyWith(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 12.h),

        Wrap(
          spacing: 12.w,
          runSpacing: 10.h,
          children: variationsList.map((variation) {
            if (type == 'color') {
              return _buildColorOption(variation);
            } else if (type == 'size') {
              return _buildSizeOption(variation);
            }

            return const SizedBox.shrink();
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildColorOption(Variation variation) {
    final bool isEnabled = variation.quantity > 0 && variation.isActive;
    final bool isSelected = _selectedColor?.id == variation.id;

    return GestureDetector(
      onTap: isEnabled
          ? () {
              setState(() {
                if (isSelected) {
                  _selectedColor = null;
                } else {
                  _selectedColor = variation;
                }
              });

              widget.onColorSelected!(_selectedColor);
            }
          : null,
      child: Container(
        width: 40.w,
        height: 40.h,
        decoration: BoxDecoration(
          color: _colorFromHex(variation.colorCode),
          shape: BoxShape.circle,
          border: isSelected
              ? Border.all(color: AppColors.accentBlue, width: 3.w)
              : null,
        ),
        child: isSelected
            ? Icon(
                Icons.check,
                color:
                    variation.value == "white" ||
                        variation.colorCode == "#FFFFFF"
                    ? Colors.black
                    : Colors.white,
                size: 20.sp,
              )
            : null,
      ),
    );
  }

  Widget _buildSizeOption(Variation variation) {
    final bool isEnabled = variation.quantity > 0 && variation.isActive;
    final bool isSelected = _selectedSize?.id == variation.id;

    return GestureDetector(
      onTap: isEnabled
          ? () {
              setState(() {
                if (isSelected) {
                  _selectedSize = null;
                } else {
                  _selectedSize = variation;
                }
              });

              widget.onSizeSelected!(_selectedSize);
            }
          : null,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF498EF5).withAlpha(40)
              : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.accentBlue : Colors.grey.shade300,
            width: 2.w,
          ),
        ),
        child: Text(
          textDirection: TextDirection.ltr,
          variation.value,
          style: TextStyle(
            color: isEnabled
                ? (isSelected ? AppColors.accentBlue : Colors.black)
                : Colors.grey.shade600,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Color _colorFromHex(String? hexColor) {
    if (hexColor == null || hexColor.isEmpty) {
      return Colors.grey;
    }
    final hexCode = hexColor.replaceAll('#', '');
    return Color(int.parse('FF$hexCode', radix: 16));
  }
}
