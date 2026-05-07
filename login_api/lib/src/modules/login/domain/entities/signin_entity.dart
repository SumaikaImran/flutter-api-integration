import 'dart:convert';
// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

SignInEntity signInEntityFromJson(String str) =>
    SignInEntity.fromJson(json.decode(str));

String signInEntityToJson(SignInEntity data) => json.encode(data.toJson());

class SignInEntity {
  String? username;
  String? password;

  SignInEntity({this.username, this.password});

  factory SignInEntity.fromJson(Map<String, dynamic> json) =>
      SignInEntity(username: json["username"], password: json["password"]);

  Map<String, dynamic> toJson() => {"username": username, "password": password};
}
