class UploadProgress {
  final double progress;
  final int bytesUploaded;
  final int totalBytes;
  final bool isUploading;
  final String? error;
  final bool isCompleted;

  UploadProgress({
    this.progress = 0.0,
    this.bytesUploaded = 0,
    this.totalBytes = 0,
    this.isUploading = false,
    this.error,
    this.isCompleted = false,
  });

  double get progressPercentage => progress * 100;
  double get uploadedMB => bytesUploaded / (1024 * 1024);
  double get totalMB => totalBytes / (1024 * 1024);

  UploadProgress copyWith({
    double? progress,
    int? bytesUploaded,
    int? totalBytes,
    bool? isUploading,
    String? error,
    bool? isCompleted,
  }) {
    return UploadProgress(
      progress: progress ?? this.progress,
      bytesUploaded: bytesUploaded ?? this.bytesUploaded,
      totalBytes: totalBytes ?? this.totalBytes,
      isUploading: isUploading ?? this.isUploading,
      error: error ?? this.error,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}