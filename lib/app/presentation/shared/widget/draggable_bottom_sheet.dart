import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:flutter/material.dart';

typedef BottomSheetBuilder = Widget Function(
    BuildContext context,
    ScrollController scrollController,
    );

class DraggableBottomSheet extends StatelessWidget {
  final double initialChildSize;
  final double minChildSize;
  final double maxChildSize;
  final bool expand;
  final bool snap;
  final List<double>? snapSizes;
  final Duration? snapAnimationDuration;
  final DraggableScrollableController? controller;
  final Color backgroundColor;
  final bool isDismissible;
  final BottomSheetBuilder childBuilder;

  const DraggableBottomSheet({
    required BottomSheetBuilder builder,
    this.initialChildSize = 0.5,
    this.minChildSize = 0.25,
    this.maxChildSize = 1.0,
    this.expand = true,
    this.snap = false,
    this.backgroundColor = Colors.white,
    this.isDismissible = true,
    this.snapSizes,
    this.snapAnimationDuration,
    this.controller,
    super.key,
  }) : childBuilder = builder;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      key: key,
      initialChildSize: initialChildSize,
      minChildSize: minChildSize,
      maxChildSize: maxChildSize,
      expand: expand,
      snap: snap,
      snapSizes: snapSizes,
      snapAnimationDuration: snapAnimationDuration,
      controller: controller,
      shouldCloseOnMinExtent: isDismissible,
      builder: (BuildContext context, ScrollController scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(dimen_20),
              topRight: Radius.circular(dimen_20),
            ),
          ),
          child: Stack(
            children: <Widget>[
              childBuilder(context, scrollController),
              // _getCloseButton(),
            ],
          ),
        );
      },
    );
  }

}
