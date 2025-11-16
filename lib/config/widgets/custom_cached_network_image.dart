import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CustomCachedNetworkImage extends StatelessWidget {
  const CustomCachedNetworkImage({super.key, required this.imageUrl, this.width, this.height , this.fit});

  final String imageUrl;
  final BoxFit? fit;
  final double? width;
  final double? height;
  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      width: width,
      height: height,
      fit: fit ?? BoxFit.cover,
      imageUrl: imageUrl,
      imageBuilder: (context, imageProvider) => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          image: DecorationImage(
            image: imageProvider,
            fit: fit ?? BoxFit.cover,
          ),
        ),
      ),
      placeholder: (context, url) => Skeletonizer(
        enabled: true,
        child: SizedBox(
          height: 400.h,
          width: double.infinity,
         
          child: Image.asset(Assets.imagesShoes, fit: BoxFit.fill),
        ),
      ),
      errorWidget: (context, url, error) => const Center(child: Icon(Icons.error)),
    );
  }
}
