

import 'package:login_api/src/modules/upload_image/data/dto/upload_image_dto.dart';
import 'package:login_api/src/modules/upload_image/domain/entities/upload_img_entity.dart';

abstract interface class UploadImgRepo{
  Future<UploadImageDto> uploadImages(UploadImageEntity uploadEntity);

}