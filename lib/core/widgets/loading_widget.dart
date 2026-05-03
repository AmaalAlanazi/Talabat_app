
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:talabat_app/core/constants/app_colors.dart';


class LoadingWidgetOverlay {
  OverlayEntry? _overlayEntry;


  static final LoadingWidgetOverlay _instance =
      LoadingWidgetOverlay._internal();

  factory LoadingWidgetOverlay() {
    return _instance;
  }

  LoadingWidgetOverlay._internal();

  void show(BuildContext context) {
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }

    _overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          ModalBarrier(

            color: AppColors.textPrimary.withAlpha(225),

            dismissible: false,
          ),
          Center(
            child: LoadingAnimationWidget.discreteCircle(

              secondRingColor: AppColors.textPrimary,
              thirdRingColor: AppColors.textPrimary,
              color: AppColors.textPrimary,

              size: 50,
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void hide() {
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }
  }
}


//--

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key, this.size = 50});
  final double? size;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: LoadingAnimationWidget.discreteCircle(
        // leftDotColor: const Color(0xFF1A1A3F),
        // rightDotColor: const Color(0xFFEA3799),
        secondRingColor: AppColors.secondary,
        thirdRingColor: AppColors.surface,
        color: AppColors.surface,
        size: size ?? 50,
      ),
    );
  }
}

