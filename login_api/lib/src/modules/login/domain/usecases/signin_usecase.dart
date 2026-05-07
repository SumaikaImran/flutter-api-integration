
import 'package:flutter_practice/src/modules/login/data/dto/signin_dto.dart';
import 'package:flutter_practice/src/modules/login/domain/entities/signin_entity.dart';
import 'package:flutter_practice/src/modules/login/domain/repositories/signin_repo.dart';

class SigninUseCase {
  final SignInRepo _authRepo;
  SigninUseCase(this._authRepo);

  Future<SignInDto> execute(SignInEntity entity) async{
    
    return await _authRepo.signIn(entity);
  } 
}