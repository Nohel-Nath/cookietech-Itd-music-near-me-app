
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileImage extends StatelessWidget {
  final double size;
  final ImageProvider? image;
  final VoidCallback? onEdit;

  const ProfileImage({super.key, this.size = 140, this.image, this.onEdit});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size / 2,
      alignment: Alignment.center,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircleAvatar(
            radius: size / 2,
            backgroundColor: Colors.grey.shade200,
            backgroundImage: image,
            child:
                image == null
                    ? Icon(
                      Icons.person_rounded,
                      size: size * 0.7,
                      color: Colors.grey.shade400,
                    )
                    : null,
          ),
          Positioned(
            bottom: 6,
            right: 8,
            child: GestureDetector(
              onTap: onEdit,
              child: Container(
                width: dimen_24,
                height: dimen_24,
                decoration: BoxDecoration(
                  color: context.color.primary,
                  borderRadius:  BorderRadius.only(
                    topLeft: Radius.circular(10.r),
                    topRight: Radius.circular(10.r),
                    bottomRight: Radius.circular(10.r),
                    bottomLeft: Radius.circular(2.r),
                  ),
                ),
                child: const Icon(Icons.edit, color: Colors.white, size: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
