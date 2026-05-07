
import 'package:flutter_practice/src/modules/login/data/dto/signin_dto.dart';
import 'package:flutter_practice/src/modules/login/domain/entities/signin_entity.dart';

abstract interface class SignInRepo{
  Future<SignInDto> signIn(SignInEntity entity);

}