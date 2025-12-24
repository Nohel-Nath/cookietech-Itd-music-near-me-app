import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'package:music_near_me/app/presentation/styles/assets.dart' show AppAssets;
  

  

class LoaderWrapper extends StatelessWidget {

  final bool isLoading;
  final Widget child;

  const LoaderWrapper({
    super.key,
    this.isLoading = false,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if(isLoading)...[
          Container(
            color: Colors.white.withValues(alpha: 0.8),
            width: double.infinity,
            height: double.infinity,
            child: Center(
              child:  SizedBox(
                width: 100,
                height: 100,
                child: Lottie.asset(
                  AppAssets.jsonParkSightLoader,
                ),
              ),
            ),
          ),
        ]
        else
          child,
      ],
    );
  }
}



