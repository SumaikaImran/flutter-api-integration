import 'package:flutter/material.dart';
import 'package:flutter_practice/src/core/handlers/auth_handler.dart';
import 'package:flutter_practice/src/core/services/network_service/routes/api_routes.dart';
import 'package:flutter_practice/src/core/services/registry_service/di.dart';
import 'package:flutter_practice/src/core/services/routing_service/app_routes.dart';
import 'package:flutter_practice/src/core/services/routing_service/named_routes.dart';
import 'package:flutter_practice/src/modules/login/data/dto/signin_dto.dart';
import 'package:flutter_practice/src/modules/login/data/sources/signin_remote.dart';
import 'package:flutter_practice/src/modules/login/domain/entities/signin_entity.dart';
import 'package:flutter_practice/src/modules/login/domain/usecases/signin_usecase.dart';
import 'package:flutter_practice/src/core/utils/buffers.dart';
import 'package:flutter_riverpod/legacy.dart';

final authenticationProvider = ChangeNotifierProvider(
  (ref) => AuthenticationProvider(),
);

class AuthenticationProvider extends ChangeNotifier with Buffers {
  final SigninUseCase _signinUseCase = SigninUseCase(
    locator<SignInRepositoryIml>(),
  );
  SignInDto? signinData;
  Future<void> signIn(SignInEntity entity) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.signIn,
      isAuth: true,
      onUnAuthPrompt: true,
      onSuccess: () async {
        signinData = await _signinUseCase.execute(entity);
        _sigInCallback(signinData, true);
      },
    );
  }

  _sigInCallback(SignInDto? data, bool isAuth) {
    AppRouterGo.pushReplacement(homeScreen);
  }
}
