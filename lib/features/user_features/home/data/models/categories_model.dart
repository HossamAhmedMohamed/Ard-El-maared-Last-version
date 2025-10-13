import 'package:flutter/material.dart';

class CategoriesModel {
  final String title;
  final String image;
  final VoidCallback onTap;

  CategoriesModel({
    required this.title,
    required this.image,
    required this.onTap,
  });
}
