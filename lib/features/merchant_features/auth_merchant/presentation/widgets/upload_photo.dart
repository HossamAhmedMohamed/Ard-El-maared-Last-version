import 'dart:io';

import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/logic/provider/upload_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';

class UploadScreen extends StatelessWidget {
  const UploadScreen({
    super.key,
    required this.text,
    this.onImageSelected,
    this.selectedImage,
    this.isShownImage,
    required this.imageType,
  });

  final String text;
  final Function(File?)? onImageSelected;
  final File? selectedImage;
  final String imageType;
  final Widget? isShownImage;
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => UploadProvider()
        ..initialize(
          onImageSelected: onImageSelected,
          initialImage: selectedImage,
          imageType: imageType,
        ),
      child: UploadScreenBody(
        text: text,
        onImageSelected: onImageSelected,
        selectedImage: selectedImage,
        isShownImage: isShownImage,
        imageType: imageType,
      ),
    );
  }
}

class UploadScreenBody extends StatefulWidget {
  const UploadScreenBody({
    super.key,
    required this.text,
    this.onImageSelected,
    this.selectedImage,
    this.isShownImage,
    required this.imageType,
  });
  final String text;
  final Function(File?)? onImageSelected;
  final File? selectedImage;
  final String imageType;
  final Widget? isShownImage;
  @override
  State<UploadScreenBody> createState() => _UploadScreenBodyState();
}

