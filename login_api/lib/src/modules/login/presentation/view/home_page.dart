import 'package:flutter/material.dart';
import 'package:flutter_practice/src/modules/login/presentation/view/login_page.dart';
import 'package:flutter_practice/main.dart';
import 'package:flutter_practice/src/core/services/routing_service/app_routes.dart';
import 'package:flutter_practice/src/core/services/routing_service/named_routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home'), centerTitle: true),
      body: Container(child: Center(child: Icon(Icons.home))),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          // var sharedPref = await SharedPreferences.getInstance();
          // sharedPref.setBool(SplashScreenState.KEYLOGIN, false);
          AppRouterGo.pushReplacement(loginScreen);
        },
        label: Text('Logout'),
        icon: Icon(Icons.logout, size: 25),
      ),
    );
  }
}
