import 'package:flutter/material.dart';
import 'package:flutter_practice/src/core/utils/app_extensions.dart';

class LoadingOverlay {
  static final LoadingOverlay _instance = LoadingOverlay._internal();
  factory LoadingOverlay() => _instance;
  LoadingOverlay._internal();
  static OverlayEntry? _overlayEntry;
  static void show(BuildContext context) {
    if (_overlayEntry != null) return; // Prevent multiple overlays
    _overlayEntry = OverlayEntry(
      builder: (context) => const Stack(
        children: [
          // Modal barrier to block interaction
          ModalBarrier(
            color: Colors.white54,
            dismissible: false,
          ),
          // Centered loader
          BouncingIconLoader(
            onTap: hide,
          ),
        ],
      ),
    );
    Overlay.of(context).insert(_overlayEntry!);
  }

  static void hide() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}

class BouncingIconLoader extends StatefulWidget {
  final VoidCallback? onTap;
  const BouncingIconLoader({super.key, this.onTap});
  @override
  BouncingIconLoaderState createState() => BouncingIconLoaderState();
}

class BouncingIconLoaderState extends State<BouncingIconLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0, end: -20).animate(
      CurvedAnimation(
          parent: _controller, curve: Curves.fastEaseInToSlowEaseOut),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Theme.of(context).scaffoldBackgroundColor.withOpacity(0.5),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, _animation.value),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: Image.asset(
                      'assets/images/png/leaderofyear.png',
                      color: Colors.red,
                      width: 70,
                      height: 70,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
            Text(
              'Loading...',
              style: context.titleMediumStyle,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
