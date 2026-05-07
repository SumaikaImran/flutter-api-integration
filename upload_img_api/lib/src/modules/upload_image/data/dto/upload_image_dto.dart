// To parse this JSON data, do
//
//     final uploadImageDto = uploadImageDtoFromJson(jsonString);

import 'dart:convert';

UploadImageDto uploadImageDtoFromJson(String str) => UploadImageDto.fromJson(json.decode(str));

String uploadImageDtoToJson(UploadImageDto data) => json.encode(data.toJson());

class UploadImageDto {
    bool? success;
    String? message;
    List<String>? filePath;

    UploadImageDto({
        this.success,
        this.message,
        this.filePath,
    });

    factory UploadImageDto.fromJson(Map<String, dynamic> json) => UploadImageDto(
        success: json["success"],
        message: json["message"],
        filePath: json["file_path"] == null ? [] : List<String>.from(json["file_path"]!.map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "file_path": filePath == null ? [] : List<dynamic>.from(filePath!.map((x) => x)),
    };
}
