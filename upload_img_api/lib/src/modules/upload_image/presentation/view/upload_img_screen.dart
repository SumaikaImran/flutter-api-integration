// import 'dart:io';
// import 'package:image_picker/image_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
// import 'package:http/http.dart' as http;

// class UploadImgScreen extends StatefulWidget {
//   UploadImgScreen({super.key});

//   @override
//   State<UploadImgScreen> createState() => _UploadImgScreenState();
// }

// class _UploadImgScreenState extends State<UploadImgScreen> {
//   File? image;
//   final _picker = ImagePicker();
//   bool showSpinner = false;

//   Future getImage() async {
//     final PickedFile = await _picker.pickImage(
//       source: ImageSource.gallery,
//       imageQuality: 80,
//     );
//     if (PickedFile != null) {
//       image = File(PickedFile.path);
//       setState(() {});
//     } else {
//       print('no img selected');
//     }
//   }

//   Future<void> uploadImage() async {
//     setState(() {
//       showSpinner = true;
//     });
//     var stream = new http.ByteStream(image!.openRead());
//     stream.cast();
//     var length = await image!.length();
//     var uri = Uri.parse('https://fakestoreapi.com/products');
//     var request = new http.MultipartRequest('POST', uri);
//     request.fields['title'] = 'static title';
//     var multiport = new http.MultipartFile('image', stream, length);
//     request.files.add(multiport);
//     var response = await request.send();
//     print(response.stream.toString());
//     if (response.statusCode == 200 || response.statusCode == 201) {
//       setState(() {
//         showSpinner = false;
//       });
//       print('image uploaded');
//     } else {
//       setState(() {
//         showSpinner = false;
//       });
//       print('failed');
//     }
//   }
//   // Bearer vXhJpOFlAbhF8JFHCmkv1fUC4TVsOxyB9vMWEUKycdd44f26

//   @override
//   Widget build(BuildContext context) {
//     return ModalProgressHUD(
//       inAsyncCall: showSpinner,
//       child: Scaffold(
//         appBar: AppBar(title: const Text('Sign Up Api')),
//         body: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             GestureDetector(
//               onTap: () {
//                 getImage();
//               },
//               child: Container(
//                 child: image == null
//                     ? Center(child: Text('pick image'))
//                     : Container(
//                         child: Center(
//                           child: Image.file(
//                             File(image!.path).absolute,
//                             height: 100,
//                             width: 100,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//               ),
//             ),
//             SizedBox(height: 150),
//             GestureDetector(
//               onTap: () {
//                 uploadImage();
//               },
//               child: Container(
//                 height: 50,
//                 width: 200,
//                 color: Colors.green,
//                 child: Center(child: Text('upload')),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
