import 'package:flutter/material.dart';

class FakeCategoriesModel {
  final String title;
  final String image;
  final VoidCallback onTap;

  FakeCategoriesModel({
    required this.title,
    required this.image,
    required this.onTap,
  });
}
