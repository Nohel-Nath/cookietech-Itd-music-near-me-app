
import 'package:music_near_me/app/utlis/context_ext.dart';



import 'package:flutter/material.dart';

class BorderedAvatar extends StatelessWidget {
  final String? imageUrl;

  const BorderedAvatar({super.key, this.imageUrl});

  static const String fallbackUrl =
      'https://gravatar.com/avatar/56d2c5b80c62aaf6e69242f5ac64f3a2?s=400&d=robohash&r=x';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2), // Border width
      decoration: BoxDecoration(
        color: context.color.secondary, // Border color
        shape: BoxShape.circle,
      ),
      child: CircleAvatar(
        radius: 20,
        backgroundColor: Colors.transparent,
        child: ClipOval(
          child: Image.network(
            imageUrl ?? fallbackUrl,
            fit: BoxFit.cover,
            width: 40,
            height: 40,
            errorBuilder: (context, error, stackTrace) {
              return Image.network(
                fallbackUrl,
                fit: BoxFit.cover,
                width: 40,
                height: 40,
              );
            },
          ),
        ),
      ),
    );
  }
}
