import 'dart:io';

class UploadImageEntity {
  List<File> images;

  UploadImageEntity({required this.images});

  // No need for fromJson / toJson because we're uploading files (multipart form)
}