class _UploadScreenBodyState extends State<UploadScreenBody>
    with TickerProviderStateMixin {
  // late AnimationController _pulseController;
  // late Animation<double> _pulseAnimation;
  late AnimationController _progressAnimationController;
  // late AnimationController _pulseAnimationController;

  @override
  void initState() {
    super.initState();

    _progressAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _progressAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UploadProvider>(
      builder: (context, uploadProvider, child) {
        if (uploadProvider.uploadProgress.isUploading) {
          _progressAnimationController.animateTo(
            uploadProvider.uploadProgress.progress,
          );
        } else if (uploadProvider.uploadProgress.isCompleted) {
          _progressAnimationController.animateTo(1.0);
        } else {
          _progressAnimationController.reset();
        }
        return Column(
          children: [
            _buildUploadCard(context, uploadProvider),
            const SizedBox(height: 20),
            if (uploadProvider.uploadProgress.error != null)
              _buildErrorCard(uploadProvider),
          ],
        );
      },
    );
  }

  Widget _buildUploadCard(BuildContext context, UploadProvider provider) {
    return Container(
      color: Colors.white,
      width: double.infinity,
      // padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: widget.isShownImage != null
            ? [
                  if (provider.uploadProgress.isUploading)
                  _buildUploadingOverlay(provider),
                _buildImageOrUploadArea(context, provider),
              ]
            : [
                _buildImageOrUploadArea(context, provider),

                if (provider.uploadProgress.isUploading)
                  _buildUploadingOverlay(provider),

                // // الأزرار
                // if (provider.selectedImage == null)
                //   _buildActionButtons(context, provider),
                // else
                //   _buildUploadActions(provider),
              ],
      ),
    );
  }

  Widget _buildImageOrUploadArea(
    BuildContext context,
    UploadProvider provider,
  ) {
    if (provider.selectedImage == null) {
      return _buildDefaultUploadArea();
    } else {
      if (widget.isShownImage != null) {
        return _buildDefaultUploadArea();
      }
      return _buildImageWithProgress(provider);
    }
  }

  Widget _buildDefaultUploadArea() {
    return GestureDetector(
      onTap: () =>
          context.read<UploadProvider>().pickImage(ImageSource.gallery),
      child: Container(
        // height: 100.h,
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 20.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFD1D1DB), width: 1.w),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              Assets.imagesUploadPhoto,
              width: 35.w,
              height: 35.h,
            ),
            const SizedBox(height: 12),
            Text(
              widget.text,
              textAlign: TextAlign.center,

              style: AppStyle.styleRegular16(
                context,
              ).copyWith(color: const Color(0xFF6C6C89)),
            ),
            // const SizedBox(height: 4),
            // Text(
            //   'سيتم رفع الصورة تلقائياً بعد الاختيار',
            //   style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            //   textAlign: TextAlign.center,
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageWithProgress(UploadProvider provider) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: Image.file(
            provider.selectedImage!,
            height: 300.h,
            width: double.infinity,
            fit: BoxFit.contain,
          ),
        ),

        // // Overlay أثناء التحميل
        // if (provider.uploadProgress.isUploading)
        //   _buildUploadingOverlay(provider),

        // // Overlay عند اكتمال التحميل
        // if (provider.uploadProgress.isCompleted) _buildCompletedOverlay(),
        if (provider.uploadProgress.error != null &&
            !provider.uploadProgress.isUploading)
          _buildErrorOverlay(provider),

        if (provider.uploadProgress.isCompleted)
          Positioned(
            top: 8.h,
            right: 8.w,
            child: Container(
              padding: EdgeInsets.all(4.r),
              decoration: const BoxDecoration(
                color: Colors.black54,
                shape: BoxShape.circle,
              ),
              child: InkWell(
                onTap: provider.clearSelection,
                child: Icon(Icons.close, color: Colors.white, size: 20.sp),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildUploadingOverlay(UploadProvider provider) {
    final progress = provider.uploadProgress;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      // mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 30.h),
        // // أيقونة التحميل مع دوران
        // AnimatedBuilder(
        //   animation: _pulseController,
        //   builder: (context, child) {
        //     return Transform.rotate(
        //       angle: _pulseController.value * 2 * 3.14159,
        //       child: Container(
        //         padding: const EdgeInsets.all(8),
        //         decoration: BoxDecoration(
        //           color: Colors.blue[50],
        //           shape: BoxShape.circle,
        //         ),
        //         child: Icon(
        //           Icons.cloud_upload_outlined,
        //           color: Colors.blue[600],
        //           size: 24,
        //         ),
        //       ),
        //     );
        //   },
        // ),

        // const SizedBox(height: 12),

        // نص جاري التحميل
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'جاري التحميل...',
                style: AppStyle.styleRegular16(
                  context,
                ).copyWith(color: Colors.black),
              ),

              Row(
                children: [
                  AnimatedBuilder(
                    animation: _progressAnimationController,
                    builder: (context, child) {
                      return TweenAnimationBuilder<double>(
                        duration: const Duration(milliseconds: 300),
                        tween: Tween(
                          begin: 0.0,
                          end: progress.progressPercentage,
                        ),
                        builder: (context, value, child) {
                          return Text(
                            '${value.toStringAsFixed(0)}%',
                            style: AppStyle.styleRegular16(context).copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          );
                        },
                      );
                    },
                  ),
                  SizedBox(width: 10.w),
                  AnimatedBuilder(
                    animation: _progressAnimationController,
                    builder: (context, child) {
                      return SizedBox(
                        width: 16.w,
                        height: 16.h,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: const Color(0xFF3C9334),
                          backgroundColor: const Color(0xFFD1D1DB),
                          value: _progressAnimationController.value,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),

        SizedBox(height: 10.h),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress Bar
              AnimatedBuilder(
                animation: _progressAnimationController,
                builder: (context, child) {
                  return LinearProgressIndicator(
                    value: progress.progress,
                    backgroundColor: Colors.grey[200],
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0XFF3C9334),
                    ),
                    minHeight: 8.h,
                    borderRadius: BorderRadius.circular(8.r),
                  );
                },
              ),
              const SizedBox(height: 8),

              Text(
                '${progress.uploadedMB.toStringAsFixed(1)} من ${progress.totalMB.toStringAsFixed(1)} ميجا بايت',
                style: AppStyle.styleRegular12(
                  context,
                ).copyWith(color: const Color(0xFF6C6C89)),
              ),
            ],
          ),
        ),

        //   SizedBox(height: 16.h),

        // // زر الإلغاء
        // Center(
        //   child: OutlinedButton.icon(
        //     onPressed: provider.cancelUpload,
        //     icon: const Icon(Icons.cancel_outlined, size: 16),
        //     label: const Text('إلغاء'),
        //     style: OutlinedButton.styleFrom(
        //       foregroundColor: Colors.red[600],
        //       side: BorderSide(color: Colors.red[300]!),
        //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        //     ),
        //   ),
        // ),
      ],
    );
  }

  // Widget _buildCompletedOverlay() {
  //   return Container(
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(12),
  //       color: Colors.black38,
  //     ),
  //     child: Center(
  //       child: Container(
  //         padding: const EdgeInsets.all(20),
  //         decoration: BoxDecoration(
  //           color: Colors.white,
  //           borderRadius: BorderRadius.circular(16),
  //           boxShadow: [
  //             BoxShadow(
  //               color: Colors.black.withOpacity(0.1),
  //               blurRadius: 10,
  //               offset: const Offset(0, 4),
  //             ),
  //           ],
  //         ),
  //         child: Column(
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             Container(
  //               padding: const EdgeInsets.all(12),
  //               decoration: BoxDecoration(
  //                 color: Colors.green[50],
  //                 shape: BoxShape.circle,
  //               ),
  //               child: Icon(
  //                 Icons.check_circle,
  //                 color: Colors.green[600],
  //                 size: 32,
  //               ),
  //             ),
  //             const SizedBox(height: 12),
  //             Text(
  //               'تم التحميل بنجاح!',
  //               style: TextStyle(
  //                 fontSize: 16,
  //                 fontWeight: FontWeight.bold,
  //                 color: Colors.green[600],
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildErrorOverlay(UploadProvider provider) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.black54,
      ),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.error_outline,
                  color: Colors.red[600],
                  size: 32,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'فشل التحميل',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                provider.uploadProgress.error!,
                style: TextStyle(color: Colors.red[700], fontSize: 12),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  OutlinedButton.icon(
                    onPressed: provider.retryUpload,
                    icon: const Icon(Icons.refresh, size: 16),
                    label: const Text('إعادة المحاولة'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue[600],
                      side: BorderSide(color: Colors.blue[300]!),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton.icon(
                    onPressed: provider.clearSelection,
                    icon: const Icon(Icons.close, size: 16),
                    label: const Text('إلغاء'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red[600],
                      side: BorderSide(color: Colors.red[300]!),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget _buildActionButtons(BuildContext context, UploadProvider provider) {
  //   return Row(
  //     children: [
  //       Expanded(
  //         child: ElevatedButton.icon(
  //           onPressed: () => provider.pickImage(ImageSource.gallery),
  //           icon: const Icon(Icons.photo_library_outlined, size: 20),
  //           label: const Text('من الاستديو'),
  //           style: ElevatedButton.styleFrom(
  //             padding: const EdgeInsets.symmetric(vertical: 12),
  //             shape: RoundedRectangleBorder(
  //               borderRadius: BorderRadius.circular(8),
  //             ),
  //           ),
  //         ),
  //       ),
  //       const SizedBox(width: 12),
  //       Expanded(
  //         child: ElevatedButton.icon(
  //           onPressed: () => provider.pickImage(ImageSource.camera),
  //           icon: const Icon(Icons.camera_alt_outlined, size: 20),
  //           label: const Text('التقاط صورة'),
  //           style: ElevatedButton.styleFrom(
  //             padding: const EdgeInsets.symmetric(vertical: 12),
  //             shape: RoundedRectangleBorder(
  //               borderRadius: BorderRadius.circular(8),
  //             ),
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  // }

  // Widget _buildUploadActions(UploadProvider provider) {
  //   if (provider.uploadProgress.isCompleted) {
  //     return ElevatedButton.icon(
  //       onPressed: provider.clearSelection,
  //       icon: const Icon(Icons.refresh, size: 20),
  //       label: const Text('اختيار صورة أخرى'),
  //       style: ElevatedButton.styleFrom(
  //         padding: const EdgeInsets.symmetric(vertical: 12),
  //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
  //       ),
  //     );
  //   }

  //   if (provider.uploadProgress.error != null &&
  //       !provider.uploadProgress.isUploading) {
  //     return Row(
  //       children: [
  //         Expanded(
  //           child: ElevatedButton.icon(
  //             onPressed: provider.retryUpload,
  //             icon: const Icon(Icons.refresh, size: 20),
  //             label: const Text('إعادة المحاولة'),
  //             style: ElevatedButton.styleFrom(
  //               padding: const EdgeInsets.symmetric(vertical: 12),
  //               shape: RoundedRectangleBorder(
  //                 borderRadius: BorderRadius.circular(8),
  //               ),
  //             ),
  //           ),
  //         ),
  //         const SizedBox(width: 12),
  //         Expanded(
  //           child: OutlinedButton.icon(
  //             onPressed: provider.clearSelection,
  //             icon: const Icon(Icons.close, size: 20),
  //             label: const Text('حذف'),
  //             style: OutlinedButton.styleFrom(
  //               foregroundColor: Colors.red[600],
  //               side: BorderSide(color: Colors.red[300]!),
  //               padding: const EdgeInsets.symmetric(vertical: 12),
  //               shape: RoundedRectangleBorder(
  //                 borderRadius: BorderRadius.circular(8),
  //               ),
  //             ),
  //           ),
  //         ),
  //       ],
  //     );
  //   }

  //   // أثناء التحميل، لا نظهر أي أزرار
  //   return const SizedBox.shrink();
  // }

  Widget _buildErrorCard(UploadProvider provider) {
    return Card(
      elevation: 2,
      color: Colors.red[50],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.error_outline, color: Colors.red[600], size: 24),
                const SizedBox(width: 8),
                const Text(
                  'حدث خطأ',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              provider.uploadProgress.error!,
              style: TextStyle(color: Colors.red[700], fontSize: 14),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: provider.retryUpload,
                    icon: const Icon(Icons.refresh),
                    label: const Text('إعادة المحاولة'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue[600],
                      side: BorderSide(color: Colors.blue[300]!),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: provider.clearSelection,
                    icon: const Icon(Icons.close),
                    label: const Text('حذف'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red[600],
                      side: BorderSide(color: Colors.red[300]!),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
