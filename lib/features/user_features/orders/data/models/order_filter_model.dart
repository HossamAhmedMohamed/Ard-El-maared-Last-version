// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class OrderFilterModel {
  final String title;
  final String? image;
  final VoidCallback onTap;
  OrderFilterModel({required this.title, required this.onTap , this.image,});
}
