import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:image_picker/image_picker.dart';
import 'package:login_api/src/core/utils/app_overlay_loader.dart';
import 'package:login_api/src/core/services/network_service/routes/api_routes.dart';
import 'package:login_api/src/core/services/registry_service/di.dart';
import 'package:login_api/src/core/utils/buffers.dart' show Buffers;
import 'package:login_api/src/modules/upload_image/data/dto/upload_image_dto.dart';
import 'package:login_api/src/modules/upload_image/data/sources/upload_image_remote.dart';
import 'package:login_api/src/modules/upload_image/domain/entities/upload_img_entity.dart';
import 'package:login_api/src/modules/upload_image/domain/usecases/upload_img_usecase.dart';

final uploadImageProvider = ChangeNotifierProvider(
  (ref) => UploadImageProvider(),
);

class UploadImageProvider extends ChangeNotifier with Buffers {
  final UploadImgUsecase _uploadImgUsecase = UploadImgUsecase(
    locator<UploadImgRepositoryIml>(),
  );

  final ImagePicker _picker = ImagePicker();
  UploadImageDto? uploadImageData;
  List<File> images = [];

  // Pick multiple images
  Future<void> pickImages() async {
    final pickedFiles = await _picker.pickMultiImage(imageQuality: 80);
    if (pickedFiles.isNotEmpty) {
      images = pickedFiles.map((f) => File(f.path)).toList();
      notifyListeners();
    }
  }

  // Upload images
  Future<void> uploadImages(BuildContext context) async {
    if (images.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least one image.')),
      );
      return;
    }

    LoadingOverlay.show(context);
    try {
      final entity = UploadImageEntity(images: images);
      await executeAPI(
        apiEndPoint: ApiRoutes.upload,
        isAuth: true,
        onUnAuthPrompt: true,
        onSuccess: () async {
          uploadImageData = await _uploadImgUsecase.execute(entity);
          _uploadImagesCallback(context, uploadImageData);
        },
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to upload image: $e')));
    } finally {
      LoadingOverlay.hide();
    }
  }

  void _uploadImagesCallback(BuildContext context, UploadImageDto? data) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Image uploaded successfully!'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}
