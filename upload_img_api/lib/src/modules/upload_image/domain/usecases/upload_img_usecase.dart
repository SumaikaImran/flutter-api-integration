

import 'package:login_api/src/modules/upload_image/data/dto/upload_image_dto.dart';
import 'package:login_api/src/modules/upload_image/domain/entities/upload_img_entity.dart';
import 'package:login_api/src/modules/upload_image/domain/repositories/upload_img_repo.dart';

class UploadImgUsecase {
  final UploadImgRepo _uploadImgRepo;
  UploadImgUsecase(this._uploadImgRepo);

  Future<UploadImageDto> execute(UploadImageEntity entity) async{
    
    return await _uploadImgRepo.uploadImages(entity);
  } 
}