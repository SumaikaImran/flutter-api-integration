
// import 'package:login_api/src/core/services/local_db_service/secure_storage.dart';
// import 'package:login_api/src/core/services/registry_service/di.dart';
// import 'package:login_api/src/core/services/routing_service/app_routes.dart';
// import 'package:login_api/src/core/services/routing_service/named_routes.dart';
// import 'package:login_api/src/core/utils/app_logger.dart';
// import 'package:login_api/src/modules/upload_image/data/dto/upload_image_dto.dart';

// class AuthHandler {
//   AuthHandler._instance();
//   static final AuthHandler ref = AuthHandler._instance();

//   // factory AuthHandler() => ref;
//   User? user;
//   String? acessToken;
//   bool didLogOut = false;

//   Prefs prefs = locator<Prefs>();
//   Future<bool> get isLoggedIn async {
//     try {
//       String? token = await prefs.fetchToken();
//       return token != null;
//     } catch (e) {
//       rethrow;
//     }
//   }

//   Future<void> setupUser(User? user, bool isRemember) async {
//     this.user = user;
//     if (isRemember) {
//       await prefs.storeUser(user);
//     }
//     didLogOut = false;
//   }

//   Future<void> storeToken(String? acessToken, bool isRemember) async {
//     this.acessToken = acessToken;
//     if (isRemember) {
//       await prefs.storeToken(acessToken);
//     }
//   }
//   // Future<void> storeAttendentId(String? acessToken, bool isRemember) async {
//   //   this.acessToken = acessToken;
//   //   if (isRemember) {
//   //     await prefs.storeToken(acessToken);
//   //   }
//   // }

//   Future<void> init() async {
//     try {
//       didLogOut = false;
//       user = await prefs.fetchUser();
//       acessToken = await prefs.fetchToken();

//       appPrint('[User]: $user');
//       appPrint('[AccessToken]: $acessToken');
//     } catch (e) {
//       appPrint(e);
//     }
//   }

//   void resetAuth() {
//     didLogOut = false;
//   }

//   Future<void> logout() async {
//     /// UseCase [didLogOut]: Avoid re-logouts on multiple Ghost login attempts.
//     try {
//       if (didLogOut) return;
//       await prefs.deleteUser();
//       await prefs.deleteToken();

//       didLogOut = true;
//       AppRouterGo.pushRemoveUntil(loginScreen);
//     } catch (e) {
//       appPrint(e);
//     }
//   }
// }
import 'package:login_api/src/core/services/local_db_service/secure_storage.dart';
import 'package:login_api/src/core/services/registry_service/di.dart';
import 'package:login_api/src/core/services/routing_service/app_routes.dart';
import 'package:login_api/src/core/services/routing_service/named_routes.dart';
import 'package:login_api/src/core/utils/app_logger.dart';

class AuthHandler {
  AuthHandler._instance();
  static final AuthHandler ref = AuthHandler._instance();

  String? accessToken;
  bool didLogOut = false;
  final Prefs prefs = locator<Prefs>();

  Future<bool> get isLoggedIn async {
    String? token = await prefs.fetchToken();
    return token != null;
  }

  Future<void> storeToken(String? token, bool isRemember) async {
    accessToken = token;
    if (isRemember) await prefs.storeToken(token);
  }

  Future<void> init() async {
    try {
      didLogOut = false;
      accessToken = await prefs.fetchToken();
      appPrint('[AccessToken]: $accessToken');
    } catch (e) {
      appPrint(e);
    }
  }

  Future<void> logout() async {
    if (didLogOut) return;
    await prefs.deleteToken();
    didLogOut = true;
    AppRouterGo.pushRemoveUntil(uploadImageScreen);
  }
}
