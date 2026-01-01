import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soul_verse_app/widgets/loader_widget.dart';

class LoaderService {
  factory LoaderService() => _instance;
  LoaderService._internal();
  static final LoaderService _instance = LoaderService._internal();

  OverlayEntry? _loaderEntry;

  /// Indique si le loader est actuellement affiché
  bool get isLoading => _loaderEntry != null;

  void showLoader() {
    if (_loaderEntry != null) return;

    try {
      final context = Get.context;
      if (context == null) {
        debugPrint('Context is null. Cannot show loader.');
        return;
      }

      final navigator = Navigator.of(context, rootNavigator: true);
      final overlay = navigator.overlay;
      if (overlay == null) {
        debugPrint('Overlay is null. Cannot show loader.');
        return;
      }

      _loaderEntry = OverlayEntry(
        builder: (_) => const Stack(
          children: [
            Opacity(
              opacity: 0.2,
              child: ModalBarrier(dismissible: false, color: Colors.black),
            ),
            Center(
              child: LoaderWidget(),
              // LoadingAnimationWidget.staggeredDotsWave(
              //   color: AppColors.primary,
              //   size: 80,
              // ),
            ),
          ],
        ),
      );

      overlay.insert(_loaderEntry!);
    } catch (e) {
      debugPrint('Error showing loader: $e');
    }
  }

  void hideLoader() {
    try {
      if (_loaderEntry?.mounted ?? false) {
        _loaderEntry?.remove();
      }
      _loaderEntry = null;
    } catch (e) {
      debugPrint('Error hiding loader: $e');
    }
  }
}
