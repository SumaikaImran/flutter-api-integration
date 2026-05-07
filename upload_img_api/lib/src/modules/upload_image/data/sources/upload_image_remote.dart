import 'package:login_api/src/core/handlers/auth_handler.dart';
import 'package:login_api/src/core/services/network_service/base_api_service.dart';
import 'package:login_api/src/core/services/network_service/entities/file_entity.dart';
import 'package:login_api/src/core/services/network_service/entities/loader_entity.dart';
import 'package:login_api/src/core/services/network_service/routes/api_routes.dart';
import 'package:login_api/src/modules/upload_image/data/dto/upload_image_dto.dart';
import 'package:login_api/src/modules/upload_image/domain/entities/upload_img_entity.dart';
import 'package:login_api/src/modules/upload_image/domain/repositories/upload_img_repo.dart';

class UploadImgRepositoryIml implements UploadImgRepo {
  final BaseApiService _apiService;

  UploadImgRepositoryIml(this._apiService);

  @override
  Future<UploadImageDto> uploadImages(UploadImageEntity entity) async {
    try {
      
      // Convert File to FileEntity expected by BaseApiService
      List<FileEntity> files = entity.images
          .map(
            (file) => FileEntity(
              
              name: file.path.split('/').last, 
              path: file.path,
            ),
            
          )
          .toList();
      final response = await _apiService.requestMultiPartPOST(
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.upload,
        ),
        headers: {
          'Authorization':
              'Bearer vXhJpOFlAbhF8JFHCmkv1fUC4TVsOxyB9vMWEUKycdd44f26',
          'Accept': 'application/json',
        },
        files: files,
      
      );

      return uploadImageDtoFromJson(response);
    } catch (e) {
      rethrow;
    }
  }
}
