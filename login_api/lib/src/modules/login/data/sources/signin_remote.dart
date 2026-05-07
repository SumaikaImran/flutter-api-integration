

import 'package:flutter_practice/src/core/services/network_service/base_api_service.dart';
import 'package:flutter_practice/src/core/services/network_service/entities/loader_entity.dart';
import 'package:flutter_practice/src/core/services/network_service/routes/api_routes.dart';
import 'package:flutter_practice/src/modules/login/data/dto/signin_dto.dart';
import 'package:flutter_practice/src/modules/login/domain/entities/signin_entity.dart';
import 'package:flutter_practice/src/modules/login/domain/repositories/signin_repo.dart';

class SignInRepositoryIml implements SignInRepo {
  final BaseApiService _apiService;

  SignInRepositoryIml(this._apiService);

  @override
  Future<SignInDto> signIn(SignInEntity entity) async {
    try {
      var response = await _apiService.requestPOST(
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.signIn,
        ),
        headers: const {
          'Content-Type': 'application/json',
        },
        data: entity.toJson(),
      );
      return signInDtoFromJson(response);
    } catch (e) {
      // appPrint('Error at repo [${ApiRoutes.signIn}]: $e');
      // appPrint('Error at repo [${ApiRoutes.signIn}]: $st');
      rethrow;
    }
  }
  
  

}
