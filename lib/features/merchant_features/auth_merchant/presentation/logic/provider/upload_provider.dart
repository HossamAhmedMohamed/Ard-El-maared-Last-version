import 'dart:developer';
import 'dart:io';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/models/upload_photo_progress.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class UploadProvider extends ChangeNotifier {
  UploadProgress _uploadProgress = UploadProgress();
  File? _selectedImage;
  CancelToken? _cancelToken;

  Function(File?)? onImageSelected;
  String? imageType;


  UploadProgress get uploadProgress => _uploadProgress;
  File? get selectedImage => _selectedImage;



  void initialize({
    Function(File?)? onImageSelected,
    String? imageType,
    File? initialImage,
  }) {
    this.onImageSelected = onImageSelected;
    this.imageType = imageType;
    if (initialImage != null) {
      _selectedImage = initialImage;
      _uploadProgress = UploadProgress(isCompleted: true);
    }
  }

  void _updateProgress(UploadProgress newProgress) {
    _uploadProgress = newProgress;
    notifyListeners();
  }

  Future<void> pickImage(ImageSource source) async {
    try {
     
      await _requestPermissions();
      if (await Permission.storage.isDenied &&
          await Permission.camera.isDenied) {
        return;
      }
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        _selectedImage = File(pickedFile.path);
        log('Image selected: ${_selectedImage!.path}');

        onImageSelected?.call(_selectedImage);
        _resetProgress();
        notifyListeners();

       
        await _simulateUploadBasedOnFileSize();
      }
    } catch (e) {
      _updateProgress(
        _uploadProgress.copyWith(
          error: 'فشل في اختيار الصورة: ${e.toString()}',
        ),
      );
    }
  }

  Future<void> _requestPermissions() async {
    if (Platform.isAndroid) {
      await Permission.storage.request();
      await Permission.camera.request();
    } else if (Platform.isIOS) {
      await Permission.photos.request();
      await Permission.camera.request();
    }
  }

  Future<void> _simulateUploadBasedOnFileSize() async {
    if (_selectedImage == null) {
      _updateProgress(_uploadProgress.copyWith(error: 'لم يتم اختيار صورة'));
      return;
    }

    try {
      _cancelToken = CancelToken();

      // الحصول على حجم الصورة الفعلي
      final int totalBytes = await _selectedImage!.length();
      log('Image size: ${(totalBytes / (1024 * 1024)).toStringAsFixed(2)} MB');

      _updateProgress(
        _uploadProgress.copyWith(
          isUploading: true,
          error: null,
          isCompleted: false,
          totalBytes: totalBytes,
          bytesUploaded: 0,
        ),
      );

      // محاكاة سرعة الرفع (يمكنك تعديل هذه القيم)
      const int uploadSpeedBytesPerSecond = 500000; // 500 KB/s
      const int updateIntervalMs = 100; // تحديث كل 100ms
      
      // حساب كم بايت سيتم رفعها في كل تحديث
      final int bytesPerUpdate = (uploadSpeedBytesPerSecond * updateIntervalMs / 1000).round();
      
      int uploadedBytes = 0;
      
      while (uploadedBytes < totalBytes) {
        // التحقق من الإلغاء
        if (_cancelToken?.isCancelled ?? false) {
          _updateProgress(
            _uploadProgress.copyWith(
              isUploading: false,
              error: 'تم إلغاء التحميل',
            ),
          );
          return;
        }

        // حساب البايتات المرفوعة في هذا التحديث
        uploadedBytes = (uploadedBytes + bytesPerUpdate).clamp(0, totalBytes);
        
        // حساب النسبة المئوية
        double progress = uploadedBytes / totalBytes;
        
        _updateProgress(
          _uploadProgress.copyWith(
            progress: progress,
            bytesUploaded: uploadedBytes,
            totalBytes: totalBytes,
            isUploading: true,
          ),
        );

        // انتظار قبل التحديث التالي
        await Future.delayed(const Duration(milliseconds: updateIntervalMs));
      }

      // اكتمال الرفع
      _updateProgress(
        _uploadProgress.copyWith(
          progress: 1.0,
          bytesUploaded: totalBytes,
          totalBytes: totalBytes,
          isUploading: false,
          isCompleted: true,
        ),
      );

      log('Upload simulation completed for ${imageType ?? 'image'}');

    } catch (e) {
      _updateProgress(
        _uploadProgress.copyWith(
          isUploading: false,
          error: 'حدث خطأ أثناء الرفع: ${e.toString()}',
        ),
      );
    }
  }

   

  void _resetProgress() {
    _uploadProgress = UploadProgress();
  }

  void clearSelection() {
    _cancelToken?.cancel();
    _selectedImage = null;
    _resetProgress();
    notifyListeners();
  }

  void cancelUpload() {
    _cancelToken?.cancel();
    _updateProgress(
      _uploadProgress.copyWith(isUploading: false, error: 'تم إلغاء التحميل'),
    );
  }

   
  Future<void> retryUpload() async {
    if (_selectedImage != null) {
      await _simulateUploadBasedOnFileSize();
    }
  }
}
