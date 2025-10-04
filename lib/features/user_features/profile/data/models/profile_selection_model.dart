import 'package:flutter/material.dart';

class ProfileSelectionModel {
  final String image;
  final String title;
  final VoidCallback? onTap;
  final String? subTitle;
  final double? width;
  final double? height;
  ProfileSelectionModel({
    required this.image,
    required this.title,
    required this.width,
    required this.height,
    this.onTap,
    this.subTitle,
  });
}
