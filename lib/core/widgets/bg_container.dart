import 'package:flutter/material.dart';

class BgContainer extends StatelessWidget {
  final Widget child;

  const BgContainer({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            color: const Color(0xFF0D1B2A),
          ),
        ),
        Positioned(
          bottom: -100,
          left: -100,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.yellow.withOpacity(0.15),
            ),
          ),
        ),
        Positioned.fill(child: child),
      ],
    );
  }
}