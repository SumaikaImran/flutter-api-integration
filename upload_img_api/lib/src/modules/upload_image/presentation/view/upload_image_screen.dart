import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:login_api/src/modules/upload_image/presentation/providers/upload_image_provider.dart';

class UploadImgScreen extends ConsumerWidget {
  const UploadImgScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(uploadImageProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Upload Image')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () => ref.read(uploadImageProvider).pickImages(),
              child: Container(
                height: 150,
                width: 150,
                color: Colors.grey[300],
                child: provider.images.isEmpty
                    ? const Center(child: Text('Pick Images'))
                    : GridView.builder(
                        itemCount: provider.images.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 4,
                          mainAxisSpacing: 4,
                        ),
                        itemBuilder: (context, index) {
                          return Image.file(provider.images[index], fit: BoxFit.cover);
                        },
                      ),
              ),
            ),
            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: () => ref.read(uploadImageProvider).uploadImages(context),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(200, 50),
                backgroundColor: Colors.green,
              ),
              child: const Text('Upload Images'),
            ),
          ],
        ),
      ),
    );
  }
}
