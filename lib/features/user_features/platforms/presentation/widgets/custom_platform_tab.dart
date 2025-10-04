import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomHorizontalTabs extends StatefulWidget {
  final List<TabItem> items;
  final int initialIndex;
  final ValueChanged<int> onTabChanged;
  final double? width;

  const CustomHorizontalTabs({
    super.key,
    required this.items,
    this.initialIndex = 0,
    required this.onTabChanged,
    this.width,
  });

  @override
  State<CustomHorizontalTabs> createState() => _CustomHorizontalTabsState();
}

class _CustomHorizontalTabsState extends State<CustomHorizontalTabs>
    with TickerProviderStateMixin {
  late int _selectedIndex;

  void _handleTabSelection(int index) {
    if (_selectedIndex != index) {
      setState(() => _selectedIndex = index);
      widget.onTabChanged(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      width: widget.width ?? double.infinity,
      height: 60.h,
      decoration: _buildContainerDecoration(),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: List.generate(
            widget.items.length,
            (index) => _buildTabItem(index),
          ),
        ),
      ),
    );
  }

  BoxDecoration _buildContainerDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12.r),
      border: Border.all(
        color: const Color(0xFFD1D1DB) ,
        width: 1.w,
      ),
    );
  }

  Widget _buildTabItem(int index) {
    final bool isSelected = index == _selectedIndex;
    final TabItem item = widget.items[index];

    return GestureDetector(
      onTap: () => _handleTabSelection(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.accentBlue.withAlpha(10)
              : Colors.transparent,
          border: isSelected
              ? Border(
                  bottom: BorderSide(color: AppColors.accentBlue, width: 1.5.w),
                )
              : null,
        ),
        child: GestureDetector(
          
        
          // splashColor: AppColors.accentBlue.withOpacity(0.1),
          // highlightColor: AppColors.accentBlue.withOpacity(0.05),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            // height: 60.h,
            child: Center(
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: _getTextStyle(context, isSelected),
                child: Text(item.title, textAlign: TextAlign.center),
              ),
            ),
          ),
        ),
      ),
    );
  }

  TextStyle _getTextStyle(BuildContext context, bool isSelected) {
    return AppStyle.styleRegular14(context).copyWith(
      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
      color: isSelected ? AppColors.accentBlue : const Color(0xFF6C6C89),
    );
  }
}

// Data class
class TabItem {
  final String title;
  final VoidCallback? onTap;
  final Widget? icon;

  const TabItem({required this.title, this.onTap, this.icon});
}
