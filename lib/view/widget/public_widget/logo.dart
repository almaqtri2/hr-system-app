import 'package:flutter/material.dart';
import '../../../core/constant/appimage.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppImage.logo,
      height: 200,
    );
  }
}
