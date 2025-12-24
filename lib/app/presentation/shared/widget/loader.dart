import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
  
import 'package:music_near_me/app/presentation/styles/assets.dart';
  


class Loader extends StatelessWidget {

  final double size;

  const Loader({
    super.key,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Lottie.asset(
        AppAssets.jsonParkSightLoader,
      ),
    );
  }
}



